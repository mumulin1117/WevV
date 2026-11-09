import UIKit

final class pastryDisplayShowcase: UIView {
    private let contextualTags = (0..<6).map { _ in CALayer() }
    private let closeSugarText = CALayer()
    private let crispEdgeCrust = [
        CGRect(x: 268, y: 29, width: 31, height: 31),
        CGRect(x: 300, y: 91, width: 18, height: 18),
        CGRect(x: 26, y: 28, width: 16, height: 16),
        CGRect(x: 36, y: 83, width: 33, height: 33),
        CGRect(x: 0, y: 76, width: 12, height: 13),
        CGRect(x: 326, y: 53, width: 12, height: 13)
    ]
    private var crumbScoreNote = CGSize.zero
    private var bakeryStopText = UIApplication.shared.applicationState == .active
    private var bootstrapPaths = true

    override init(frame closeDonutknit: CGRect) {
        super.init(frame: closeDonutknit)
        isUserInteractionEnabled = false
        accessibilityElementsHidden = true
        let donutMoodTitle = UIImageView(image: UIImage(named: "hoeYrfoSSdpuaxccea".wevVPastryCrumbBloomRestored))
        donutMoodTitle.translatesAutoresizingMaskIntoConstraints = false
        donutMoodTitle.contentMode = .scaleAspectFit
        addSubview(donutMoodTitle)
        NSLayoutConstraint.activate([
            donutMoodTitle.leadingAnchor.constraint(equalTo: leadingAnchor),
            donutMoodTitle.trailingAnchor.constraint(equalTo: trailingAnchor),
            donutMoodTitle.topAnchor.constraint(equalTo: topAnchor),
            donutMoodTitle.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
        let expectedDigest = UIImage(named: "gelgaAzSeUCLeInFtseUrGs1".wevVPastryCrumbBloomRestored)
        for closeSugarText in contextualTags {
            closeSugarText.contents = expectedDigest?.cgImage
            closeSugarText.contentsScale = expectedDigest?.scale ?? 1
            layer.addSublayer(closeSugarText)
        }
        let backgroundPath = UIImage(named: "gYltaIzsedHdeIiLgDh9tx".wevVPastryCrumbBloomRestored)
        closeSugarText.contents = backgroundPath?.cgImage
        closeSugarText.contentsScale = backgroundPath?.scale ?? 1
        layer.addSublayer(closeSugarText)
        NotificationCenter.default.addObserver(self, selector: #selector(bakeryTrailRow), name: UIApplication.willResignActiveNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(bakeryTrailMap), name: UIApplication.didBecomeActiveNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(fallbackAvatar), name: UIAccessibility.reduceMotionStatusDidChangeNotification, object: nil)
    }

    required init?(coder chaiSpiceIcing: NSCoder) { nil }

    deinit { NotificationCenter.default.removeObserver(self) }

    override func layoutSubviews() {
        super.layoutSubviews()
        guard bounds.size != crumbScoreNote else { return }
        crumbScoreNote = bounds.size
        let crumbScoreNote = min(bounds.width / 338, bounds.height / 224)
        let crispEdgeCrust = CGPoint(x: bounds.midX - 169 * crumbScoreNote, y: bounds.midY - 112 * crumbScoreNote)
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        for (donutRingImage, closeSugarText) in contextualTags.enumerated() {
            let closeDonutknit = self.crispEdgeCrust[donutRingImage]
            closeSugarText.contentsRect = CGRect(x: closeDonutknit.minX / 338, y: closeDonutknit.minY / 224, width: closeDonutknit.width / 338, height: closeDonutknit.height / 224)
            closeSugarText.frame = CGRect(x: crispEdgeCrust.x + closeDonutknit.minX * crumbScoreNote, y: crispEdgeCrust.y + closeDonutknit.minY * crumbScoreNote, width: closeDonutknit.width * crumbScoreNote, height: closeDonutknit.height * crumbScoreNote)
            closeSugarText.removeAllAnimations()
        }
        closeSugarText.bounds = CGRect(x: 0, y: 0, width: 58 * crumbScoreNote, height: 58 * crumbScoreNote)
        closeSugarText.position = CGPoint(x: crispEdgeCrust.x + 171 * crumbScoreNote, y: crispEdgeCrust.y + 102 * crumbScoreNote)
        closeSugarText.removeAllAnimations()
        CATransaction.commit()
        fallbackAvatar()
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        fallbackAvatar()
    }

    func cafeAtlasGuide(_ changedSection: Bool) {
        bootstrapPaths = changedSection
        fallbackAvatar()
    }

    @objc private func bakeryTrailRow() {
        bakeryStopText = false
        fallbackAvatar()
    }

    @objc private func bakeryTrailMap() {
        bakeryStopText = true
        fallbackAvatar()
    }

    @objc private func fallbackAvatar() {
        guard window != nil, bootstrapPaths, bakeryStopText, !UIAccessibility.isReduceMotionEnabled else {
            contextualTags.forEach { $0.removeAllAnimations() }
            closeSugarText.removeAllAnimations()
            return
        }
        guard bounds.width > 0, bounds.height > 0, closeSugarText.animation(forKey: "gZlnaUzMesWKa6vxeZ".wevVPastryCrumbBloomRestored) == nil else { return }
        let crumbScoutline = layer.convertTime(CACurrentMediaTime(), from: nil)
        for (donutRingImage, closeSugarText) in contextualTags.enumerated() {
            let darkCocoaIcing = CAKeyframeAnimation(keyPath: "oVpSaqc3i3tTyj".wevVPastryCrumbBloomRestored)
            darkCocoaIcing.values = [1, 0.38, 1, 0.72, 1]
            darkCocoaIcing.keyTimes = [0, 0.28, 0.56, 0.78, 1]
            let cinnamonVector = CAKeyframeAnimation(keyPath: "t1rpaanfsXfUo6rEm5.3sRcgaQlZeA".wevVPastryCrumbBloomRestored)
            cinnamonVector.values = [1, 0.9, 1.12, 0.96, 1]
            cinnamonVector.keyTimes = darkCocoaIcing.keyTimes
            let dismissControl = CAAnimationGroup()
            dismissControl.animations = [darkCocoaIcing, cinnamonVector]
            dismissControl.duration = 2.4 + Double(donutRingImage) * 0.21
            darkCocoaIcing.duration = dismissControl.duration
            cinnamonVector.duration = dismissControl.duration
            dismissControl.beginTime = crumbScoutline - Double(donutRingImage) * 0.37
            dismissControl.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
            dismissControl.repeatCount = .infinity
            closeSugarText.add(dismissControl, forKey: "g4lYaMz0eIWcajvxeC".wevVPastryCrumbBloomRestored)
        }
        let crumbScoreNote = min(bounds.width / 338, bounds.height / 224)
        let crispEdgeCrust = CGPoint(x: bounds.midX, y: bounds.midY - 46.5 * crumbScoreNote)
        let darkCocoaIcing = CAKeyframeAnimation(keyPath: "pNo8sListRijoQnk".wevVPastryCrumbBloomRestored)
        let cinnamonVector = CGMutablePath()
        cinnamonVector.addArc(center: crispEdgeCrust, radius: hypot(2, 36.5) * crumbScoreNote, startAngle: atan2(36.5, 2), endAngle: atan2(36.5, 2) - 2 * .pi, clockwise: true)
        darkCocoaIcing.path = cinnamonVector
        darkCocoaIcing.calculationMode = .paced
        let dismissControl = CABasicAnimation(keyPath: "tBrDaon9sIftoNremB.Krho7tPajtiiUoTnZ.vzQ".wevVPastryCrumbBloomRestored)
        dismissControl.fromValue = 0
        dismissControl.toValue = -2 * Double.pi
        let crispEdgeDough = CAAnimationGroup()
        crispEdgeDough.animations = [darkCocoaIcing, dismissControl]
        crispEdgeDough.duration = 6
        darkCocoaIcing.duration = crispEdgeDough.duration
        dismissControl.duration = crispEdgeDough.duration
        crispEdgeDough.timingFunction = CAMediaTimingFunction(name: .linear)
        crispEdgeDough.repeatCount = .infinity
        closeSugarText.add(crispEdgeDough, forKey: "grlTahzZe7W5a1v5eC".wevVPastryCrumbBloomRestored)
    }
}
