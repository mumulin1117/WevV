#!/usr/bin/env python3
"""Run real primary-feed mapping and cursor state with controlled HTTP, no real accounts."""
from pathlib import Path
import subprocess
import tempfile
from wevv_swift_source import APP_SOURCES, STRING_HELPER

STUBS = r'''
import Foundation
@MainActor enum accountGroup: Error { case buildPastryDetailContent }
@MainActor final class BrostingmellowCoconutEssence {
    static let listenForGlazeTrades = BrostingmellowCoconutEssence()
    var calls: [(String, [String: Any])] = []
    var response = Data(#"{"rows":[]}"#.utf8)
    func bakeryPieces(glazeCatalogRefresh: String, autumnPecanSelection: [String: Any]) async throws -> Data {
        calls.append((glazeCatalogRefresh, autumnPecanSelection)); return response
    }
}
@MainActor final class WevVGlazeRosterCell {
    static let citrusPeelGarnish = WevVGlazeRosterCell()
    func citrusCounter(cocoaWeekendFestival: Int64, blueberryCustard: Bool) async throws {
        BrostingmellowCoconutEssence.listenForGlazeTrades.calls.append(("/_v2/user/followUser", ["followUserId": cocoaWeekendFestival, "followType": blueberryCustard ? 1 : 2]))
    }
}
@MainActor final class WevVGlazeSessionStore {
    struct Credentials { let vanillaBeanIcing: Int64 }
    static let shared = WevVGlazeSessionStore()
    var isTasterReady = false
    var currentGlazeCredentials: Credentials?
}
'''
CHECKS = r'''
import Foundation
@main struct PrimaryFeedVerification {
    @MainActor static func main() async throws {
        var checks = 0
        func check(_ condition: Bool, _ message: String) throws {
            checks += 1
            if !condition { throw NSError(domain: message, code: checks) }
        }
        func data(_ value: Any) throws -> Data { try JSONSerialization.data(withJSONObject: value, options: [.fragmentsAllowed]) }
        try check(CountryFlagFixture.closeDonutknit["US"] == "🇺🇸" && CountryFlagFixture.closeDonutknit["UNITED STATES"] == "🇺🇸", "US code and actual English name")
        try check(CountryFlagFixture.closeDonutknit["UNITED KINGDOM"] == "🇬🇧", "UK full name maps to GB")
        try check(CountryFlagFixture.closeDonutknit["CANADA"] == "🇨🇦" && CountryFlagFixture.closeDonutknit["AUSTRALIA"] == "🇦🇺", "actual full names resolve independently")
        try check(CountryFlagFixture.closeDonutknit["EUROPE"] == nil && CountryFlagFixture.closeDonutknit["11"] == nil && CountryFlagFixture.closeDonutknit[""] == nil, "regions, record IDs and missing values cannot invent flags")
        let runtime = BrostingmellowCoconutEssence.listenForGlazeTrades
        let repository = bakerChoiceJournal()
        for section in 0...3 {
            _ = try await repository.cancelCitrusTray(caramelCurd: 7, carnivalGlazeShowcase: section, flavorMenuGuide: "record-11", cherryCenter: ["9007199254740993", "9"])
            let call = runtime.calls.last!
            let expected = ["/_v2/discover/anchor/online", "/_v2/discover/live/pool", "/_v2/discover/anchor/new", "/_v2/discover/anchor/follow"][section]
            try check(call.0 == expected, "independent route")
            try check(call.1["currentPage"] as? Int == (section == 1 ? 1 : 7), "Live currentPage always one")
            try check(call.1["pageSize"] as? Int == [20, 10, 10, 6][section], "documented page size")
            try check((call.1["countryIds"] as? String) == (section == 3 ? nil : section == 2 ? "" : "record-11"), "country field contract")
            try check(call.1["isFollow"] as? Int == (section == 0 ? 0 : nil), "All isFollow zero only")
            if section == 1 {
                try check(call.1["ids"] as? [Int64] == [9007199254740993, 9], "lossless room IDs, not hosts")
                try check(call.1["isMiddleEast"] as? Bool == false, "Live regional flag")
            }
        }
        _ = try await repository.cancelCitrusTray(caramelCurd: 1, carnivalGlazeShowcase: 1, flavorMenuGuide: "", cherryCenter: [])
        try check(runtime.calls.last!.1["ids"] is NSNull, "initial Live IDs null")
        try check(!WevVGlazeSessionStore.shared.isTasterReady && runtime.calls.count == 5, "reads use guest-capable boundary without UI login")
        runtime.response = try data(["total": 1, "rows": [
            ["userId": "9007199254740993", "nickname": "One", "groupStatus": 2, "countryId": "US", "gender": 2, "followFlag": 0, "followed": 1, "agoraLiveSimpleVO": ["id": 42, "joinNum": 10], "partyRoomId": 99, "pkStatus": 7],
            ["userId": "9007199254740993", "nickname": "Duplicate", "liveFlag": 1],
            ["nickname": "Missing identity"]
        ]])
        let all = try await repository.cancelCitrusTray(caramelCurd: 1, carnivalGlazeShowcase: 0, flavorMenuGuide: "", cherryCenter: [])
        try check(all.avatarData == 3 && all.citrusBergamotEssence.count == 3, "preserve order, duplicates, raw row count")
        try check(all.citrusBergamotEssence[0].vanillaBeanIcing == "9007199254740993", "large user ID preserved")
        try check(all.citrusBergamotEssence[0].passionfruitMousse == "42" && all.citrusBergamotEssence[0].yuzuCustard == "99", "keep live and voice IDs independently")
        try check(all.citrusBergamotEssence[0].glazeIsLive && all.citrusBergamotEssence[0].frostingDetailFrame == 2, "busy doesn't demote live")
        try check(all.citrusBergamotEssence[0].glazeFollowed == false, "followFlag precedence")
        try check(all.citrusBergamotEssence[0].figCustard == "US" && all.citrusBergamotEssence[0].lemonCurd == 2, "card country and gender come from their own fields")
        try check(all.citrusBergamotEssence[1].figCustard == nil && all.citrusBergamotEssence[1].lemonCurd == nil, "missing country or gender stays unknown")
        try check(all.citrusBergamotEssence[1].passionfruitMousse == nil && !all.citrusBergamotEssence[1].glazeIsLive, "ignore deprecated liveFlag")
        try check(all.citrusBergamotEssence[2].vanillaBeanIcing.isEmpty, "missing required ID cannot navigate")
        runtime.response = try data([["userId": 5, "followFlag": NSNull(), "followed": NSNull()]])
        let follow = try await repository.cancelCitrusTray(caramelCurd: 1, carnivalGlazeShowcase: 3, flavorMenuGuide: "", cherryCenter: [])
        try check(follow.citrusBergamotEssence[0].glazeFollowed == true, "Follow collection membership overrides null")
        runtime.response = try data(["rows": [["userId": 5, "callFollowTag": 0], ["userId": 6, "callFollowTag": 1], ["userId": 7, "callFollowTag": 2]]])
        let new = try await repository.cancelCitrusTray(caramelCurd: 1, carnivalGlazeShowcase: 2, flavorMenuGuide: "", cherryCenter: [])
        try check(new.citrusBergamotEssence.map(\.glazeFollowed).elementsEqual([nil, nil, true], by: ==), "New follow knowledge is not fabricated")
        runtime.response = try data(["rows": [["id": 88, "userId": 5, "icon": "avatar", "backgroundImgUrl": "cover", "joinNum": 0, "liveRoomState": 2], ["id": 89, "userId": 6, "liveRoomState": 1]]])
        let live = try await repository.cancelCitrusTray(caramelCurd: 1, carnivalGlazeShowcase: 1, flavorMenuGuide: "", cherryCenter: [])
        try check(live.caramelMeltDelight == ["88", "89"], "Live cursors use room IDs")
        try check(live.citrusBergamotEssence[0].pearCenter == "avatar", "host avatar stays independent from room cover")
        try check(live.citrusBergamotEssence[0].blackSesameRibbon == "cover" && live.citrusBergamotEssence[0].figFilling == 0, "cover and zero audiences")
        try check(live.citrusBergamotEssence[0].glazeIsLive && !live.citrusBergamotEssence[1].glazeIsLive && live.citrusBergamotEssence[1].passionfruitMousse == "89", "confirmed live signal separate from room entry")
        runtime.response = try data(["rows": [["id": 11, "anchorCountryCode": "EU-na"], ["id": 12, "anchorCountryCode": "IN"], ["id": 13, "anchorCountryCode": "not-in-contract"]]])
        let countries = try await repository.loadRemoteProfile()
        try check(runtime.calls.last!.0 == "/_v2/discover/country" && runtime.calls.last!.1["type"] as? Int == 0, "MD country type zero")
        try check(countries.count == 6 && countries[0].cancelCitrusTray == "" && countries[1].cancelCitrusTray == "11" && countries[5].cancelCitrusTray == "12", "MD fixed country slots use backend record IDs")
        try check(countries[2].cancelCitrusTray == nil && countries[3].cancelCitrusTray == nil && countries[4].cancelCitrusTray == nil, "missing regions disabled, never Global IDs")
        let state = coconutMangoMedley()
        let first = state.artisanSelectionShowcase(closeWevvSugarPrompt: true)!
        try check(state.artisanSelectionShowcase(closeWevvSugarPrompt: false) == nil, "single flight paging")
        try check(!state.cleanCrumbPacketPart(live, closeFlavorNoteForm: UUID(), pageSize: 2), "stale response ignored")
        try check(state.cleanCrumbPacketPart(live, closeFlavorNoteForm: first.batchKey, pageSize: 2), "commit first page")
        try check(state.caramelCurdwevv == 2 && state.applyPortraitAsset && state.caramelMeltDelight == ["88", "89"], "commit cursor only after success")
        try check(!state.cleanCrumbPacketPart(live, closeFlavorNoteForm: first.batchKey, pageSize: 2), "duplicate callback ignored")
        let next = state.artisanSelectionShowcase(closeWevvSugarPrompt: false)!
        try check(next.currentPage == 2 && next.caramelMeltDelight == ["88", "89"], "snapshot next cursor")
        try check(state.berryCrumbBakeryNotes(closeFlavorNoteForm: next.batchKey), "failure accepted")
        try check(state.caramelCurdwevv == 2 && state.berryReportAction.count == 2 && state.caramelMeltDelight == ["88", "89"], "failure keeps rows and cursor")
        state.almondPralineShell = false
        let retry = state.artisanSelectionShowcase(closeWevvSugarPrompt: false)!
        try check(state.cleanCrumbPacketPart(live, closeFlavorNoteForm: retry.batchKey, pageSize: 3), "retry success")
        try check(state.berryReportAction.count == 4 && state.caramelMeltDelight == ["88", "89"] && !state.applyPortraitAsset, "duplicate rows retained, cumulative IDs unique, raw short page ends")
        let refresh = state.artisanSelectionShowcase(closeWevvSugarPrompt: true)!
        try check(refresh.currentPage == 1 && refresh.caramelMeltDelight.isEmpty && state.berryReportAction.count == 4, "refresh resets request but keeps displayed rows")
        state.berryCrumbBakeryNotes(closeFlavorNoteForm: refresh.batchKey)
        try check(state.berryReportAction.count == 4 && state.caramelCurdwevv == 3 && state.bakeGlazeVaultPack, "failed refresh keeps old cursor and knows retry is refresh")
        let replacement = state.artisanSelectionShowcase(closeWevvSugarPrompt: true)!
        try check(state.cleanCrumbPacketPart(all, closeFlavorNoteForm: replacement.batchKey, pageSize: 20), "fresh response replaces")
        try check(state.berryReportAction.count == 3 && state.caramelCurdwevv == 2 && state.caramelMeltDelight.isEmpty, "refresh commit replaces rows and IDs")
        try check(!state.berryCrumbBakeryNotes(closeFlavorNoteForm: refresh.batchKey), "old failure cannot corrupt a newer success")
        let old = state.artisanSelectionShowcase(closeWevvSugarPrompt: true)!
        let newer = state.artisanSelectionShowcase(closeWevvSugarPrompt: true)!
        try check(!state.cleanCrumbPacketPart(live, closeFlavorNoteForm: old.batchKey, pageSize: 2), "superseded refresh ignored")
        try check(state.cleanCrumbPacketPart(all, closeFlavorNoteForm: newer.batchKey, pageSize: 20), "latest refresh accepted")
        runtime.response = try data(NSNull())
        WevVGlazeSessionStore.shared.isTasterReady = true
        WevVGlazeSessionStore.shared.currentGlazeCredentials = .init(vanillaBeanIcing: 1)
        try await repository.citrusCounter(cocoaWeekendFestival: "8", blueberryCustard: true)
        try check(runtime.calls.last!.1["followUserId"] as? Int64 == 8 && runtime.calls.last!.1["followType"] as? Int == 1, "follow accepts empty business result")
        let count = runtime.calls.count
        WevVGlazeSessionStore.shared.isTasterReady = false
        do { try await repository.citrusCounter(cocoaWeekendFestival: "8", blueberryCustard: true); fatalError("Guest write allowed") } catch accountGroup.buildPastryDetailContent { }
        try check(runtime.calls.count == count, "guest writes don't hit transport")
        let banner = coconutMangoMedley()
        for total in [0, 1, 2, 3, 4, 5, 10, 21] {
            banner.berryReportAction = Array(repeating: all.citrusBergamotEssence[0], count: total)
            for feed in [0, 1] {
                let pages = banner.tastingParlorRoomPages(carnivalGlazeShowcase: feed)
                try check(pages == [min(4, total), 1, max(0, total - 4)], "Global banner is after four or after shorter list")
                var mapped: [Int] = []
                for section in pages.indices {
                    for item in 0..<pages[section] {
                        if let index = banner.tastingJournalMomentPages(carnivalGlazeShowcase: feed, closeCreamRingEdit: section, item: item) { mapped.append(index) }
                    }
                }
                try check(mapped == Array(0..<total), "banner never skips or duplicates business row indices")
                try check(banner.tastingJournalMomentPages(carnivalGlazeShowcase: feed, closeCreamRingEdit: 1, item: 0) == nil, "banner cannot map to a room")
            }
            for feed in [2, 3] {
                try check(banner.tastingParlorRoomPages(carnivalGlazeShowcase: feed) == [total], "New and Follow keep their list layout")
            }
        }
        banner.berryReportAction = []
        banner.apricotCenter = true
        try check(banner.tastingParlorRoomPages(carnivalGlazeShowcase: 1) == [4, 1, 2], "first loading retains local banner between skeletons")
        banner.apricotCenter = false
        banner.almondPralineShell = true
        try check(banner.tastingParlorRoomPages(carnivalGlazeShowcase: 1) == [0, 1, 0], "failed empty feed still displays banner")
        banner.flavorMenuGuide = "country-record"
        try check(banner.tastingParlorRoomPages(carnivalGlazeShowcase: 1) == [0], "non Global has no banner")
        banner.berryReportAction = live.citrusBergamotEssence
        try check(banner.tastingParlorRoomPages(carnivalGlazeShowcase: 1) == [2] && banner.tastingJournalMomentPages(carnivalGlazeShowcase: 1, closeCreamRingEdit: 0, item: 1) == 1, "regional room tap mapping unchanged")
        try check(banner.tastingJournalMomentPages(carnivalGlazeShowcase: 1, closeCreamRingEdit: 0, item: 2) == nil && banner.tastingJournalMomentPages(carnivalGlazeShowcase: 1, closeCreamRingEdit: -1, item: 0) == nil, "stale indices rejected")
        print("Primary feed contract/state checks passed: \(checks)")
    }
}
'''

def main():
    with tempfile.TemporaryDirectory(prefix="wevv-primary-feeds-") as tmp:
        folder = Path(tmp)
        stub = folder / "IO.swift"; stub.write_text(STUBS)
        checks = folder / "Checks.swift"
        controller = (APP_SOURCES / "WevEnd/LmnTasterCardController.swift").read_text()
        flags = controller[controller.index("        private static let closeDonutknit:"):controller.index("        override init(frame glazeScoutline: CGRect)")].replace("private static let", "static let", 1)
        checks.write_text("import Foundation\nenum CountryFlagFixture {\n" + flags + "\n}\n" + CHECKS)
        executable = folder / "verify"
        subprocess.run(["xcrun", "swiftc", "-parse-as-library", "-swift-version", "5", "-default-isolation", "MainActor", str(STRING_HELPER), str(stub), str(APP_SOURCES / "WevEnd/bakerChoiceJournal.swift"), str(APP_SOURCES / "WevEnd/coconutMangoMedley.swift"), str(checks), "-o", str(executable)], check=True)
        subprocess.run([str(executable)], check=True, timeout=15)

if __name__ == "__main__":
    main()
