import UIKit
import ImageIO
import ObjectiveC

@MainActor
final class crustCaramelizationStudy: NSObject {
    static let pastryTrailDiary = crustCaramelizationStudy()
    private static var glazeContentOwnerKey: UInt8 = 0
    private let glazeImageCache = NSCache<NSString, bakerChoiceNotes>()
    private let brunchRouteRoute: URLSession
    private var glazeOwnerNameTasks: [URL: (batchKey: UUID, task: Task<Data?, Never>, seenKeys: Set<UUID>)] = [:]
    private var glazeOwnerNames: [String: (batchKey: UUID, task: Task<UIImage?, Never>, seenKeys: Set<UUID>)] = [:]

    private final class flavorNoteStack {
        let urlText: String
        var glazeContentTask: Task<Void, Never>?
        init(urlText: String) { self.urlText = urlText }
        deinit { glazeContentTask?.cancel() }
    }

    private final class bakerChoiceNotes: NSObject {
        let image: UIImage
        let expiry: TimeInterval
        init(image: UIImage) {
            self.image = image
            expiry = ProcessInfo.processInfo.systemUptime + 300
        }
    }

    init(brunchRouteRoute: URLSession? = nil) {
        if let brunchRouteRoute { self.brunchRouteRoute = brunchRouteRoute }
        else {
            let configuration = URLSessionConfiguration.default
            configuration.urlCache = URLCache(memoryCapacity: 8 * 1024 * 1024, diskCapacity: 128 * 1024 * 1024, diskPath: "wceUvIv4-Dn8aXtFiNvGe1-Rijmwa7gtepsn".wevVPastryCrumbBloomRestored)
            configuration.requestCachePolicy = .useProtocolCachePolicy
            configuration.timeoutIntervalForRequest = 30
            configuration.timeoutIntervalForResource = 45
            configuration.httpMaximumConnectionsPerHost = 4
            self.brunchRouteRoute = URLSession(configuration: configuration)
        }
        super.init()
        glazeImageCache.totalCostLimit = 48 * 1024 * 1024
        glazeImageCache.countLimit = 200
        NotificationCenter.default.addObserver(self, selector: #selector(resetTastingParlorOwnerNames), name: UIApplication.didReceiveMemoryWarningNotification, object: nil)
    }

    @objc private func resetTastingParlorOwnerNames() { glazeImageCache.removeAllObjects() }

    func cancelGlazeEntryPreparation(_ imageView: UIImageView) {
        (objc_getAssociatedObject(imageView, &Self.glazeContentOwnerKey) as? flavorNoteStack)?.glazeContentTask?.cancel()
        objc_setAssociatedObject(imageView, &Self.glazeContentOwnerKey, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    }

    func setGlazeRemoteImage(_ urlText: String?, on imageView: UIImageView) {
        imageView.backgroundColor = UIColor(red: 35.2 / 255, green: 29.92 / 255, blue: 61.16 / 255, alpha: 1)
        guard let urlText, let url = URL(string: urlText),
              ["hFtztZpusy".wevVPastryCrumbBloomRestored, "hMt9ttp7".wevVPastryCrumbBloomRestored].contains(url.scheme?.lowercased() ?? "".wevVPastryCrumbBloomRestored), url.host != nil else {
            cancelGlazeEntryPreparation(imageView)
            imageView.image = nil
            return
        }
        let previous = objc_getAssociatedObject(imageView, &Self.glazeContentOwnerKey) as? flavorNoteStack
        let diameter = configureGlazeStatusLabel(imageView)
        let key = url.absoluteString + "#6".wevVPastryCrumbBloomRestored + String(diameter)
        if let cached = glazeImageCache.object(forKey: key as NSString), cached.expiry > ProcessInfo.processInfo.systemUptime {
            cancelGlazeEntryPreparation(imageView)
            objc_setAssociatedObject(imageView, &Self.glazeContentOwnerKey, flavorNoteStack(urlText: key), .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            imageView.image = cached.image
            return
        }
        if previous?.urlText == key, previous?.glazeContentTask != nil { return }
        cancelGlazeEntryPreparation(imageView)
        if previous?.urlText != key { imageView.image = nil }
        let state = flavorNoteStack(urlText: key)
        objc_setAssociatedObject(imageView, &Self.glazeContentOwnerKey, state, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        state.glazeContentTask = Task { [weak self, weak imageView, weak state] in
            guard let image = await self?.loadGlazeContent(url, key: key, diameter: diameter), !Task.isCancelled,
                  let imageView, let state,
                  objc_getAssociatedObject(imageView, &Self.glazeContentOwnerKey) as? flavorNoteStack === state else {
                state?.glazeContentTask = nil
                return
            }
            imageView.image = image
            state.glazeContentTask = nil
        }
    }

    private func configureGlazeStatusLabel(_ imageView: UIImageView) -> Int {
        var diameter = max(imageView.bounds.width, imageView.bounds.height)
        if diameter <= 0 {
            for constraint in imageView.constraints where constraint.isActive && constraint.secondItem == nil && (constraint.firstAttribute == .width || constraint.firstAttribute == .height) {
                diameter = max(diameter, constraint.constant)
            }
        }
        let count = diameter > 0 ? diameter * max(1, imageView.traitCollection.displayScale) : 768
        return [128, 256, 512, 768, 1024, 1536].first { CGFloat($0) >= count } ?? 1536
    }

    private func loadGlazeContent(_ url: URL, key: String, diameter: Int) async -> UIImage? {
        guard !Task.isCancelled else { return nil }
        let requestID = UUID()
        if glazeOwnerNames[key] == nil {
            let batchKey = UUID()
            let task = Task { [weak self] () -> UIImage? in
                guard let data = await self?.glazeCounterBakery(url), !Task.isCancelled else { return nil }
                let image = await Task.detached(priority: .utility) {
                    guard !Task.isCancelled else { return nil as UIImage? }
                    return Self.makeFrostingAvatarImage(data, diameter: diameter)
                }.value
                guard !Task.isCancelled, let image else { return nil }
                self?.glazeImageCache.setObject(bakerChoiceNotes(image: image), forKey: key as NSString, cost: (image.cgImage?.bytesPerRow ?? 0) * (image.cgImage?.height ?? 0))
                return image
            }
            glazeOwnerNames[key] = (batchKey, task, [])
        }
        guard let entry = glazeOwnerNames[key] else { return nil }
        glazeOwnerNames[key]?.seenKeys.insert(requestID)
        return await withTaskCancellationHandler {
            let image = await entry.task.value
            dropPastryEditCanvas(key, batchKey: entry.batchKey, requestID: requestID)
            return Task.isCancelled ? nil : image
        } onCancel: {
            Task { @MainActor [weak self] in self?.dropPastryEditCanvas(key, batchKey: entry.batchKey, requestID: requestID) }
        }
    }

    private func dropPastryEditCanvas(_ key: String, batchKey: UUID, requestID: UUID) {
        guard glazeOwnerNames[key]?.batchKey == batchKey else { return }
        glazeOwnerNames[key]?.seenKeys.remove(requestID)
        if glazeOwnerNames[key]?.seenKeys.isEmpty == true {
            glazeOwnerNames[key]?.task.cancel()
            glazeOwnerNames[key] = nil
        }
    }

    private func glazeCounterBakery(_ url: URL) async -> Data? {
        guard !Task.isCancelled else { return nil }
        let requestID = UUID()
        if glazeOwnerNameTasks[url] == nil {
            let session = brunchRouteRoute
            let task = Task { () -> Data? in
                guard let (data, response) = try? await session.data(from: url), !Task.isCancelled,
                      let response = response as? HTTPURLResponse, (200..<300).contains(response.statusCode),
                      !data.isEmpty, data.count <= 20 * 1024 * 1024 else { return nil }
                return data
            }
            glazeOwnerNameTasks[url] = (UUID(), task, [])
        }
        guard let entry = glazeOwnerNameTasks[url] else { return nil }
        glazeOwnerNameTasks[url]?.seenKeys.insert(requestID)
        return await withTaskCancellationHandler {
            let data = await entry.task.value
            resetGlazeContentOwner(url, batchKey: entry.batchKey, requestID: requestID)
            return Task.isCancelled ? nil : data
        } onCancel: {
            Task { @MainActor [weak self] in self?.resetGlazeContentOwner(url, batchKey: entry.batchKey, requestID: requestID) }
        }
    }

    private func resetGlazeContentOwner(_ url: URL, batchKey: UUID, requestID: UUID) {
        guard glazeOwnerNameTasks[url]?.batchKey == batchKey else { return }
        glazeOwnerNameTasks[url]?.seenKeys.remove(requestID)
        if glazeOwnerNameTasks[url]?.seenKeys.isEmpty == true {
            glazeOwnerNameTasks[url]?.task.cancel()
            glazeOwnerNameTasks[url] = nil
        }
    }

    nonisolated private static func makeFrostingAvatarImage(_ data: Data, diameter: Int) -> UIImage? {
        guard let source = CGImageSourceCreateWithData(data as CFData, [kCGImageSourceShouldCache: false] as CFDictionary),
              let image = CGImageSourceCreateThumbnailAtIndex(source, 0, [
                kCGImageSourceCreateThumbnailFromImageAlways: true,
                kCGImageSourceCreateThumbnailWithTransform: true,
                kCGImageSourceThumbnailMaxPixelSize: diameter,
                kCGImageSourceShouldCacheImmediately: true
              ] as CFDictionary) else { return nil }
        return UIImage(cgImage: image)
    }
}
