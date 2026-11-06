import UIKit

final class buildTastingQuestBand: UICollectionViewCell {
    override init(frame: CGRect) {
        super.init(frame: frame)
        let chooseDonutAvatar = UIImageView(image: UIImage(named: "b6uvi0lfd9TeazsttpisnlgXQPuIe1sttdBUaknMdw".wevVPastryCrumbBloomRestored))
        chooseDonutAvatar.translatesAutoresizingMaskIntoConstraints = false
        chooseDonutAvatar.contentMode = .scaleAspectFit
        chooseDonutAvatar.isUserInteractionEnabled = false
        chooseDonutAvatar.accessibilityElementsHidden = true
        contentView.addSubview(chooseDonutAvatar)
        NSLayoutConstraint.activate([
            chooseDonutAvatar.topAnchor.constraint(equalTo: contentView.topAnchor),
            chooseDonutAvatar.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            chooseDonutAvatar.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            chooseDonutAvatar.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
        isAccessibilityElement = true
        accessibilityTraits = .button
        accessibilityLabel = "TPozpy eu9py bcSobi3nJsx".wevVPastryCrumbBloomRestored
    }

    required init?(coder: NSCoder) { nil }
}
