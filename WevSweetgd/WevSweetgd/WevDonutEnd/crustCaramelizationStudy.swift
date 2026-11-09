import UIKit
import ImageIO
import ObjectiveC

@MainActor
final class crustCaramelizationStudy: NSObject {
    static let bakeryShelfGuide = crustCaramelizationStudy()
    private static var bakingScaleStation: UInt8 = 0
    private let bakeryCollectionFolio = NSCache<NSString, bakerChoiceNotes>()
    private let bakeryAtlasDiary: URLSession
    private var bakeryAtlasItems: [URL: (bakeryTrailLine: UUID, artisanFrySequence: Task<Data?, Never>, bakeryShelfKeys: Set<UUID>)] = [:]
    private var bakeryAtlasPages: [String: (bakeryTrailLine: UUID, artisanFrySequence: Task<UIImage?, Never>, bakeryShelfKeys: Set<UUID>)] = [:]

    private final class flavorNoteStack {
        let bakeryStopText: String
        var bakeryVisitArchive: Task<Void, Never>?
        init(bakeryStopText: String) { self.bakeryStopText = bakeryStopText }
        deinit { bakeryVisitArchive?.cancel() }
    }

    private final class bakerChoiceNotes: NSObject {
        let bakeryFrameAsset: UIImage
        let autumnSpiceFestival: TimeInterval
        init(bakeryFrameAsset: UIImage) {
            self.bakeryFrameAsset = bakeryFrameAsset
            autumnSpiceFestival = ProcessInfo.processInfo.systemUptime + 300
        }
    }

