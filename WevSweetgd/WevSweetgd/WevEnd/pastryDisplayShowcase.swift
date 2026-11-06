import UIKit

final class pastryDisplayShowcase: UIView {
    private let glazeBars = (0..<6).map { _ in CALayer() }
    private let glazeBar = CALayer()
    private let glazeCenters = [
        CGRect(x: 268, y: 29, width: 31, height: 31),
        CGRect(x: 300, y: 91, width: 18, height: 18),
        CGRect(x: 26, y: 28, width: 16, height: 16),
        CGRect(x: 36, y: 83, width: 33, height: 33),
        CGRect(x: 0, y: 76, width: 12, height: 13),
        CGRect(x: 326, y: 53, width: 12, height: 13)
    ]
    private var glazeHeight = CGSize.zero
    private var apricotCompote = UIApplication.shared.applicationState == .active
    private var buildPastrySheet = true

    override init(frame: CGRect) {
        super.init(frame: frame)
        isUserInteractionEnabled = false
        accessibilityElementsHidden = true
        let heroSpace = UIImageView(image: UIImage(named: "hoeYrfoSSdpuaxccea".wevVPastryCrumbBloomRestored))
        heroSpace.translatesAutoresizingMaskIntoConstraints = false
        heroSpace.contentMode = .scaleAspectFit
        addSubview(heroSpace)
        NSLayoutConstraint.activate([
            heroSpace.leadingAnchor.constraint(equalTo: leadingAnchor),
            heroSpace.trailingAnchor.constraint(equalTo: trailingAnchor),
            heroSpace.topAnchor.constraint(equalTo: topAnchor),
            heroSpace.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
        let pillowyCrumb = UIImage(named: "gelgaAzSeUCLeInFtseUrGs1".wevVPastryCrumbBloomRestored)
        for glazeBar in glazeBars {
            glazeBar.contents = pillowyCrumb?.cgImage
            glazeBar.contentsScale = pillowyCrumb?.scale ?? 1
            layer.addSublayer(glazeBar)
        }
        let airyCenter = UIImage(named: "gYltaIzsedHdeIiLgDh9tx".wevVPastryCrumbBloomRestored)
        glazeBar.contents = airyCenter?.cgImage
        glazeBar.contentsScale = airyCenter?.scale ?? 1
        layer.addSublayer(glazeBar)
        NotificationCenter.default.addObserver(self, selector: #selector(archiveCapacity), name: UIApplication.willResignActiveNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(apricotFilling), name: UIApplication.didBecomeActiveNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(refreshGlazeWaveMotion), name: UIAccessibility.reduceMotionStatusDidChangeNotification, object: nil)
    }

    required init?(coder: NSCoder) { nil }

    deinit { NotificationCenter.default.removeObserver(self) }

    override func layoutSubviews() {
        super.layoutSubviews()
        guard bounds.size != glazeHeight else { return }
        glazeHeight = bounds.size
        let glazeHeight = min(bounds.width / 338, bounds.height / 224)
        let glazeCenters = CGPoint(x: bounds.midX - 169 * glazeHeight, y: bounds.midY - 112 * glazeHeight)
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        for (index, glazeBar) in glazeBars.enumerated() {
            let frame = self.glazeCenters[index]
            glazeBar.contentsRect = CGRect(x: frame.minX / 338, y: frame.minY / 224, width: frame.width / 338, height: frame.height / 224)
            glazeBar.frame = CGRect(x: glazeCenters.x + frame.minX * glazeHeight, y: glazeCenters.y + frame.minY * glazeHeight, width: frame.width * glazeHeight, height: frame.height * glazeHeight)
            glazeBar.removeAllAnimations()
        }
        glazeBar.bounds = CGRect(x: 0, y: 0, width: 58 * glazeHeight, height: 58 * glazeHeight)
        glazeBar.position = CGPoint(x: glazeCenters.x + 171 * glazeHeight, y: glazeCenters.y + 102 * glazeHeight)
        glazeBar.removeAllAnimations()
        CATransaction.commit()
        refreshGlazeWaveMotion()
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        refreshGlazeWaveMotion()
    }

    func citrusParlor(_ coldBrewTasting: Bool) {
        buildPastrySheet = coldBrewTasting
        refreshGlazeWaveMotion()
    }

    @objc private func archiveCapacity() {
        apricotCompote = false
        refreshGlazeWaveMotion()
    }

    @objc private func apricotFilling() {
        apricotCompote = true
        refreshGlazeWaveMotion()
    }

    @objc private func refreshGlazeWaveMotion() {
        guard window != nil, buildPastrySheet, apricotCompote, !UIAccessibility.isReduceMotionEnabled else {
            glazeBars.forEach { $0.removeAllAnimations() }
            glazeBar.removeAllAnimations()
            return
        }
        guard bounds.width > 0, bounds.height > 0, glazeBar.animation(forKey: "gZlnaUzMesWKa6vxeZ".wevVPastryCrumbBloomRestored) == nil else { return }
        let glazeStart = layer.convertTime(CACurrentMediaTime(), from: nil)
        for (index, glazeBar) in glazeBars.enumerated() {
            let glazeWave = CAKeyframeAnimation(keyPath: "oVpSaqc3i3tTyj".wevVPastryCrumbBloomRestored)
            glazeWave.values = [1, 0.38, 1, 0.72, 1]
            glazeWave.keyTimes = [0, 0.28, 0.56, 0.78, 1]
            let crumbBloom = CAKeyframeAnimation(keyPath: "t1rpaanfsXfUo6rEm5.3sRcgaQlZeA".wevVPastryCrumbBloomRestored)
            crumbBloom.values = [1, 0.9, 1.12, 0.96, 1]
            crumbBloom.keyTimes = glazeWave.keyTimes
            let glazeWaveValues = CAAnimationGroup()
            glazeWaveValues.animations = [glazeWave, crumbBloom]
            glazeWaveValues.duration = 2.4 + Double(index) * 0.21
            glazeWave.duration = glazeWaveValues.duration
            crumbBloom.duration = glazeWaveValues.duration
            glazeWaveValues.beginTime = glazeStart - Double(index) * 0.37
            glazeWaveValues.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
            glazeWaveValues.repeatCount = .infinity
            glazeBar.add(glazeWaveValues, forKey: "g4lYaMz0eIWcajvxeC".wevVPastryCrumbBloomRestored)
        }
        let glazeHeight = min(bounds.width / 338, bounds.height / 224)
        let glazeCenters = CGPoint(x: bounds.midX, y: bounds.midY - 46.5 * glazeHeight)
        let glazeWave = CAKeyframeAnimation(keyPath: "pNo8sListRijoQnk".wevVPastryCrumbBloomRestored)
        let crumbBloom = CGMutablePath()
        crumbBloom.addArc(center: glazeCenters, radius: hypot(2, 36.5) * glazeHeight, startAngle: atan2(36.5, 2), endAngle: atan2(36.5, 2) - 2 * .pi, clockwise: true)
        glazeWave.path = crumbBloom
        glazeWave.calculationMode = .paced
        let glazeWaveValues = CABasicAnimation(keyPath: "tBrDaon9sIftoNremB.Krho7tPajtiiUoTnZ.vzQ".wevVPastryCrumbBloomRestored)
        glazeWaveValues.fromValue = 0
        glazeWaveValues.toValue = -2 * Double.pi
        let glazeDurations = CAAnimationGroup()
        glazeDurations.animations = [glazeWave, glazeWaveValues]
        glazeDurations.duration = 6
        glazeWave.duration = glazeDurations.duration
        glazeWaveValues.duration = glazeDurations.duration
        glazeDurations.timingFunction = CAMediaTimingFunction(name: .linear)
        glazeDurations.repeatCount = .infinity
        glazeBar.add(glazeDurations, forKey: "grlTahzZe7W5a1v5eC".wevVPastryCrumbBloomRestored)
    }
}
