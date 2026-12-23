import Serialization

/// Writes XML 1.0 using struct fields as elements and array fields as repeated siblings.
struct XMLSerializer: Sendable {
    let rootName: String
    var defaultNamespace: String? = nil

    /// Returns the owned UTF-8 buffer for the complete document.
    func serialize(
        _ value: borrowing some CommonSerializable & ~Copyable,
    ) throws(SerializationError) -> GrowableSerializationBytes {
        let name = rootName.utf8Span
        try Self.validateName(name)

        let writer = Writer()
        // The root is opened here because its name and namespace are document-level options.
        writer.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<")
        writer.bytes.append(name.span.bytes)
        if let defaultNamespace {
            writer.append(" xmlns=\"")
            try writer.appendEscaped(defaultNamespace.utf8Span, attribute: true)
            writer.bytes.append(0x22)
        }
        writer.bytes.append(0x3E)

        try value.serialize(to: ValueSerializer(writer: writer, destination: .root, name: name))
        writer.closeElement(name)
        return writer.takeBytes()
    }

    /// Calls `body` with a borrowed view of the completed document.
    func serialize<Result: ~Copyable>(
        _ value: borrowing some CommonSerializable & ~Copyable,
        _ body: (RawSpan) throws(SerializationError) -> Result,
    ) throws(SerializationError) -> Result {
        let bytes = try serialize(value)
        return try body(bytes.bytes)
    }

    private static func validateName(_ name: UTF8Span) throws(SerializationError) {
        let bytes = name.span
        if !bytes.isEmpty, isNameStart(bytes[0]) {
            var index = 1
            while index < bytes.count {
                let byte = bytes[index]
                guard isNameStart(byte) || (0x30...0x39).contains(byte)
                    || byte == 0x2D || byte == 0x2E else {
                    break
                }
                index += 1
            }
            if index == bytes.count {
                return
            }
        }
        throw .invalidValue(
            "XML element name",
            message: "Expected an unqualified ASCII XML element name.",
        )
    }

    private static func isNameStart(_ byte: UInt8) -> Bool {
        (0x41...0x5A).contains(byte) || (0x61...0x7A).contains(byte) || byte == 0x5F
    }

    private final class Writer {
        var bytes = GrowableSerializationBytes(capacity: 256)

        func takeBytes() -> GrowableSerializationBytes {
            var result = GrowableSerializationBytes()
            swap(&result, &bytes)
            return result
        }

        func append(_ text: String) {
            bytes.append(text.utf8Span.span.bytes)
        }

        func openElement(_ name: UTF8Span) {
            bytes.append(Character.lessThan)
            bytes.append(name.span.bytes)
            bytes.append(Character.greaterThan)
            bytes.append(Character.newline)
        }

        func closeElement(_ name: UTF8Span) {
            bytes.append(Character.lessThan)
            bytes.append(Character.forwardSlash)
            bytes.append(name.span.bytes)
            bytes.append(Character.greaterThan)
            bytes.append(Character.newline)
        }

        func appendEscaped(
            _ text: UTF8Span,
            attribute: Bool = false,
        ) throws(SerializationError) {
            let input = text.span
            var start = 0
            let scanStart = attribute ? 0 : Self.ordinaryTextPrefixLength(input.bytes)
            for index in scanStart..<input.count {
                let byte = input[index]
                let escape: String
                switch byte {
                case 0x26: escape = "&amp;"
                case 0x3C: escape = "&lt;"
                case 0x3E: escape = "&gt;"
                case 0x0D: escape = "&#13;"
                case 0x22 where attribute: escape = "&quot;"
                case 0x09 where attribute: escape = "&#9;"
                case 0x0A where attribute: escape = "&#10;"
                case 0x00...0x08, 0x0B...0x0C, 0x0E...0x1F:
                    throw Self.invalidText()
                case 0xEF:
                    // UTF8Span guarantees well-formed UTF-8. U+FFFE and U+FFFF are the
                    // remaining Unicode scalars excluded by XML 1.0.
                    if input[index + 1] == 0xBF, input[index + 2] >= 0xBE {
                        throw Self.invalidText()
                    }
                    continue
                default: continue
                }

                bytes.append(input.extracting(start..<index).bytes)
                append(escape)
                start = index + 1
            }
            bytes.append(input.extracting(start..<input.count).bytes)
        }

