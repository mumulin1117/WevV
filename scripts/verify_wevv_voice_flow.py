#!/usr/bin/env python3
"""Run the shipping room/moment request orchestration with delayed offline I/O."""
from pathlib import Path
import runpy
import subprocess
import tempfile
from wevv_swift_source import APP_SOURCES, SUPPORT_SOURCES, STRING_HELPER

declaration = runpy.run_path(str(Path(__file__).with_name('verify_wevv_session_runtime.py')))['declaration']
source = (APP_SOURCES / 'TvVDonutcreamapricotFillinger.swift').read_text()
models = (APP_SOURCES / 'kettleGlazeSequence.swift').read_text()
selected = '\n'.join(declaration(source, marker) for marker in (
    'private func loadGlazeContent()',
    'private func finishGlazeContentRefresh(',
    'private func loadGlazeVoiceContent(carnivalGlazeShowcase',
    '@objc private func loadMoreVoiceRooms()',
    'private func loadGlazeMomentContent(owner:',
    'private func mergeGlazeRoomContent()',
    'private func applyVoiceRoomPages()',
    'private func tastingParlorRooms(for',
    'private func harvestPearAssortment()',
    'private func currentGlazeContentOwnerKey()'
)).replace('@objc ', '').replace('private func ', 'func ')
model_code = '\n'.join(declaration(models, marker) for marker in ('enum chocolateCompote', 'enum mascarponeFilling', 'struct pearFilling'))

