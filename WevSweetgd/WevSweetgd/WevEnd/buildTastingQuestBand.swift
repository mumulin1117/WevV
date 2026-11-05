import UIKit

final class buildTastingQuestBand: UICollectionViewCell {
    override init(frame: CGRect) {
        super.init(frame: frame)
        let cover = UIImageView(image: UIImage(named: "b6uvi0lfd9TeazsttpisnlgXQPuIe1sttdBUaknMdw".wevVPastryCrumbBloomRestored))
        cover.translatesAutoresizingMaskIntoConstraints = false
        cover.contentMode = .scaleAspectFit
        cover.isUserInteractionEnabled = false
        cover.accessibilityElementsHidden = true
        contentView.addSubview(cover)
        NSLayoutConstraint.activate([
            cover.topAnchor.constraint(equalTo: contentView.topAnchor),
            cover.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cover.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cover.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
        isAccessibilityElement = true
        accessibilityTraits = .button
        accessibilityLabel = "TPozpy eu9py bcSobi3nJsx".wevVPastryCrumbBloomRestored
    }

    required init?(coder: NSCoder) { nil }
}
