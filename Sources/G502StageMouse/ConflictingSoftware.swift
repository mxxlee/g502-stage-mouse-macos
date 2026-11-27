import Foundation

enum ConflictingSoftware: Equatable {
    case gHub

    private static let gHubExecutables: Set<String> = ["lghub", "lghub_agent"]
    private static let gHubBundlePrefix = "com.logi.ghub"
    private static let gHubIgnoredBundleIdentifiers: Set<String> = ["com.logi.ghub.updater"]

    static func detect(executables: [String], bundleIdentifiers: [String]) -> [ConflictingSoftware] {
        let byExecutable = executables.contains { gHubExecutables.contains($0) }
        let byBundle = bundleIdentifiers.contains {
            $0.hasPrefix(gHubBundlePrefix) && !gHubIgnoredBundleIdentifiers.contains($0)
        }
        return byExecutable || byBundle ? [.gHub] : []
    }
}