        // Skip blocks that contain no XML syntax or potentially forbidden code points.
        private static func ordinaryTextPrefixLength(_ bytes: RawSpan) -> Int {
            typealias Block = SIMD16<UInt8>
            let blockSize = MemoryLayout<Block>.size
            var offset = 0

            while bytes.byteCount - offset >= blockSize {
                let block = bytes.load(fromByteOffset: offset, as: Block.self)
                let special = (block .< Block(repeating: 0x20))
                    .| (block .== Block(repeating: UInt8(ascii: "&")))
                    .| (block .== Block(repeating: UInt8(ascii: "<")))
                    .| (block .== Block(repeating: UInt8(ascii: ">")))
                    .| (block .== Block(repeating: 0xEF))
                if any(special) {
                    break
                }
                offset += blockSize
            }
            return offset
        }

        private static func invalidText() -> SerializationError {
            .invalidValue(
                "XML text",
                message: "Text contains a character forbidden by XML 1.0.",
            )
        }
    }

    private enum Destination {
        case root
        case field
        case arrayElement
    }

    private struct ValueSerializer: CommonSerializer, ~Copyable, ~Escapable {
        typealias DictionarySerializer = UnsupportedContainer
        typealias BytesSerializer = UnsupportedContainer

        let writer: Writer
        let destination: Destination
        let name: UTF8Span
        var structurePath: StructurePath { .init([]) }

        @_lifetime(copy name)
        init(writer: Writer, destination: Destination, name: UTF8Span) {
            self.writer = writer
            self.destination = destination
            self.name = name
        }

        @_lifetime(copy self)
        consuming func beginStruct(fieldCount: Int?) -> StructSerializer {
            if destination != .root {
                writer.openElement(name)
            }
            return StructSerializer(writer: writer, name: name, closesElement: destination != .root)
        }

        @_lifetime(copy self)
        consuming func beginArray(
            elementCount: Int?,
        ) throws(SerializationError) -> ArraySerializer {
            guard destination == .field else {
                throw .unsupportedType("array", message: "XML arrays require a named struct field")
            }
            return ArraySerializer(writer: writer, name: name)
        }

        consuming func serializeNil() {}

        consuming func serialize(_ string: String) throws(SerializationError) {
            try serializeString(string.utf8Span)
        }

        consuming func serializeString(_ span: UTF8Span) throws(SerializationError) {
            if destination == .root {
                try writer.appendEscaped(span)
            } else {
                writer.openElement(name)
                try writer.appendEscaped(span)
                writer.closeElement(name)
            }
        }
    }

    private struct StructSerializer: CommonStructSerializer, ~Escapable {
        let writer: Writer
        let name: UTF8Span
        let closesElement: Bool
        var structurePath: StructurePath { .init([]) }

        @_lifetime(copy name)
        init(writer: Writer, name: UTF8Span, closesElement: Bool) {
            self.writer = writer
            self.name = name
            self.closesElement = closesElement
        }

        @_lifetime(copy key)
        mutating func valueSerializer(
            forKey key: UTF8Span,
        ) throws(SerializationError) -> ValueSerializer {
            try validateName(key)
            return ValueSerializer(writer: writer, destination: .field, name: key)
        }

        consuming func finish() {
            if closesElement {
                writer.closeElement(name)
            }
        }
    }

    private struct ArraySerializer: CommonArraySerializer, ~Escapable {
        let writer: Writer
        let name: UTF8Span
        var structurePath: StructurePath { .init([]) }

        @_lifetime(copy name)
        init(writer: Writer, name: UTF8Span) {
            self.writer = writer
            self.name = name
        }

        @_lifetime(&self)
        mutating func elementSerializer() -> ValueSerializer {
            ValueSerializer(writer: writer, destination: .arrayElement, name: name)
        }

        consuming func finish() {}
    }

    // These associated types are required even though the serializer rejects both containers.
    private enum UnsupportedContainer: CommonDictionarySerializer, CommonBytesSerializer {
        var structurePath: StructurePath { switch self {} }

        @_lifetime(immortal)
        mutating func keySerializer() -> ValueSerializer { switch self {} }

        @_lifetime(immortal)
        mutating func valueSerializer() -> ValueSerializer { switch self {} }

        @_lifetime(immortal)
        mutating func valueSerializer(forKey key: UTF8Span) -> ValueSerializer { switch self {} }

        mutating func serialize(_ byte: UInt8) { switch self {} }
        mutating func serialize(_ bytes: RawSpan) { switch self {} }
        consuming func finish() { switch self {} }
    }
}

enum Character {
    static let newline: UInt8 = 0x0A
    static let greaterThan: UInt8 = 0x3E
    static let lessThan: UInt8 = 0x3C
    static let forwardSlash: UInt8 = 0x2F
}
