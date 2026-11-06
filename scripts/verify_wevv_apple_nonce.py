#!/usr/bin/env python3
"""Exercise the shipping Apple delegate with real Security/CryptoKit and offline UI boundaries."""
from pathlib import Path
import subprocess
import tempfile
from wevv_swift_source import APP_SOURCES, SUPPORT_SOURCES, STRING_HELPER
from verify_wevv_session_runtime import declaration
from wevv_room_bundle import decode_bundle, config_json
import json

STUBS = r'''
import Foundation
import CryptoKit
import Security
class UIWindowScene { enum State { case foregroundActive, background }; var activationState = State.foregroundActive }
class UIWindow: NSObject { var isHidden = false; var windowScene: UIWindowScene? = UIWindowScene() }
class UIView { var window: UIWindow? = UIWindow() }
class UIViewController: NSObject { let view = UIView(); var viewIfLoaded: UIView? { view }; var isBeingDismissed = false }
typealias ASPresentationAnchor = UIWindow
protocol ASAuthorizationControllerDelegate: AnyObject {}
protocol ASAuthorizationControllerPresentationContextProviding: AnyObject {}
struct ASAuthorizationError: Error {
 enum Code { case canceled, failed, notInteractive }
 let code: Code
 init(_ code: Code) { self.code = code }
 static let canceled = Self(.canceled), failed = Self(.failed)
}
final class ASAuthorizationAppleIDRequest {
 enum Scope { case fullName, email }
 var requestedScopes: [Scope] = []
 var nonce: String?
}
final class ASAuthorizationAppleIDProvider {
 func createRequest() -> ASAuthorizationAppleIDRequest { ASAuthorizationAppleIDRequest() }
}
final class ASAuthorizationController: NSObject {
 static var latest: ASAuthorizationController!
 let request: ASAuthorizationAppleIDRequest
 weak var delegate: ASAuthorizationControllerDelegate?
 weak var presentationContextProvider: ASAuthorizationControllerPresentationContextProviding?
 init(authorizationRequests: [ASAuthorizationAppleIDRequest]) { request=authorizationRequests[0]; super.init(); Self.latest=self }
 func performRequests() {}
}
final class ASAuthorizationAppleIDCredential {
 let user: String
 let identityToken: Data?
 init(user: String = "offline-subject", token: Data? = Data("offline-token".utf8)) { self.user=user;identityToken=token }
}
struct ASAuthorization { let credential: Any }
enum accountGroup: Error { case buildPastryBackdrop, buildPastryDetailContent }
'''
CHECKS = r'''
@main @MainActor struct Probe {
 static func main() {
  var checks=0
  func check(_ value:Bool,_ text:String) { checks+=1;precondition(value,text) }
  let wire = AppleWire.cafeAtlasGuide(["rawNonce":"offline-raw-nonce"],cafeDirectorySelection:["rawNonce":__NONCE_ALIAS__]) as! [String:Any]
  check(wire[__NONCE_ALIAS__] as? String == "offline-raw-nonce" && wire["rawNonce"] == nil,"shipping Profile alias changes only the nonce field name, never its value")
  for mode in 0..<5 {
   let delegate=WevVGlazeVideoDialController(), host=UIViewController()
   if mode==0 { host.view.window=nil }
   if mode==1 { host.view.window!.isHidden=true }
   if mode==2 { host.view.window!.windowScene!.activationState = .background }
   if mode==3 { host.isBeingDismissed=true }
   if mode==4 { host.view.window!.windowScene=nil }
   let previous=ASAuthorizationController.latest
   var calls=0
   delegate.configureSugarTextField(firstBiteJournal:host) { credential,nonce,error in
    calls+=1
    check(credential==nil && nonce==nil && (error as? ASAuthorizationError)?.code == .notInteractive,"invalid presentation is rejected before requesting Apple credentials")
   }
   check(calls==1 && ASAuthorizationController.latest === previous,"invalid host starts no authorization controller")
   host.view.window=UIWindow();host.isBeingDismissed=false
   delegate.configureSugarTextField(firstBiteJournal:host) { _,_,_ in }
   check(ASAuthorizationController.latest !== previous,"presentation failure can retry once the host is visible")
   check(delegate.presentationAnchor(for:ASAuthorizationController.latest) === host.view.window,"authorization uses the actual host window")
  }
  let delegate=WevVGlazeVideoDialController(), host=UIViewController()
  var raw: String?, error: Error?, received: ASAuthorizationAppleIDCredential?, calls=0
  func begin() { delegate.configureSugarTextField(firstBiteJournal:host) { received=$0;raw=$1;error=$2;calls+=1 } }
  var nonces=Set<String>()
  for _ in 0..<100 {
   raw=nil;error=nil;begin()
   let controller=ASAuthorizationController.latest!, hashed=controller.request.nonce!
   check(hashed.count==64 && controller.request.requestedScopes.count==2,"hash and requested scopes")
   let count=calls;begin()
   check(ASAuthorizationController.latest === controller && calls==count,"duplicate tap preserves in-flight nonce")
   delegate.authorizationController(controller:controller,didCompleteWithAuthorization:ASAuthorization(credential:ASAuthorizationAppleIDCredential()))
   check(error==nil && received != nil && raw?.count==64,"raw nonce delivered with credential")
   check(SHA256.hash(data:Data(raw!.utf8)).map{String(format:"%02x",$0)}.joined()==hashed,"business raw nonce matches SHA256 value sent to Apple")
   check(nonces.insert(raw!).inserted,"fresh unpredictable material per authorization")
   let after=calls
   delegate.authorizationController(controller:controller,didCompleteWithAuthorization:ASAuthorization(credential:ASAuthorizationAppleIDCredential()))
   check(calls==after,"one authorization cannot complete twice")
  }
  begin();let canceled=ASAuthorizationController.latest!
  delegate.authorizationController(controller:canceled,didCompleteWithError:ASAuthorizationError.canceled)
  check(raw==nil && received==nil && error==nil,"cancellation clears nonce without an error")
  begin();let current=ASAuthorizationController.latest!, before=calls
  delegate.authorizationController(controller:canceled,didCompleteWithAuthorization:ASAuthorization(credential:ASAuthorizationAppleIDCredential()))
  check(calls==before && ASAuthorizationController.latest === current,"late old authorization cannot take the new nonce")
  delegate.authorizationController(controller:current,didCompleteWithError:ASAuthorizationError.failed)
  check(raw==nil && received==nil && error != nil,"system failure clears nonce")
  for credential in [ASAuthorizationAppleIDCredential(user:""),ASAuthorizationAppleIDCredential(token:nil),ASAuthorizationAppleIDCredential(token:Data())] {
   begin();delegate.authorizationController(controller:ASAuthorizationController.latest,didCompleteWithAuthorization:ASAuthorization(credential:credential))
   check(raw==nil && received==nil && error != nil,"malformed credential does not leak or reuse nonce")
  }
  print("PASS: \(checks) shipping Apple delegate nonce checks; actual secure randomness/SHA256, duplicate taps, repeat/cancel/late callbacks")
 }
}
'''
source=(APP_SOURCES/'WevEnd/WevVGlazeVideoDialController.swift').read_text()
source='\n'.join(line for line in source.splitlines() if not line.startswith('import '))
wire=declaration((SUPPORT_SOURCES/'NertyuChoiceStackLayer.swift').read_text(),'private static func cafeAtlasGuide(').replace('private static','static')
files=decode_bundle((SUPPORT_SOURCES/'vanillaBeanIcingDonut.data').read_bytes())
alias=config_json(files['config/opi-profile.js'],'OPI_PROFILE')[0]['aliases']['field']['rawNonce']
checks=CHECKS.replace('__NONCE_ALIAS__',json.dumps(alias))
with tempfile.TemporaryDirectory(prefix='wevv-apple-nonce-') as temporary:
    root=Path(temporary);(root/'Probe.swift').write_text(STUBS+'\nenum AppleWire { '+wire+' }\n'+source+'\n'+checks)
    subprocess.run(['xcrun','swiftc','-parse-as-library','-swift-version','5','-default-isolation','MainActor',str(STRING_HELPER),str(root/'Probe.swift'),'-o',str(root/'probe')],check=True)
    subprocess.run([str(root/'probe')],check=True,timeout=30)
