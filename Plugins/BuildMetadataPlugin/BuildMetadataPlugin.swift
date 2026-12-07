import Foundation
import PackagePlugin

@main
struct BuildMetadataPlugin: BuildToolPlugin {
    func createBuildCommands(
        context: PluginContext,
        target: Target
    ) async throws -> [Command] {
        guard let target = target as? SourceModuleTarget else {
            return []
        }

        let outputURL = context.pluginWorkDirectoryURL
            .appending(path: "BuildMetadata.generated.swift")

        let generator = try context.tool(named: "BuildMetadataGenerator")
        let environment = ProcessInfo.processInfo.environment
        let commit = environment["GIT_COMMIT"]
        let isDirty = environment["GIT_DIRTY"]
        var arguments = [context.package.directoryURL.path(), outputURL.path()]
        if commit != nil || isDirty != nil {
            arguments += [commit ?? "", isDirty ?? ""]
        }

        return [
            // Cannot be a prebuild command because they need to run before the other targets in the
            // package and the executable that generates the file is a target in this package. A
            // separate, pre-compiled, binary that does the generation would enable this to be a
            // prebuild command, which would also ensure that it's run every time.
            .buildCommand(
                displayName: "Generating build metadata",
                executable: generator.url,
                arguments: arguments,
                inputFiles: target.sourceFiles.map(\.url),
                outputFiles: [
                    outputURL,
                ]
            )
        ]
    }
}
