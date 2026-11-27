import Foundation

@main
enum VerifyConflictingSoftware {
    static func main() {
        precondition(ConflictingSoftware.detect(executables: ["lghub_agent"], bundleIdentifiers: []) == [.gHub])
        precondition(ConflictingSoftware.detect(executables: ["lghub"], bundleIdentifiers: []) == [.gHub])
        precondition(ConflictingSoftware.detect(executables: [], bundleIdentifiers: ["com.logi.ghub.agent"]) == [.gHub])
        precondition(ConflictingSoftware.detect(executables: ["lghub_agent", "lghub"], bundleIdentifiers: ["com.logi.ghub"]) == [.gHub])

        precondition(ConflictingSoftware.detect(executables: ["lghub_updater"], bundleIdentifiers: []).isEmpty)
        precondition(ConflictingSoftware.detect(executables: ["logioptionsplus_agent"], bundleIdentifiers: ["com.logi.cp-dev-mgr"]).isEmpty)
        precondition(ConflictingSoftware.detect(executables: ["Safari", "Finder"], bundleIdentifiers: ["com.apple.Safari"]).isEmpty)
        precondition(ConflictingSoftware.detect(executables: [], bundleIdentifiers: []).isEmpty)
        print("conflicting software: G HUB detected by agent, app or bundle id; updater and Options+ ignored")
    }
}
