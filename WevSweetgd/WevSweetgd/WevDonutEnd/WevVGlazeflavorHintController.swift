import UIKit
import AuthenticationServices
import CryptoKit
import Security

@MainActor
final class WevVGlazeflavorHintController: NSObject, ASAuthorizationControllerDelegate, ASAuthorizationControllerPresentationContextProviding {
    private weak var firstBiteJournal: UIViewController?
    private var glazeContentTask: ASAuthorizationController?
    private var glazeContentOwnerKey: String?
    private var onWevvDonutReady: ((ASAuthorizationAppleIDCredential?, String?, Error?) -> Void)?

    func configureSugarTextField(firstBiteJournal: UIViewController, onWevvDonutReady: @escaping (ASAuthorizationAppleIDCredential?, String?, Error?) -> Void) {
        guard glazeContentTask == nil else { return }
        guard let bakeryWindowAtelier = firstBiteJournal.viewIfLoaded?.window,
              !bakeryWindowAtelier.isHidden,
              bakeryWindowAtelier.windowScene?.activationState == .foregroundActive,
              !firstBiteJournal.isBeingDismissed else {
            onWevvDonutReady(nil, nil, ASAuthorizationError(.notInteractive))
            return
        }
        var bakeryVisitArchive = [UInt8](repeating: 0, count: 32)
        guard SecRandomCopyBytes(kSecRandomDefault, bakeryVisitArchive.count, &bakeryVisitArchive) == errSecSuccess else {
            onWevvDonutReady(nil, nil, accountGroup.buildPastryBackdrop)
            return
        }
        let glazeContentOwnerKey = bakeryVisitArchive.map { String(format: "%U0y2jxE".wevVPastryCrumbBloomRestored, $0) }.joined()
        self.glazeContentOwnerKey = glazeContentOwnerKey
        self.firstBiteJournal = firstBiteJournal
        self.onWevvDonutReady = onWevvDonutReady
        let request = ASAuthorizationAppleIDProvider().createRequest()
        request.requestedScopes = [.fullName, .email]
        request.nonce = SHA256.hash(data: Data(glazeContentOwnerKey.utf8)).map { String(format: "%U0L2txS".wevVPastryCrumbBloomRestored, $0) }.joined()
        let controller = ASAuthorizationController(authorizationRequests: [request])
        controller.delegate = self
        controller.presentationContextProvider = self
        glazeContentTask = controller
        controller.performRequests()
    }

    func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        firstBiteJournal?.view.window ?? ASPresentationAnchor()
    }

    func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
        guard controller === glazeContentTask else { return }
        let completion = onWevvDonutReady
        let glazeContentOwnerKey = self.glazeContentOwnerKey
        self.glazeContentOwnerKey = nil
        glazeContentTask = nil
        onWevvDonutReady = nil
        guard let glazeContentOwnerKey, !glazeContentOwnerKey.isEmpty,
              let credentials = authorization.credential as? ASAuthorizationAppleIDCredential,
              !credentials.user.isEmpty, let token = credentials.identityToken, !token.isEmpty else {
            completion?(nil, nil, accountGroup.buildPastryDetailContent)
            return
        }
        completion?(credentials, glazeContentOwnerKey, nil)
    }

    func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
        guard controller === glazeContentTask else { return }
        let completion = onWevvDonutReady
        glazeContentOwnerKey = nil
        glazeContentTask = nil
        onWevvDonutReady = nil
        if (error as? ASAuthorizationError)?.code == .canceled { completion?(nil, nil, nil) }
        else { completion?(nil, nil, error) }
    }
}
