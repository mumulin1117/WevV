#!/usr/bin/env python3
"""Layout the actual shipping voice-card factories on an iOS simulator, offline."""
import argparse
from pathlib import Path
import runpy
import subprocess
import tempfile
from wevv_swift_source import APP_SOURCES, SUPPORT_SOURCES, STRING_HELPER

declaration=runpy.run_path(str(Path(__file__).with_name('verify_wevv_session_runtime.py')))['declaration']
parser=argparse.ArgumentParser();parser.add_argument('--device',required=True);args=parser.parse_args()
source=(APP_SOURCES/'TvVDonutcreamapricotFillinger.swift').read_text();model=(APP_SOURCES/'kettleGlazeSequence.swift').read_text()
code='import UIKit\n'+'\n'.join(declaration(model,t) for t in ('enum chocolateCompote','enum mascarponeFilling','struct pearFilling'))+'\n'
code+='\n'.join(declaration(source,t) for t in ('private final class WevVInsetLabel','private final class WevVGlazepillowyCrumb','final class WevVGlazzestyOrangeEssence'))+'\n'
code+=(SUPPORT_SOURCES/'honeyLavenderCombination.swift').read_text()+'\n'
code+='''
enum WevVDonutParlorSection { case tastingParlor }
@MainActor final class Store { var isTasterReady=true }
@MainActor final class ProbeController: UIViewController {
 let donutJournalStore=Store()
 let pastryTrailScroll=UIScrollView(),tastingParlorRoomPager=UIScrollView()
 let sprinkleRefresh=UIRefreshControl(),tastingParlorFollowButton=UIButton(),tastingParlorRecommendButton=UIButton()
 let tastingParlorSelectionBar=UIView(),honeyCrullerCruller=UIButton()
 var tastingParlorSelectionCenterConstraint:NSLayoutConstraint?
 var glazeContentRefreshOwner:Int?
 var activeDonutParlorSection=WevVDonutParlorSection.tastingParlor
 var tastingParlorShelf=mascarponeFilling.apricotCompote
 var voicePaginations:[mascarponeFilling:honeyLavenderCombination]=[:]
 var calls:[mascarponeFilling]=[]
 var protectedGateCount=0
 func presentProtectedGate() {protectedGateCount+=1}
 func rebuildTastingParlorOwners() {}
 func updateTastingParlorStatus() {}
 func updateVoiceRoomPagerHeight() {}
 func updateVoiceRoomLoadMoreFooter() {}
 func loadGlazeVoiceContent(carnivalGlazeShowcase:mascarponeFilling,refresh:Bool) { calls.append(carnivalGlazeShowcase);_ = voicePaginations[carnivalGlazeShowcase,default:honeyLavenderCombination()].WevvFlavorPane() }
 func setGlazeRemoteImage(_ text: String?, on image: UIImageView) { image.image=nil }
 @objc func openGlazeRoom(_ sender: UIControl) {}
'''
code+='\n'.join(declaration(source,t).replace('private func','func') for t in ('private func makeTastingParlorRoomCard','private func makeTastingParlorHotRoom','private func makeTastingParlorAvatar','private func updateTastingParlorShelf('))+'\n}\n'
code+=r'''
@main @MainActor struct Probe {
 static var checks=0
 static func check(_ value:Bool,_ text:String){checks+=1;precondition(value,text)}
 static func main(){
  let controller=ProbeController()
  for width:CGFloat in [290,400] {
   for rank:Int? in [nil,0,1,2,3,4] {
    for locked in [false,true] {
     let room=pearFilling(passionfruitMousse:"7",lemonCurd:.blackberryCream,limeJam:"Music room",yuzuCustard:"5",peachCream:"Host",pearCenter:nil,appleCompote:nil,figFilling:0,custardCurd:[],vanillaJam:[],pistachioCustard:rank,hazelnutCream:false,isSugarShielded:locked)
     let parent=UIView(frame:CGRect(x:0,y:0,width:width,height:124))
     let card=controller.makeTastingParlorRoomCard(room,position:88)
     parent.addSubview(card)
     NSLayoutConstraint.activate([card.leadingAnchor.constraint(equalTo:parent.leadingAnchor),card.trailingAnchor.constraint(equalTo:parent.trailingAnchor),card.topAnchor.constraint(equalTo:parent.topAnchor),card.bottomAnchor.constraint(equalTo:parent.bottomAnchor)])
     parent.layoutIfNeeded();card.layoutIfNeeded()
     let ranking=card.subviews.compactMap{$0 as? UILabel}.first{$0 is WevVInsetLabel}!
     check(ranking.isHidden == !(rank.map{(1...3).contains($0)} ?? false),"only service top-three ranks receive a badge")
     if !ranking.isHidden {check(ranking.text == "Weekly Ranking No.\(rank!)","badge does not use row position")}
     let row=card.subviews.compactMap{$0 as? UIStackView}.first{($0.arrangedSubviews.first as? UILabel)?.text=="Voice Room"}!
     let lock=row.arrangedSubviews.last as! UIImageView
     check(lock.isHidden == !locked,"lock state comes from mapped server flags")
     let join=card.subviews.first{view in view.subviews.compactMap{$0 as? UIStackView}.contains{($0.arrangedSubviews.first as? UILabel)?.text=="Join"}}!
     if locked {
      check(lock.convert(lock.bounds,to:card).maxX <= join.frame.minX - 5.9,"lock stays clear of Join on SE and Pro Max widths")
      check(lock.frame.width>=11.9,"visible lock is not compressed")
     }
     check(abs(card.bounds.height-124)<0.1 && abs(join.bounds.width-55)<0.1 && abs(join.bounds.height-21)<0.1,"existing card/Join sizes retained")
     let hot=controller.makeTastingParlorHotRoom(room,style:0)
     let hotParent=UIView(frame:CGRect(x:0,y:0,width:92,height:52));hotParent.addSubview(hot)
     NSLayoutConstraint.activate([hot.leadingAnchor.constraint(equalTo:hotParent.leadingAnchor),hot.topAnchor.constraint(equalTo:hotParent.topAnchor)])
     hotParent.layoutIfNeeded();hot.layoutIfNeeded()
     let wave=hot.subviews.first{$0 is WevVGlazzestyOrangeEssence}!
     check(abs(wave.frame.maxX-85)<0.1 && abs(wave.frame.maxY-44)<0.1,"popular-room wave is in the lower right")
     check(!wave.isUserInteractionEnabled,"popular-room wave cannot intercept the room tap")
     let newest=hot.subviews.compactMap{$0 as? UILabel}.first{$0.text=="Hot"}!
     let owner=hot.subviews.compactMap{$0 as? UIImageView}.first!
     let hotTitle=hot.subviews.compactMap{$0 as? UILabel}.first{$0.text==room.limeJam}!
     check(abs(newest.frame.minY)<0.1 && abs(newest.frame.maxX-hot.bounds.width)<0.1 && abs(newest.bounds.height-24)<0.1 && newest.font.pointSize==11,"Hot uses the ranking label size and sits flush in the top right")
     check(newest.frame.maxY <= owner.frame.minY-1.9 && newest.frame.maxY <= wave.frame.minY && hotTitle.frame.maxX <= newest.frame.minX-3.9,"Hot does not cover title, owner avatar or wave")
     check(("Hot" as NSString).size(withAttributes:[.font:newest.font!]).width+(newest as! WevVInsetLabel).textInsets.left+(newest as! WevVInsetLabel).textInsets.right <= newest.bounds.width,"Hot fits without clipping")
     check(!newest.isUserInteractionEnabled,"Hot cannot intercept the room tap")
     for style in [1,4] {
      let following=controller.makeTastingParlorHotRoom(room,style:style)
      check(!following.subviews.compactMap{$0 as? UILabel}.contains{$0.text=="Hot"},"only first popular-room gets Hot even when palette repeats")
     }
    }
   }
  }
  controller.loadViewIfNeeded()
  [controller.tastingParlorFollowButton,controller.tastingParlorRecommendButton,controller.honeyCrullerCruller,controller.tastingParlorSelectionBar].forEach{controller.view.addSubview($0)}
  controller.pastryTrailScroll.frame=CGRect(x:0,y:0,width:320,height:600)
  controller.pastryTrailScroll.contentSize=CGSize(width:320,height:3000)
  var party=honeyLavenderCombination()
  let request=party.WevvFlavorPane()
  _ = party.backendCanChat(.init(berryReportAction:[],avatarData:0,assetForFlavorNote:nil),bakeryPieces:request)
  controller.voicePaginations[.apricotCompote]=party
  controller.pastryTrailScroll.setContentOffset(CGPoint(x:0,y:350),animated:false)
  controller.updateTastingParlorShelf(.cherryCenter,animated:false,movesPager:false)
  check(controller.voicePaginations[.apricotCompote]?.nextOffset.y==350,"switch stores the old shelf offset")
  check(controller.pastryTrailScroll.contentOffset.y==0 && controller.calls==[.cherryCenter],"new shelf starts at zero and loads once")
  controller.pastryTrailScroll.setContentOffset(CGPoint(x:0,y:650),animated:false)
  controller.updateTastingParlorShelf(.apricotCompote,animated:false,movesPager:false)
  check(controller.pastryTrailScroll.contentOffset.y==350,"switch restores Party scroll without refetch")
  controller.updateTastingParlorShelf(.cherryCenter,animated:false,movesPager:false)
  check(controller.pastryTrailScroll.contentOffset.y==650 && controller.calls==[.cherryCenter],"switch restores Follow and coalesces its pending load")
  controller.pastryTrailScroll.setContentOffset(CGPoint(x:0,y:-80),animated:false)
  controller.updateTastingParlorShelf(.apricotCompote,animated:false,movesPager:false)
  check(controller.voicePaginations[.cherryCenter]?.nextOffset.y==0,"refresh overscroll is never saved as the returning shelf position")

  controller.tastingParlorRoomPager.frame=CGRect(x:0,y:0,width:320,height:400)
  controller.tastingParlorRoomPager.contentSize=CGSize(width:960,height:400)
  controller.pastryTrailScroll.setContentOffset(CGPoint(x:0,y:120),animated:false)
  controller.updateTastingParlorShelf(.localPreviewGallery,animated:false,movesPager:true)
  check(controller.tastingParlorShelf == .localPreviewGallery && controller.tastingParlorRoomPager.contentOffset.x==640,"Recent is the third swipe page")
  check(controller.honeyCrullerCruller.titleLabel!.font.pointSize==18 && controller.tastingParlorRecommendButton.titleLabel!.font.pointSize==16,"Recent selection uses existing selected/unselected fonts")
  controller.pastryTrailScroll.setContentOffset(CGPoint(x:0,y:280),animated:false)
  controller.updateTastingParlorShelf(.apricotCompote,animated:false,movesPager:true)
  check(controller.tastingParlorRoomPager.contentOffset.x==0 && controller.pastryTrailScroll.contentOffset.y==120,"Recommend is first and restores its own scroll")
  controller.updateTastingParlorShelf(.localPreviewGallery,animated:false,movesPager:true)
  check(controller.pastryTrailScroll.contentOffset.y==280 && controller.calls.filter{$0 == .localPreviewGallery}.count==1,"Recent restores scroll and does not refetch on every tab click")
  controller.updateTastingParlorShelf(.apricotCompote,animated:false,movesPager:true)
  controller.donutJournalStore.isTasterReady=false
  controller.updateTastingParlorShelf(.localPreviewGallery,animated:false,movesPager:true)
  check(controller.protectedGateCount==1 && controller.tastingParlorShelf == .apricotCompote && controller.tastingParlorRoomPager.contentOffset.x==0,"guest Recent opens login and restores current page")
  controller.updateTastingParlorShelf(.cherryCenter,animated:false,movesPager:true)
  check(controller.protectedGateCount==2 && controller.tastingParlorRoomPager.contentOffset.x==0,"guest Follow retains same login interception")
  print("PASS: \(checks) real UIKit room/popular-card layout and three-shelf selection/scroll checks; SE/Pro Max, ranks, locks and Join")

 }
}
'''
sdk=subprocess.check_output(['xcrun','--sdk','iphonesimulator','--show-sdk-path'],text=True).strip()
with tempfile.TemporaryDirectory(prefix='wevv-voice-cards-') as directory:
 root=Path(directory);(root/'Probe.swift').write_text(code)
 subprocess.run(['xcrun','swiftc','-swift-version','5','-default-isolation','MainActor','-parse-as-library','-sdk',sdk,'-target','arm64-apple-ios26.2-simulator',str(STRING_HELPER),str(root/'Probe.swift'),'-o',str(root/'probe')],check=True)
 result=subprocess.run(['xcrun','simctl','spawn',args.device,str(root/'probe')],text=True,capture_output=True,timeout=30)
 if result.returncode or 'Unable to simultaneously' in result.stderr:
  raise SystemExit(result.stderr or result.stdout)
 print(result.stdout.strip())
