import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

@main
struct MetadataMacrosPlugin: CompilerPlugin {
    let providingMacros: [Macro.Type] = [
        BuildTimeDateMacro.self,
    ]
}
