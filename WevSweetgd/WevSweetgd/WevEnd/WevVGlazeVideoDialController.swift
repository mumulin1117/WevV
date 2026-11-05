import UIKit
import AuthenticationServices

@MainActor
final class WevVGlazeVideoDialController: NSObject, ASAuthorizationControllerDelegate, ASAuthorizationControllerPresentationContextProviding {
    private weak var firstBiteJournal: UIViewController?
    private var glazeContentTask: ASAuthorizationController?
    private var onWevvDonutReady: ((ASAuthorizationAppleIDCredential?, Error?) -> Void)?

    func configureSugarTextField(firstBiteJournal: UIViewController, onWevvDonutReady: @escaping (ASAuthorizationAppleIDCredential?, Error?) -> Void) {
        guard glazeContentTask == nil else { return }
        self.firstBiteJournal = firstBiteJournal
        self.onWevvDonutReady = onWevvDonutReady
        let request = ASAuthorizationAppleIDProvider().createRequest()
        request.requestedScopes = [.fullName, .email]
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
        glazeContentTask = nil
        onWevvDonutReady = nil
        guard let credentials = authorization.credential as? ASAuthorizationAppleIDCredential,
              !credentials.user.isEmpty, let token = credentials.identityToken, !token.isEmpty else {
            completion?(nil, accountGroup.buildPastryDetailContent)
            return
        }
        completion?(credentials, nil)
    }

    func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
        guard controller === glazeContentTask else { return }
        let completion = onWevvDonutReady
        glazeContentTask = nil
        onWevvDonutReady = nil
        if (error as? ASAuthorizationError)?.code == .canceled { completion?(nil, nil) }
        else { completion?(nil, error) }
    }
}