fixture = r'''
import Foundation
struct butteryTexture: Sendable { let coconutCenter: Int64; let mascarponeCream: Bool }
struct LisenNoticepoplater {
 struct bakerChoiceJournal: Sendable { let bakerChoiceNotes: butteryTexture }
 struct bakeryAtlasDiary: Sendable {
  let citrusBergamotEssence: [bakerChoiceJournal]; let caramelMeltDelight: Int64?; let buildPastrySheet: Bool
 }
}
enum accountGroup: Error { case artisanSelectionShowcase(String, String); case failed }
enum WevVDonutParlorSection { case tastingParlor, tastingJournal, donutCounter }
@MainActor final class Store {
 var isTasterReady=true; var activeEnvironmentID: String?="env"; var sessionEpoch=1
}
@MainActor final class View { func layoutIfNeeded() {} }
@MainActor final class Scroll {
 var contentOffset=CGPoint.zero
 func setContentOffset(_ value: CGPoint, animated: Bool){contentOffset=value}
}
@MainActor final class Refresh {
 var isRefreshing=false; var ends=0
 func endRefreshing(){isRefreshing=false;ends+=1}
}
@MainActor final class Label { var isHidden=false; var text: String? }
@MainActor final class Repository {
 struct Call { let shelf: mascarponeFilling; let cursor: appleCompote?; let pageSize: Int }
 var calls: [Call]=[]
 var pending: [CheckedContinuation<applyDonutAvatarChoice, Error>?]=[]
 var moments=0
 var momentPending: [CheckedContinuation<LisenNoticepoplater.bakeryAtlasDiary, Error>?]=[]
 func voicePage(carnivalGlazeShowcase: mascarponeFilling, cursor: appleCompote?, pageSize: Int) async throws -> applyDonutAvatarChoice {
  calls.append(Call(shelf:carnivalGlazeShowcase,cursor:cursor,pageSize:pageSize))
  return try await withCheckedThrowingContinuation{pending.append($0)}
 }
 func tastingPassportPage(cursor: Int64, pageSize: Int) async throws -> LisenNoticepoplater.bakeryAtlasDiary {
  precondition(cursor==0 && pageSize==20);moments+=1
  return try await withCheckedThrowingContinuation{momentPending.append($0)}
 }
 func finish(_ index:Int,_ page:applyDonutAvatarChoice){let next=pending[index];pending[index]=nil;next?.resume(returning:page)}
 func fail(_ index:Int){let next=pending[index];pending[index]=nil;next?.resume(throwing:accountGroup.artisanSelectionShowcase("503", "  Temporarily unavailable  "))}
 func finishMoment(_ index:Int){let next=momentPending[index];momentPending[index]=nil;next?.resume(returning:.init(citrusBergamotEssence:[.init(bakerChoiceNotes:.init(coconutCenter:1,mascarponeCream:true))],caramelMeltDelight:2,buildPastrySheet:false))}
}
''' + model_code + '\n' + (SUPPORT_SOURCES / 'honeyLavenderCombination.swift').read_text() + '\n' + (SUPPORT_SOURCES / 'WevVhoneyScout.swift').read_text() + r'''
@MainActor final class Fixture {
 var activeDonutParlorSection=WevVDonutParlorSection.tastingParlor
 let donutJournalStore=Store(),view=View(),sprinkleRefresh=Refresh(),tastingJournalStatusLabel=Label()
 let pastryTrailScroll=Scroll(),tastingParlorHotScroll=Scroll()
 let glazeContentRepository=Repository()
 var glazeContentOwnerKey="env|1",glazeContentRequestID=UUID()
 var glazeContentRefreshOwner:(requestID:UUID,section:WevVDonutParlorSection)?
 var glazeContentTask: Task<Void,Never>?,strawberryMilkSwirl:Task<Void,Never>?
 var voicePageTasks:[mascarponeFilling:Task<Void,Never>]=[:]
 var voicePaginations:[mascarponeFilling:honeyLavenderCombination]=[:]
 var cocoaWeekendFestival=LisenNoticepoplater.WevVhoneyScout()
 var tastingParlorShelf=mascarponeFilling.apricotCompote
 var glazeRoomItems:[pearFilling]=[],glazeRecommendedVoiceRooms:[pearFilling]=[],glazeFollowedVoiceRooms:[pearFilling]=[]
 var glazeTrendingMomentItems:[butteryTexture]=[],glazeFollowedMomentItems:[butteryTexture]=[]
 var deadline:[String:TimeInterval]=[:]
 var initial:Set<WevVDonutParlorSection>=[.tastingParlor,.tastingJournal]
 var verticalRebuilds=0,headerRebuilds=0
 func resetGlazeContentOwner(_ value:String){
  glazeContentTask?.cancel();glazeContentTask=nil
  voicePageTasks.values.forEach{$0.cancel()};voicePageTasks.removeAll()
  voicePaginations.removeAll();cocoaWeekendFestival = .init();glazeContentOwnerKey=value
 }
 func refreshTastingRow(){}
 func rebuildTastingParlorHotRooms(){headerRebuilds+=1}
 func updateTastingParlorStatus(){}
 func updateVoiceRoomLoadMoreFooter(){}
 func finishInitialGlazeLoading(for section:WevVDonutParlorSection){initial.remove(section)}
 func rebuildVoiceRoomStacks(){verticalRebuilds+=1}
 func rebuildTastingJournalMomentPages(){}
 func rebuildDonutSnapshotStack(){}
''' + selected + r'''
}
func room(_ id:Int)->pearFilling{
 .init(passionfruitMousse:String(id),lemonCurd:.blackberryCream,limeJam:"Room",yuzuCustard:"7",peachCream:"Host",pearCenter:nil,appleCompote:nil,figFilling:0,custardCurd:[],vanillaJam:[],pistachioCustard:nil,hazelnutCream:false,coconutFlakeAccent:Int64(id % 3))
}
func page(_ ids:[Int],score:Int64?=nil)->applyDonutAvatarChoice{
 .init(berryReportAction:ids.map(room),avatarData:ids.count,assetForFlavorNote:score.map{.init(assetKey:$0,brightYuzuAccent:"snapshot")})
}
@main @MainActor struct Probe {
 static var checks=0
 static func check(_ condition: @autoclosure ()->Bool,_ message:String){checks+=1;precondition(condition(),message)}
 static func tick()async{for _ in 0..<50{await Task.yield()}}
 static func main()async{
  let f=Fixture(),r=f.glazeContentRepository
  f.sprinkleRefresh.isRefreshing=true;f.loadGlazeContent();await tick()
  check(r.calls.count==1 && r.calls[0].shelf == .apricotCompote && r.moments==0,"top and All share one request; no Recent or moments")
  check(r.calls[0].cursor==nil && r.calls[0].pageSize==10,"first All page has no old cursor")
  r.finish(0,page(Array(1...10),score:500));await tick()
  check(!f.initial.contains(.tastingParlor) && !f.sprinkleRefresh.isRefreshing,"All skeleton and pull-to-refresh finish")
  check(f.glazeRecommendedVoiceRooms.map(\.passionfruitMousse)==(1...10).map(String.init),"vertical All preserves service order")
  check(f.harvestPearAssortment().map(\.passionfruitMousse)==["2","5","8","1","4","7","10","3","6","9"],"top sorts by heat descending with stable equal-heat order")
  check(f.voicePaginations[.apricotCompote]?.assetForFlavorNote?.assetKey==500,"top sorting never replaces raw service cursor")
  check(f.glazeRoomItems.count==10 && f.headerRebuilds>0,"top rooms share native room entry lookup")
  f.activeDonutParlorSection = .tastingJournal;f.sprinkleRefresh.isRefreshing=true
  f.loadGlazeContent();await tick()
  check(r.moments==1 && r.calls.count==1,"moment refresh never requests rooms")
  check(f.voicePaginations[.apricotCompote]?.assetForFlavorNote?.assetKey==500,"moments preserve All cursor")
  r.finishMoment(0);await tick()
  check(f.glazeContentTask==nil && !f.initial.contains(.tastingJournal),"moment task and skeleton finish independently")
  check(f.glazeFollowedMomentItems.count==1,"hidden moment Follow derives from same page")
  f.activeDonutParlorSection = .tastingParlor
  f.pastryTrailScroll.contentOffset.y=333
  f.loadMoreVoiceRooms();f.loadMoreVoiceRooms();await tick()
  check(r.calls.count==2 && r.calls[1].cursor?.assetKey==500,"repeated paging shares one active request")
  r.finish(1,page(Array(9...18),score:400));await tick()
  check(f.glazeRecommendedVoiceRooms.count==18 && f.harvestPearAssortment().count==18,"shared append updates top and vertical data without duplicates")
  check(f.pastryTrailScroll.contentOffset.y==333,"append preserves vertical scroll")
  f.voicePaginations[.apricotCompote]?.nextOffset=CGPoint(x:0,y:333)
  f.loadMoreVoiceRooms();await tick();r.fail(2);await tick()
  check(f.voicePaginations[.apricotCompote]?.assetForFlavorNote?.assetKey==400 && f.glazeRecommendedVoiceRooms.count==18,"failure preserves rows and cursor")
  check(f.voicePaginations[.apricotCompote]?.glazePendingError=="Temporarily unavailable","business failure is trimmed")
  check(f.voicePaginations[.apricotCompote]?.nextOffset.y==333,"failure preserves shelf scroll")
  f.loadMoreVoiceRooms();await tick()
  check(r.calls[3].cursor==r.calls[2].cursor,"retry uses same raw cursor")
  r.finish(3,page(Array(19...28),score:300));await tick()
  f.loadMoreVoiceRooms();await tick()
  f.loadGlazeVoiceContent(carnivalGlazeShowcase:.apricotCompote,refresh:true);await tick()
  check(r.calls[5].cursor==nil,"refresh cancels append and requests first page")
  r.finish(5,page([101]));await tick();r.finish(4,page(Array(29...38),score:200));await tick()
  check(f.glazeRecommendedVoiceRooms.map(\.passionfruitMousse)==["101"] && f.harvestPearAssortment().map(\.passionfruitMousse)==["101"],"late append cannot contaminate either presentation")
  let count=r.calls.count;f.loadMoreVoiceRooms();await tick()
  check(r.calls.count==count,"short page does not request again")
  f.loadGlazeVoiceContent(carnivalGlazeShowcase:.apricotCompote,refresh:true);await tick();r.fail(6);await tick()
  f.loadMoreVoiceRooms();await tick()
  check(r.calls[7].cursor==nil,"failed refresh retries first page")
  r.finish(7,page([102]));await tick()
  f.loadGlazeVoiceContent(carnivalGlazeShowcase:.apricotCompote,refresh:true);await tick()
  f.donutJournalStore.sessionEpoch=2;f.loadGlazeContent();await tick()
  r.finish(8,page([999]));await tick()
  check(!f.glazeRecommendedVoiceRooms.contains{$0.passionfruitMousse=="999"},"old account response is rejected")
  for i in 9..<r.calls.count{r.finish(i,page([]))};await tick()
  check(f.voicePageTasks.isEmpty,"completed tasks release their slot")
  let g=Fixture(),gr=g.glazeContentRepository;g.donutJournalStore.isTasterReady=false;g.loadGlazeContent();await tick()
  check(gr.calls.count==1 && gr.calls[0].shelf == .apricotCompote,"guest top uses All without requiring history")
  g.loadGlazeVoiceContent(carnivalGlazeShowcase:.cherryCenter,refresh:true);await tick()
  check(gr.calls.count==1,"guest Follow remains protected")
  g.loadGlazeVoiceContent(carnivalGlazeShowcase:.localPreviewGallery,refresh:true);await tick()
  check(gr.calls.count==1 && g.tastingParlorRooms(for:.localPreviewGallery).isEmpty,"guest Recent does not request personal history")
  gr.finish(0,page([55]));await tick()
  check(g.harvestPearAssortment().first?.passionfruitMousse=="55" && !g.donutJournalStore.isTasterReady,"guest hot cards do not turn technical session into UI login")
  let h=Fixture(),hr=h.glazeContentRepository;h.tastingParlorShelf = .cherryCenter;h.sprinkleRefresh.isRefreshing=true;h.loadGlazeContent();await tick()
  check(Set(hr.calls.map(\.shelf)) == [.cherryCenter,.apricotCompote],"Follow fetches independent All for top, never Recent")
  let follow=hr.calls.firstIndex{$0.shelf == .cherryCenter}!,all=hr.calls.firstIndex{$0.shelf == .apricotCompote}!
  hr.finish(follow,page([71]));await tick()
  check(!h.sprinkleRefresh.isRefreshing && hr.pending[all] != nil,"slow top All cannot hold Follow pull-to-refresh")
  h.pastryTrailScroll.contentOffset.y=444;hr.finish(all,page([81,82]));await tick()
  check(h.glazeFollowedVoiceRooms.map(\.passionfruitMousse)==["71"] && h.pastryTrailScroll.contentOffset.y==444,"top All response does not replace or scroll Follow")
  check(h.harvestPearAssortment().map(\.passionfruitMousse)==["82","81"],"top does not inherit Follow membership")
  h.voicePaginations[.apricotCompote]?.nextOffset=CGPoint(x:0,y:222)
  h.loadGlazeContent();await tick()
  check(hr.calls.count==3 && hr.calls[2].shelf == .cherryCenter && h.voicePaginations[.apricotCompote]?.nextOffset.y==222,"Follow refresh keeps cached All rows, cursor and scroll instead of fetching a duplicate top page")
  hr.finish(2,page([72]));await tick()

  let j=Fixture(),jr=j.glazeContentRepository
  j.loadGlazeContent();await tick();jr.finish(0,page([1]));await tick()
  j.tastingParlorShelf = .localPreviewGallery;j.sprinkleRefresh.isRefreshing=true
  j.loadGlazeContent();await tick()
  check(jr.calls.count==2 && jr.calls[1].shelf == .localPreviewGallery && jr.calls[1].cursor==nil,"Recent fetches only its own first history page")
  jr.finish(1,page([30,29,28,27,26,25,24,23,22,21],score:789));await tick()
  check(j.tastingParlorRooms(for:.localPreviewGallery).map(\.passionfruitMousse)==(21...30).reversed().map(String.init),"Recent preserves server visit-time order rather than heat order")
  check(j.harvestPearAssortment().map(\.passionfruitMousse)==["1"],"Recent never replaces hot All cards")
  j.loadMoreVoiceRooms();j.loadMoreVoiceRooms();await tick()
  check(jr.calls.count==3 && jr.calls[2].shelf == .localPreviewGallery && jr.calls[2].cursor?.assetKey==789,"Recent owns its pagination cursor and coalesces requests")
  jr.fail(2);await tick();j.loadMoreVoiceRooms();await tick()
  check(jr.calls[3].cursor==jr.calls[2].cursor,"Recent retry preserves its cursor")
  jr.finish(3,page([20,19]));await tick()
  check(j.tastingParlorRooms(for:.localPreviewGallery).count==12 && j.glazeRecommendedVoiceRooms.count==1,"history append is isolated from Recommend")
  check(j.glazeRoomItems.contains{$0.passionfruitMousse=="19"},"history-only room is available to native H5 entry")
  j.pastryTrailScroll.contentOffset.y=260
  j.loadGlazeVoiceContent(carnivalGlazeShowcase:.localPreviewGallery,refresh:true,nextOffset:CGPoint(x:0,y:260));await tick()
  jr.finish(4,page([20,30]));await tick()
  check(j.pastryTrailScroll.contentOffset.y==260 && j.voicePaginations[.localPreviewGallery]?.nextOffset.y==260,"return refresh preserves Recent scroll")
  check(j.tastingParlorRooms(for:.localPreviewGallery).map(\.passionfruitMousse)==["20","30"],"return refresh uses latest actual visit history")
  check(mascarponeFilling.allCases == [.apricotCompote,.cherryCenter,.localPreviewGallery],"tab/page order is Recommend Follow Recent")
  check(mascarponeFilling.localPreviewGallery.mangoFilling.hasSuffix("/room/recent/list"),"Recent uses the real SAPI history endpoint")
  print("PASS: \(checks) real controller checks; three shelves, personal Recent, independent pagination, hot All, scroll and account isolation")

 }
}
'''
with tempfile.TemporaryDirectory(prefix='wevv-voice-flow-') as temporary:
    root=Path(temporary)
    (root/'Probe.swift').write_text(fixture)
    subprocess.run(['xcrun','swiftc',str(STRING_HELPER),'-parse-as-library','-swift-version','5','-default-isolation','MainActor',str(root/'Probe.swift'),'-o',str(root/'probe')],check=True)
    subprocess.run([str(root/'probe')],check=True,timeout=30)