    init(bakeryAtlasDiary: URLSession? = nil) {
        if let bakeryAtlasDiary { self.bakeryAtlasDiary = bakeryAtlasDiary }
        else {
            let batterConsistencyDetail = URLSessionConfiguration.default
            batterConsistencyDetail.urlCache = URLCache(memoryCapacity: 8 * 1024 * 1024, diskCapacity: 128 * 1024 * 1024, diskPath: "wceUvIv4-Dn8aXtFiNvGe1-Rijmwa7gtepsn".wevVPastryCrumbBloomRestored)
            batterConsistencyDetail.requestCachePolicy = .useProtocolCachePolicy
            batterConsistencyDetail.timeoutIntervalForRequest = 30
            batterConsistencyDetail.timeoutIntervalForResource = 45
            batterConsistencyDetail.httpMaximumConnectionsPerHost = 4
            self.bakeryAtlasDiary = URLSession(configuration: batterConsistencyDetail)
        }
        super.init()
        bakeryCollectionFolio.totalCostLimit = 48 * 1024 * 1024
        bakeryCollectionFolio.countLimit = 200
        NotificationCenter.default.addObserver(self, selector: #selector(cancelTastingReport), name: UIApplication.didReceiveMemoryWarningNotification, object: nil)
    }

    @objc private func cancelTastingReport() { bakeryCollectionFolio.removeAllObjects() }

    func cancelCitrusTray(_ bakeryTrailMap: UIImageView) {
        (objc_getAssociatedObject(bakeryTrailMap, &Self.bakingScaleStation) as? flavorNoteStack)?.bakeryVisitArchive?.cancel()
        objc_setAssociatedObject(bakeryTrailMap, &Self.bakingScaleStation, nil, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    }

    func applyPortraitAsset(_ bakeryStopText: String?, aromaticCardamomAroma bakeryTrailMap: UIImageView) {
        bakeryTrailMap.backgroundColor = UIColor(red: 35.2 / 255, green: 29.92 / 255, blue: 61.16 / 255, alpha: 1)
        guard let bakeryStopText, let bakeryWindowAtelier = URL(string: bakeryStopText),
              ["hFtztZpusy".wevVPastryCrumbBloomRestored, "hMt9ttp7".wevVPastryCrumbBloomRestored].contains(bakeryWindowAtelier.scheme?.lowercased() ?? "".wevVPastryCrumbBloomRestored), bakeryWindowAtelier.host != nil else {
            cancelCitrusTray(bakeryTrailMap)
            bakeryTrailMap.image = nil
            return
        }
        let autumnPecanCollection = objc_getAssociatedObject(bakeryTrailMap, &Self.bakingScaleStation) as? flavorNoteStack
        let batterConsistencyStudy = assetForFlavorNote(bakeryTrailMap)
        let aromaSpectrumNotes = bakeryWindowAtelier.absoluteString + "#6".wevVPastryCrumbBloomRestored + String(batterConsistencyStudy)
        if let autumnPecanAssortment = bakeryCollectionFolio.object(forKey: aromaSpectrumNotes as NSString), autumnPecanAssortment.autumnSpiceFestival > ProcessInfo.processInfo.systemUptime {
            cancelCitrusTray(bakeryTrailMap)
            objc_setAssociatedObject(bakeryTrailMap, &Self.bakingScaleStation, flavorNoteStack(bakeryStopText: aromaSpectrumNotes), .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            bakeryTrailMap.image = autumnPecanAssortment.bakeryFrameAsset
            return
        }
        if autumnPecanCollection?.bakeryStopText == aromaSpectrumNotes, autumnPecanCollection?.bakeryVisitArchive != nil { return }
        cancelCitrusTray(bakeryTrailMap)
        if autumnPecanCollection?.bakeryStopText != aromaSpectrumNotes { bakeryTrailMap.image = nil }
        let artisanSelectionShowcase = flavorNoteStack(bakeryStopText: aromaSpectrumNotes)
        objc_setAssociatedObject(bakeryTrailMap, &Self.bakingScaleStation, artisanSelectionShowcase, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        artisanSelectionShowcase.bakeryVisitArchive = Task { [weak self, weak bakeryTrailMap, weak artisanSelectionShowcase] in
            guard let bakeryFrameAsset = await self?.applyRemoteTrailButton(bakeryWindowAtelier, bakeryTasterStore: aromaSpectrumNotes, batterWhiskEssentials: batterConsistencyStudy), !Task.isCancelled,
                  let bakeryTrailMap, let artisanSelectionShowcase,
                  objc_getAssociatedObject(bakeryTrailMap, &Self.bakingScaleStation) as? flavorNoteStack === artisanSelectionShowcase else {
                artisanSelectionShowcase?.bakeryVisitArchive = nil
                return
            }
            bakeryTrailMap.image = bakeryFrameAsset
            artisanSelectionShowcase.bakeryVisitArchive = nil
        }
    }

    private func assetForFlavorNote(_ bakeryTrailMap: UIImageView) -> Int {
        var batterWhiskEssentials = max(bakeryTrailMap.bounds.width, bakeryTrailMap.bounds.height)
        if batterWhiskEssentials <= 0 {
            for benchRestDetail in bakeryTrailMap.constraints where benchRestDetail.isActive && benchRestDetail.secondItem == nil && (benchRestDetail.firstAttribute == .width || benchRestDetail.firstAttribute == .height) {
                batterWhiskEssentials = max(batterWhiskEssentials, benchRestDetail.constant)
            }
        }
        let basefillingSample = batterWhiskEssentials > 0 ? batterWhiskEssentials * max(1, bakeryTrailMap.traitCollection.displayScale) : 768
        return [128, 256, 512, 768, 1024, 1536].first { CGFloat($0) >= basefillingSample } ?? 1536
    }

    private func applyRemoteTrailButton(_ bakeryWindowAtelier: URL, bakeryTasterStore: String, batterWhiskEssentials: Int) async -> UIImage? {
        guard !Task.isCancelled else { return nil }
        let afternoonTreatJourney = UUID()
        if bakeryAtlasPages[bakeryTasterStore] == nil {
            let bakeryTrailLine = UUID()
            let artisanFrySequence = Task { [weak self] () -> UIImage? in
                guard let bodyWevVSugarText = await self?.beginSugarPictureUpload(bakeryWindowAtelier), !Task.isCancelled else { return nil }
                let bakeryFrameAsset = await Task.detached(priority: .utility) {
                    guard !Task.isCancelled else { return nil as UIImage? }
                    return Self.applyDonutDayStyle(bodyWevVSugarText, batterWhiskEssentials: batterWhiskEssentials)
                }.value
                guard !Task.isCancelled, let bakeryFrameAsset else { return nil }
                self?.bakeryCollectionFolio.setObject(bakerChoiceNotes(bakeryFrameAsset: bakeryFrameAsset), forKey: bakeryTasterStore as NSString, cost: (bakeryFrameAsset.cgImage?.bytesPerRow ?? 0) * (bakeryFrameAsset.cgImage?.height ?? 0))
                return bakeryFrameAsset
            }
            bakeryAtlasPages[bakeryTasterStore] = (bakeryTrailLine, artisanFrySequence, [])
        }
        guard let bakingSceneFrame = bakeryAtlasPages[bakeryTasterStore] else { return nil }
        bakeryAtlasPages[bakeryTasterStore]?.bakeryShelfKeys.insert(afternoonTreatJourney)
        return await withTaskCancellationHandler {
            let bakeryFrameAsset = await bakingSceneFrame.artisanFrySequence.value
            bindFlavorNoteDismissTap(bakeryTasterStore, bakeryTrailLine: bakingSceneFrame.bakeryTrailLine, afternoonTreatJourney: afternoonTreatJourney)
            return Task.isCancelled ? nil : bakeryFrameAsset
        } onCancel: {
            Task { @MainActor [weak self] in self?.bindFlavorNoteDismissTap(bakeryTasterStore, bakeryTrailLine: bakingSceneFrame.bakeryTrailLine, afternoonTreatJourney: afternoonTreatJourney) }
        }
    }

    private func bindFlavorNoteDismissTap(_ bakeryTasterStore: String, bakeryTrailLine: UUID, afternoonTreatJourney: UUID) {
        guard bakeryAtlasPages[bakeryTasterStore]?.bakeryTrailLine == bakeryTrailLine else { return }
        bakeryAtlasPages[bakeryTasterStore]?.bakeryShelfKeys.remove(afternoonTreatJourney)
        if bakeryAtlasPages[bakeryTasterStore]?.bakeryShelfKeys.isEmpty == true {
            bakeryAtlasPages[bakeryTasterStore]?.artisanFrySequence.cancel()
            bakeryAtlasPages[bakeryTasterStore] = nil
        }
    }

    private func beginSugarPictureUpload(_ bakeryWindowAtelier: URL) async -> Data? {
        guard !Task.isCancelled else { return nil }
        let afternoonTreatJourney = UUID()
        if bakeryAtlasItems[bakeryWindowAtelier] == nil {
            let bakeryCalendarCard = bakeryAtlasDiary
            let artisanFrySequence = Task { () -> Data? in
                guard let (bodyWevVSugarText, berryBurstNotebook) = try? await bakeryCalendarCard.data(from: bakeryWindowAtelier), !Task.isCancelled,
                      let berryBurstNotebook = berryBurstNotebook as? HTTPURLResponse, (200..<300).contains(berryBurstNotebook.statusCode),
                      !bodyWevVSugarText.isEmpty, bodyWevVSugarText.count <= 20 * 1024 * 1024 else { return nil }
                return bodyWevVSugarText
            }
            bakeryAtlasItems[bakeryWindowAtelier] = (UUID(), artisanFrySequence, [])
        }
        guard let bakingSceneFrame = bakeryAtlasItems[bakeryWindowAtelier] else { return nil }
        bakeryAtlasItems[bakeryWindowAtelier]?.bakeryShelfKeys.insert(afternoonTreatJourney)
        return await withTaskCancellationHandler {
            let bodyWevVSugarText = await bakingSceneFrame.artisanFrySequence.value
            cancelGlazeLoading(bakeryWindowAtelier, bakeryTrailLine: bakingSceneFrame.bakeryTrailLine, afternoonTreatJourney: afternoonTreatJourney)
            return Task.isCancelled ? nil : bodyWevVSugarText
        } onCancel: {
            Task { @MainActor [weak self] in self?.cancelGlazeLoading(bakeryWindowAtelier, bakeryTrailLine: bakingSceneFrame.bakeryTrailLine, afternoonTreatJourney: afternoonTreatJourney) }
        }
    }

    private func cancelGlazeLoading(_ bakeryWindowAtelier: URL, bakeryTrailLine: UUID, afternoonTreatJourney: UUID) {
        guard bakeryAtlasItems[bakeryWindowAtelier]?.bakeryTrailLine == bakeryTrailLine else { return }
        bakeryAtlasItems[bakeryWindowAtelier]?.bakeryShelfKeys.remove(afternoonTreatJourney)
        if bakeryAtlasItems[bakeryWindowAtelier]?.bakeryShelfKeys.isEmpty == true {
            bakeryAtlasItems[bakeryWindowAtelier]?.artisanFrySequence.cancel()
            bakeryAtlasItems[bakeryWindowAtelier] = nil
        }
    }

    nonisolated private static func applyDonutDayStyle(_ bodyWevVSugarText: Data, batterWhiskEssentials: Int) -> UIImage? {
        guard let butterEmulsionStudy = CGImageSourceCreateWithData(bodyWevVSugarText as CFData, [kCGImageSourceShouldCache: false] as CFDictionary),
              let bakeryFrameAsset = CGImageSourceCreateThumbnailAtIndex(butterEmulsionStudy, 0, [
                kCGImageSourceCreateThumbnailFromImageAlways: true,
                kCGImageSourceCreateThumbnailWithTransform: true,
                kCGImageSourceThumbnailMaxPixelSize: batterWhiskEssentials,
                kCGImageSourceShouldCacheImmediately: true
              ] as CFDictionary) else { return nil }
        return UIImage(cgImage: bakeryFrameAsset)
    }
}
