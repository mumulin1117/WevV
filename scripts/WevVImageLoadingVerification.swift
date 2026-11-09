import UIKit
import Foundation

final class FixtureProtocol: URLProtocol {
    static let lock = NSLock()
    static var requests: [String: Int] = [:]
    static var stops: [String: Int] = [:]
    static var picture = Data()
    var work: DispatchWorkItem?
    override class func canInit(with request: URLRequest) -> Bool { true }
    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }
    static func count(_ path: String, cancelled: Bool = false) -> Int {
        lock.lock(); defer { lock.unlock() }
        return (cancelled ? stops : requests)[path, default: 0]
    }
    override func startLoading() {
        let path = request.url!.path
        Self.lock.lock(); Self.requests[path, default: 0] += 1; Self.lock.unlock()
        let work = DispatchWorkItem { [weak self] in
            guard let self else { return }
            let status = path == "/404" ? 404 : 200
            let response = HTTPURLResponse(url: self.request.url!, statusCode: status, httpVersion: "HTTP/1.1", headerFields: ["Content-Type": "image/png"])!
            self.client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
            self.client?.urlProtocol(self, didLoad: path == "/bad" ? Data([1, 2, 3]) : Self.picture)
            self.client?.urlProtocolDidFinishLoading(self)
        }
        self.work = work
        DispatchQueue.global().asyncAfter(deadline: .now() + (path.contains("slow") ? 0.3 : 0.08), execute: work)
    }
    override func stopLoading() {
        work?.cancel()
        Self.lock.lock(); Self.stops[request.url!.path, default: 0] += 1; Self.lock.unlock()
    }
}

@main struct Checks {
    @MainActor static func main() async {
        var checks = 0
        func check(_ value: @autoclosure () -> Bool, _ name: String) {
            guard value() else { fatalError("FAIL: " + name) }
            checks += 1
        }
        func pause(_ duration: Double = 0.5) async { try? await Task.sleep(nanoseconds: UInt64(duration * 1_000_000_000)) }
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 2400, height: 1600))
        FixtureProtocol.picture = renderer.image { context in
            UIColor.red.setFill(); context.fill(CGRect(x: 0, y: 0, width: 2400, height: 1600))
        }.pngData()!
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [FixtureProtocol.self]
        configuration.urlCache = nil
        let loader = crustCaramelizationStudy(bakeryAtlasDiary: URLSession(configuration: configuration))
        func view(_ size: CGFloat = 40) -> UIImageView { UIImageView(frame: CGRect(x: 0, y: 0, width: size, height: size)) }
        func load(_ path: String?, _ view: UIImageView) {
            loader.applyPortraitAsset(path.map { "https://fixture.invalid" + $0 }, aromaticCardamomAroma: view)
        }
        let a = view(), b = view()
        a.image = UIImage(systemName: "star")
        load(nil, a)
        check(a.image == nil && a.backgroundColor != nil, "nil only background")
        loader.applyPortraitAsset("file:///tmp/a.png", aromaticCardamomAroma: a)
        check(a.image == nil, "reject non HTTP")
        load("/shared", a); load("/shared", b)
        check(a.image == nil && b.image == nil, "no loading artwork")
        await pause()
        check(a.image != nil && b.image != nil, "both subscribers display")
        check(FixtureProtocol.count("/shared") == 1, "same URL coalesced")
        check(max(a.image!.size.width, a.image!.size.height) <= 128, "background thumbnail downsample")
        let displayed = a.image
        load("/shared", a)
        check(a.image === displayed, "no same URL flicker")
        let c = view(); load("/shared", c)
        check(c.image === displayed, "memory cache immediate")
        await pause(0.03)
        check(FixtureProtocol.count("/shared") == 1, "memory avoids network")
        let small = view(), large = view(170)
        load("/sizes-slow", small); load("/sizes-slow", large)
        await pause()
        check(FixtureProtocol.count("/sizes-slow") == 1, "different sizes share download")
        check(small.image != nil && large.image != nil && small.image!.size.width < large.image!.size.width, "size specific thumbnails")
        load("/old-slow", a)
        await pause(0.02)
        load("/new", a)
        await pause(0.18)
        let newImage = a.image
        check(newImage != nil, "new binding displays")
        await pause(0.25)
        check(a.image === newImage, "old response cannot overwrite")
        load("/one-slow", a); load("/one-slow", b)
        await pause(0.03)
        loader.cancelCitrusTray(a)
        await pause()
        check(a.image == nil && b.image != nil, "cancel one retains other subscriber")
        check(FixtureProtocol.count("/one-slow") == 1, "cancel does not duplicate")
        load("/last-slow", a)
        await pause(0.03)
        loader.cancelCitrusTray(a)
        await pause(0.1)
        check(FixtureProtocol.count("/last-slow", cancelled: true) == 1, "last subscriber cancels transfer")
        check(a.image == nil, "cancel has no late image")
        load("/last-slow", a)
        await pause()
        check(a.image != nil && FixtureProtocol.count("/last-slow") == 2, "cancelled request can restart")
        var released: UIImageView? = view()
        weak var weakView = released
        load("/released-slow", released!)
        await pause(0.03)
        released = nil
        await pause(0.1)
        check(weakView == nil && FixtureProtocol.count("/released-slow", cancelled: true) == 1, "view deinit cancels without retain cycle")
        load("/404", a); load("/bad", b)
        await pause()
        check(a.image == nil && b.image == nil, "HTTP and decode failures show background")
        load("/bad", b)
        await pause()
        check(FixtureProtocol.count("/bad") == 2, "failure can retry")
        load("/shared", a)
        check(a.image != nil, "cache survives cell reuse")
        NotificationCenter.default.post(name: UIApplication.didReceiveMemoryWarningNotification, object: nil)
        let fresh = view(); load("/shared", fresh)
        check(fresh.image == nil, "memory warning purges decoded cache")
        await pause()
        check(fresh.image != nil && FixtureProtocol.count("/shared") == 2, "reload after cache purge")
        load(nil, a); await pause(0.03)
        check(a.image == nil, "clearing binding clears former image")
        print("Native image pipeline checks passed: \(checks)")
    }
}
