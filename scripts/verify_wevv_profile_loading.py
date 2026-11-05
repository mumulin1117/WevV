#!/usr/bin/env python3
"""Exercise the shipping profile loader with isolated async repositories and no real accounts."""
from pathlib import Path
import subprocess
import tempfile
from wevv_swift_source import APP_SOURCES, STRING_HELPER

source = (APP_SOURCES / 'TvVDonutcreamapricotFillinger.swift').read_text()
method = source[source.index('    private func loadGlazeProfileMoments()'):source.index('    private func currentDonutDiaryTaster()')].replace('private func loadGlazeProfileMoments()', 'func loadGlazeProfileMoments()', 1)
harness = r'''
import Foundation
struct butteryTexture { let id: Int }
enum FixtureError: Error { case failed }
@MainActor enum BrostingmellowCoconutEssence { static func earlyMorningGuide(_ error: Error) -> Bool { false } }
@MainActor final class WevVGlazeSessionRepository {
    static let pastryTrailDiary = WevVGlazeSessionRepository()
    var calls = 0
    var action: () async throws -> Void = {}
    func coldBrewTasting() async throws { calls += 1; try await action() }
}
@MainActor final class WevVGlazeSocialRepository {
    static let pastryTrailDiary = WevVGlazeSocialRepository()
    var calls = 0
    var action: () async throws -> [butteryTexture] = { [] }
    func heritageMap(vanillaBeanIcing: Int64) async throws -> [butteryTexture] {
        precondition(vanillaBeanIcing == 7); calls += 1; return try await action()
    }
}
@MainActor final class Store {
    struct Credentials { let vanillaBeanIcing: Int64 }
    var isTasterReady = true
    var currentGlazeCredentials: Credentials? = .init(vanillaBeanIcing: 7)
}
@MainActor final class Refresh { var ended = 0; func endRefreshing() { ended += 1 } }
@MainActor final class Fixture {
    enum Section { case zestyOrangeHarmony }
    let donutJournalStore = Store()
    let sprinkleRefresh = Refresh()
    var activeDonutParlorSection = Section.zestyOrangeHarmony
    var glazeProfileTask: Task<Void, Never>?
    var glazeProfileRequestID = UUID()
    var glazePendingError: String?
    var glazeDocumentLoaded = false
    var glazeProfileMomentItems: [butteryTexture] = []
    var owner = "owner-A"
    var snapshots = 0
    var hints = 0
    func currentGlazeContentOwnerKey() -> String { owner }
    func refreshDonutDiaryPanel() { snapshots += 1 }
    func showRootSugarHint(_ message: String) { hints += 1 }
''' + method + r'''
}
@main struct Checks {
    @MainActor static func main() async throws {
        let profile = WevVGlazeSessionRepository.pastryTrailDiary
        let posts = WevVGlazeSocialRepository.pastryTrailDiary
        var checks = 0
        func check(_ condition: Bool) { precondition(condition); checks += 1 }
        func reset() { profile.calls = 0; posts.calls = 0; profile.action = {}; posts.action = { [] } }
        reset()
        let empty = Fixture(); empty.loadGlazeProfileMoments(); await empty.glazeProfileTask?.value
        check(empty.glazeDocumentLoaded && empty.glazePendingError == nil && empty.glazeProfileMomentItems.isEmpty)
        check(empty.glazeProfileTask == nil && empty.sprinkleRefresh.ended == 1)
        reset()
        profile.action = { throw FixtureError.failed }
        posts.action = { [.init(id: 42)] }
        let profileFailed = Fixture(); profileFailed.loadGlazeProfileMoments(); await profileFailed.glazeProfileTask?.value
        check(profileFailed.glazeDocumentLoaded && profileFailed.glazeProfileMomentItems.first?.id == 42)
        check(profileFailed.glazePendingError == nil && profileFailed.hints == 1)
        reset()
        posts.action = { throw FixtureError.failed }
        let failed = Fixture(); failed.loadGlazeProfileMoments(); await failed.glazeProfileTask?.value
        check(!failed.glazeDocumentLoaded && failed.glazePendingError != nil)
        check(failed.glazeProfileTask == nil && failed.sprinkleRefresh.ended == 1)
        posts.action = { [.init(id: 43)] }; failed.loadGlazeProfileMoments(); await failed.glazeProfileTask?.value
        check(failed.glazeDocumentLoaded && failed.glazePendingError == nil && failed.glazeProfileMomentItems.first?.id == 43)
        reset()
        let guest = Fixture(); guest.donutJournalStore.isTasterReady = false; guest.loadGlazeProfileMoments()
        check(profile.calls == 0 && posts.calls == 0 && guest.glazeProfileTask == nil)
        check(guest.sprinkleRefresh.ended == 1)
        reset()
        let duplicate = Fixture(); duplicate.loadGlazeProfileMoments(); duplicate.loadGlazeProfileMoments(); await duplicate.glazeProfileTask?.value
        check(profile.calls == 1 && posts.calls == 1)
        reset()
        let late = Fixture()
        profile.action = { late.owner = "owner-B" }
        posts.action = { [.init(id: 44)] }
        late.loadGlazeProfileMoments(); await late.glazeProfileTask?.value
        check(late.glazeProfileMomentItems.isEmpty && !late.glazeDocumentLoaded && late.hints == 0)
        reset()
        let cancelled = Fixture(); posts.action = { [.init(id: 45)] }
        cancelled.loadGlazeProfileMoments(); let task = cancelled.glazeProfileTask; task?.cancel(); await task?.value
        check(cancelled.glazeProfileMomentItems.isEmpty && cancelled.glazeProfileTask == nil && cancelled.hints == 0)
        print("Profile loader source checks passed: \(checks)")
    }
}
'''
with tempfile.TemporaryDirectory(prefix='wevv-profile-loading-') as temporary:
    folder = Path(temporary)
    swift = folder / 'Checks.swift'
    swift.write_text(harness)
    binary = folder / 'checks'
    subprocess.run(['xcrun', 'swiftc', str(STRING_HELPER), '-parse-as-library', '-swift-version', '5', '-default-isolation', 'MainActor', '-module-cache-path', str(folder / 'modules'), str(swift), '-o', str(binary)], check=True)
    subprocess.run([str(binary)], check=True)
