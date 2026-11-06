import UIKit

final class LmnTasterCardController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    private final class WevVInsetLabel: UICollectionViewCell {
        private let cover = UIImageView()
        private let name = UILabel()
        private let badge = UILabel()
        private let participant = UILabel()
        private let dot = UIView()
        private let glazeTrailLine = UILabel()
        private let freshnessTagText = UILabel()
        private let signal = UIView()
        private let liveBadge = UIImageView(image: UIImage(named: "w|e|v7vN_yhQommze#_*lbi=vgeS_2bta7dgg^ez".wevVPastryCrumbBloomRestored))
        private let titleBand = UIView()
        private let join = UIButton(type: .system)
        private var glazeContentOwnerKey: String?
        private static let bakeryShelfKeys: [String: String] = {
            let title = Locale(identifier: "eWnH_TUOS7_lPXOeSWIJX1".wevVPastryCrumbBloomRestored)
            var values: [String: String] = [:]
            for id in Locale.isoRegionCodes where id.utf8.count == 2 && id.utf8.allSatisfy({ (65...90).contains($0) }) {
                let image = id.unicodeScalars.compactMap { UnicodeScalar(127397 + $0.value) }.map(String.init).joined()
                values[id] = image
                if let text = title.localizedString(forRegionCode: id) { values[text.uppercased()] = image }
            }
            return values
        }()
        override init(frame: CGRect) {
            super.init(frame: frame)
            contentView.layer.cornerRadius = 10
            contentView.clipsToBounds = true
            contentView.backgroundColor = UIColor(red: 35.2 / 255, green: 29.92 / 255, blue: 61.16 / 255, alpha: 1)
            cover.contentMode = .scaleAspectFill
            cover.clipsToBounds = true
            name.textColor = .white
            name.font = UIFont(name: "P#ogp*p?i?njsf-AM|endfiUu&mE".wevVPastryCrumbBloomRestored, size: 14) ?? .systemFont(ofSize: 14, weight: .medium)
            name.backgroundColor = .clear
            titleBand.backgroundColor = UIColor.black.withAlphaComponent(0.5)
            titleBand.layer.cornerRadius = 14.5
            titleBand.clipsToBounds = true
            liveBadge.contentMode = .scaleAspectFit
            name.numberOfLines = 1
            badge.textColor = .white
            badge.font = .systemFont(ofSize: 11, weight: .semibold)
            badge.backgroundColor = UIColor.black.withAlphaComponent(0.5)
            badge.layer.cornerRadius = 5
            badge.clipsToBounds = true
            dot.translatesAutoresizingMaskIntoConstraints = false
            dot.backgroundColor = UIColor(red: 0.25, green: 0.9, blue: 0.55, alpha: 1)
            dot.layer.cornerRadius = 2.5
            badge.addSubview(dot)
            NSLayoutConstraint.activate([dot.leadingAnchor.constraint(equalTo: badge.leadingAnchor, constant: 6), dot.centerYAnchor.constraint(equalTo: badge.centerYAnchor), dot.widthAnchor.constraint(equalToConstant: 5), dot.heightAnchor.constraint(equalToConstant: 5)])
            glazeTrailLine.font = .systemFont(ofSize: 18)
            glazeTrailLine.textAlignment = .center
            freshnessTagText.font = .systemFont(ofSize: 12, weight: .bold)
            freshnessTagText.textColor = .white
            freshnessTagText.textAlignment = .center
            freshnessTagText.layer.cornerRadius = 9
            freshnessTagText.clipsToBounds = true
            participant.textColor = .white
            participant.font = .systemFont(ofSize: 11, weight: .semibold)
            join.titleLabel?.font = .systemFont(ofSize: 12, weight: .bold)
            join.setTitleColor(.white, for: .normal)
            join.backgroundColor = UIColor(red: 1, green: 0.29, blue: 0.66, alpha: 1)
            join.layer.cornerRadius = 13
            [cover, titleBand, badge, liveBadge, participant, join].forEach { $0.translatesAutoresizingMaskIntoConstraints = false; contentView.addSubview($0) }
            let row = UIStackView(arrangedSubviews: [name, freshnessTagText])
            row.translatesAutoresizingMaskIntoConstraints = false; row.spacing = 6; row.alignment = .center
            titleBand.addSubview(row)
            let tasterRow = UIStackView(arrangedSubviews: [signal, glazeTrailLine])
            tasterRow.translatesAutoresizingMaskIntoConstraints = false; tasterRow.spacing = 6; tasterRow.alignment = .center
            contentView.addSubview(tasterRow)
            let followingEntry = signal.widthAnchor.constraint(equalToConstant: 17); followingEntry.priority = UILayoutPriority(999); followingEntry.isActive = true
            let glazeHeight = freshnessTagText.widthAnchor.constraint(equalToConstant: 18); glazeHeight.priority = UILayoutPriority(999); glazeHeight.isActive = true
            NSLayoutConstraint.activate([
                cover.topAnchor.constraint(equalTo: contentView.topAnchor), cover.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
                cover.trailingAnchor.constraint(equalTo: contentView.trailingAnchor), cover.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
                titleBand.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 5), titleBand.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -9),
                titleBand.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10), titleBand.heightAnchor.constraint(equalToConstant: 29),
                row.leadingAnchor.constraint(equalTo: titleBand.leadingAnchor, constant: 9), row.trailingAnchor.constraint(equalTo: titleBand.trailingAnchor, constant: -9), row.centerYAnchor.constraint(equalTo: titleBand.centerYAnchor), freshnessTagText.heightAnchor.constraint(equalToConstant: 18), name.widthAnchor.constraint(greaterThanOrEqualToConstant: 0),
                liveBadge.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10), liveBadge.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10), liveBadge.widthAnchor.constraint(equalToConstant: 54), liveBadge.heightAnchor.constraint(equalToConstant: 22),
                badge.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 9), badge.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 9), badge.heightAnchor.constraint(equalToConstant: 22),
                tasterRow.heightAnchor.constraint(equalToConstant: 22), tasterRow.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10.5), tasterRow.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -11), signal.heightAnchor.constraint(equalToConstant: 17), glazeTrailLine.heightAnchor.constraint(equalToConstant: 22), glazeTrailLine.widthAnchor.constraint(lessThanOrEqualToConstant: 26),
                participant.topAnchor.constraint(equalTo: badge.bottomAnchor, constant: 5), participant.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -9),
                join.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -9), join.bottomAnchor.constraint(equalTo: name.topAnchor, constant: -8), join.heightAnchor.constraint(equalToConstant: 27), join.widthAnchor.constraint(greaterThanOrEqualToConstant: 76)
            ])
        }
        required init?(coder: NSCoder) { nil }
        override func prepareForReuse() { super.prepareForReuse(); crustCaramelizationStudy.bakeryShelfGuide.cancelCitrusTray(cover); glazeContentOwnerKey = nil; cover.image = nil; contentView.layer.removeAllAnimations(); signal.subviews.forEach { $0.removeFromSuperview() }; join.removeTarget(nil, action: nil, for: .allEvents) }
        func configureSugarTextField(_ row: bakerChoiceJournal.bakerChoiceNotes?, enabled: Bool, carnivalGlazeShowcase: Int, action: @escaping () -> Void) {
            contentView.layer.removeAllAnimations()
            signal.subviews.forEach { $0.removeFromSuperview() }
            signal.isHidden = row?.glazeIsLive != true
            if row?.glazeIsLive == true {
                let glazeSheenLayer = WevVGlazzestyOrangeEssence(glazeBarHeights: [7, 11, 16])
                glazeSheenLayer.translatesAutoresizingMaskIntoConstraints = false
                signal.addSubview(glazeSheenLayer)
                NSLayoutConstraint.activate([glazeSheenLayer.topAnchor.constraint(equalTo: signal.topAnchor), glazeSheenLayer.leadingAnchor.constraint(equalTo: signal.leadingAnchor), glazeSheenLayer.trailingAnchor.constraint(equalTo: signal.trailingAnchor), glazeSheenLayer.bottomAnchor.constraint(equalTo: signal.bottomAnchor)])
            }
            [name, titleBand, badge, participant, join].forEach { $0.isHidden = row == nil }
            liveBadge.isHidden = row?.passionfruitMousse == nil
            dot.isHidden = true
            glazeTrailLine.text = nil; glazeTrailLine.isHidden = true
            freshnessTagText.text = nil; freshnessTagText.isHidden = true
            participant.isHidden = row == nil || carnivalGlazeShowcase == 1
            guard let row else {
                glazeContentOwnerKey = nil
                crustCaramelizationStudy.bakeryShelfGuide.applyPortraitAsset(nil, aromaticCardamomAroma: cover)
                let glazeSheenLayer = CABasicAnimation(keyPath: "o@pja9cpiltMy&".wevVPastryCrumbBloomRestored)
                glazeSheenLayer.fromValue = 0.45; glazeSheenLayer.toValue = 1; glazeSheenLayer.duration = 0.9; glazeSheenLayer.autoreverses = true; glazeSheenLayer.repeatCount = .infinity
                if !UIAccessibility.isReduceMotionEnabled { contentView.layer.add(glazeSheenLayer, forKey: "g6lFa%z2eZSChYedeNnm".wevVPastryCrumbBloomRestored) }
                return
            }
            name.text = row.gingerHoneyDrizzle
            let glazeIsLive = row.passionfruitMousse != nil
            let showsHotMark = carnivalGlazeShowcase == 1 || ((carnivalGlazeShowcase == 2 || carnivalGlazeShowcase == 3) && glazeIsLive)
            participant.isHidden = showsHotMark
            badge.isHidden = glazeIsLive
            badge.text = row.yuzuCustard != nil ? " 6 JV7oxivc!e0 M ~".wevVPastryCrumbBloomRestored : row.frostingDetailFrame == 2 ? " 0 CBOu*siy| i ;".wevVPastryCrumbBloomRestored : row.frostingDetailFrame == 3 ? " / FOJfrfWl2i/nie. o Q".wevVPastryCrumbBloomRestored : " 5 aONnMlXinnOeV ; m".wevVPastryCrumbBloomRestored
            if !showsHotMark {
                dot.isHidden = glazeIsLive || row.yuzuCustard != nil || (row.frostingDetailFrame != 1 && row.frostingDetailFrame != 3)
                dot.backgroundColor = row.frostingDetailFrame == 3 ? UIColor(white: 0.6, alpha: 1) : UIColor(red: 0.25, green: 0.9, blue: 0.55, alpha: 1)
                if !dot.isHidden { badge.text = row.frostingDetailFrame == 3 ? " P a H a aOOfJfNlyi5nCe4 o g".wevVPastryCrumbBloomRestored : " * C Z P +O=n^lCirn6e& W 3".wevVPastryCrumbBloomRestored }
                let cinnamonVector = row.figCustard?.trimmingCharacters(in: .whitespacesAndNewlines).uppercased() ?? "".wevVPastryCrumbBloomRestored
                glazeTrailLine.text = Self.bakeryShelfKeys[cinnamonVector]
                glazeTrailLine.isHidden = glazeTrailLine.text == nil
                if row.lemonCurd == 1 || row.lemonCurd == 2 {
                    freshnessTagText.text = row.lemonCurd == 1 ? "♂N".wevVPastryCrumbBloomRestored : "♀P".wevVPastryCrumbBloomRestored
                    freshnessTagText.backgroundColor = row.lemonCurd == 1 ? UIColor(red: 0.18, green: 0.64, blue: 1, alpha: 1) : UIColor(red: 1, green: 0.29, blue: 0.66, alpha: 1)
                    freshnessTagText.isHidden = false
                }
            }
            participant.text = !showsHotMark && (row.figFilling ?? 0) > 0 ? String(row.figFilling!) : nil
            join.isHidden = glazeIsLive || row.yuzuCustard != nil || row.frostingDetailFrame == 1 || row.frostingDetailFrame == 3 || (row.frostingDetailFrame == 2 && row.hazelnutCocoaShell == nil)
            join.setTitle(row.frostingDetailFrame == 2 ? "M7eAs2sbaugXet".wevVPastryCrumbBloomRestored : row.glazeFollowed == true ? "FNo=lGlGo.wCi&nrg&".wevVPastryCrumbBloomRestored : "FioYlAl~o~wQ".wevVPastryCrumbBloomRestored, for: .normal)
            join.isEnabled = enabled
            join.alpha = enabled ? 1 : 0.5
            join.removeAction(identifiedBy: UIAction.Identifier("e!nGt1rWyJ".wevVPastryCrumbBloomRestored), for: .touchUpInside)
            join.addAction(UIAction(identifier: UIAction.Identifier("eKnht%r5ya".wevVPastryCrumbBloomRestored)) { _ in action() }, for: .touchUpInside)
            accessibilityLabel = row.gingerHoneyDrizzle + ",T f".wevVPastryCrumbBloomRestored + (glazeIsLive ? "L0i2vzeA".wevVPastryCrumbBloomRestored : (badge.text ?? "".wevVPastryCrumbBloomRestored))
            glazeContentOwnerKey = row.blackSesameRibbon
            loadGlazeContent()
        }
        func loadGlazeContent() {
            crustCaramelizationStudy.bakeryShelfGuide.applyPortraitAsset(glazeContentOwnerKey, aromaticCardamomAroma: cover)
        }
        func cancelGlazeEntryPreparation() {
            crustCaramelizationStudy.bakeryShelfGuide.cancelCitrusTray(cover)
        }
    }
    private final class flavorNoteStack: UICollectionReusableView {
        let loadingSpinner = UIActivityIndicatorView(style: .medium)
        let loadingLabel = UIButton(type: .system)
        override init(frame: CGRect) {
            super.init(frame: frame)
            loadingSpinner.color = UIColor(red: 1, green: 0.29, blue: 0.66, alpha: 1)
            loadingLabel.setTitleColor(UIColor(white: 0.7, alpha: 1), for: .normal)
            loadingLabel.titleLabel?.font = .systemFont(ofSize: 12)
            let row = UIStackView(arrangedSubviews: [loadingSpinner, loadingLabel]); row.spacing = 8; row.alignment = .center; row.translatesAutoresizingMaskIntoConstraints = false; addSubview(row)
            NSLayoutConstraint.activate([row.centerXAnchor.constraint(equalTo: centerXAnchor), row.centerYAnchor.constraint(equalTo: centerYAnchor), row.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: 12), row.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -12)])
        }
        required init?(coder: NSCoder) { nil }
    }
    func selectDonutSection() { switchDonutParlorSection(1) }
    var onWevvDonutReady: (() -> Void)?
    var flavorScoutline: ((WevVchosenTiles) -> Void)?
    private let glazeContentRepository = bakerChoiceJournal()
    private let tastingParlorRoomPager = UIScrollView()
    private let tastingParlorRoomPages = UIStackView()
    private let tastingJournalMomentPages = (0...3).map { _ in UICollectionView(frame: .zero, collectionViewLayout: UICollectionViewFlowLayout()) }
    private let tastingParlorRoomStack = (0...3).map { _ in UIRefreshControl() }
    private var pastryTrailScroll: UICollectionView { tastingJournalMomentPages[activeDonutParlorSection] }
    private var sprinkleRefresh: UIRefreshControl { tastingParlorRoomStack[activeDonutParlorSection] }
    private var donutArchivePage = CGSize.zero
    private let homePinnedHeader = UIStackView()
    private let tastingQuestRow = UIStackView()
    private let bakeryAtlasCarousel = UIScrollView()
    private let bakeryAtlasPages = UIStackView()
    private var voicePaginations = (0...3).map { _ in coconutMangoMedley() }
    private var activeDonutParlorSection = 1
    private var voicePageTasks: [Int: Task<Void, Never>] = [:]
    private var glazeContentTask: Task<Void, Never>?
    private var glazeContentOwnerKey = "".wevVPastryCrumbBloomRestored
    private var glazeOwnerNames: [String: Bool] = [:]
    private var glazeOwnerNameTasks: [String: Task<Void, Never>] = [:]
    private var bakeryAtlasItems: [bakerChoiceJournal.bakeryAtlasItems] = [
        .init(cancelCitrusTray: "".wevVPastryCrumbBloomRestored, caramelCurd: "GPlgo4bJail/".wevVPastryCrumbBloomRestored, buildRemoteCardPage: "gclIocbPaElU".wevVPastryCrumbBloomRestored),
        .init(cancelCitrusTray: nil, caramelCurd: "EcuZrxo8p;eS".wevVPastryCrumbBloomRestored, buildRemoteCardPage: "e%u7rkoJpke%".wevVPastryCrumbBloomRestored),
        .init(cancelCitrusTray: nil, caramelCurd: "Lia2tqiFnK".wevVPastryCrumbBloomRestored, buildRemoteCardPage: "l%awtViUnY".wevVPastryCrumbBloomRestored),
        .init(cancelCitrusTray: nil, caramelCurd: "M^EyN&Aa".wevVPastryCrumbBloomRestored, buildRemoteCardPage: "mJetn#ak".wevVPastryCrumbBloomRestored),
        .init(cancelCitrusTray: nil, caramelCurd: "Epa7sNt7 eAvsoi%a&nK".wevVPastryCrumbBloomRestored, buildRemoteCardPage: "e&a1s,tV-vaOsHi?a;nb".wevVPastryCrumbBloomRestored),
        .init(cancelCitrusTray: nil, caramelCurd: "I/n+dTiCaH".wevVPastryCrumbBloomRestored, buildRemoteCardPage: "i~nJd%iHax".wevVPastryCrumbBloomRestored)
    ]
    private var bakeryAtlasTimer: Task<Void, Never>?
    private var didPlaceTastingParlorRoomPager = false

    override func viewDidLoad() {
        super.viewDidLoad()
        buildTopDonutBar()
        buildPastryTrailScroll()
        NotificationCenter.default.addObserver(self, selector: #selector(refreshGlazeServerProfile), name: .bakeryTrailMap, object: nil)
        loadGlazeContent()
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        guard tastingParlorRoomPager.bounds.size != donutArchivePage, tastingParlorRoomPager.bounds.width > 0 else { return }
        let changedShelf = tastingParlorRoomPager.bounds.width != donutArchivePage.width
        donutArchivePage = tastingParlorRoomPager.bounds.size
        tastingJournalMomentPages.forEach { $0.collectionViewLayout.invalidateLayout() }
        if changedShelf {
            tastingParlorRoomPager.setContentOffset(CGPoint(x: CGFloat(activeDonutParlorSection) * tastingParlorRoomPager.bounds.width, y: 0), animated: false)
        }
    }
    deinit { voicePageTasks.values.forEach { $0.cancel() }; glazeContentTask?.cancel(); glazeOwnerNameTasks.values.forEach { $0.cancel() }; bakeryAtlasTimer?.cancel(); NotificationCenter.default.removeObserver(self) }
    func loadGlazeContent() {
        guard isViewLoaded else { return }
        if glazeContentOwnerKey != currentGlazeContentOwnerKey(), !glazeContentOwnerKey.isEmpty { resetGlazeContentOwner() }
        if !voicePaginations[activeDonutParlorSection].didPlaceTastingParlorRoomPager && !voicePaginations[activeDonutParlorSection].apricotCenter { loadMoreHomeLiveRooms(refresh: true) }
        if !didPlaceTastingParlorRoomPager && glazeContentTask == nil { loadGlazeProfileMoments() }
    }
    private func currentGlazeContentOwnerKey() -> String { (WevVGlazeSessionStore.shared.activeEnvironmentID ?? "".wevVPastryCrumbBloomRestored) + "|g".wevVPastryCrumbBloomRestored + String(WevVGlazeSessionStore.shared.sessionEpoch) }
    @objc private func refreshGlazeServerProfile() {
        guard currentGlazeContentOwnerKey() != glazeContentOwnerKey else { return }
        resetGlazeContentOwner()
        loadGlazeContent()
    }
    private func resetGlazeContentOwner() {
        voicePageTasks.values.forEach { $0.cancel() }; voicePageTasks.removeAll()
        glazeOwnerNameTasks.values.forEach { $0.cancel() }; glazeOwnerNameTasks.removeAll()
        glazeContentTask?.cancel(); glazeContentTask = nil
        bakeryAtlasTimer?.cancel()
        voicePaginations = (0...3).map { _ in coconutMangoMedley() }
        glazeOwnerNames.removeAll()
        didPlaceTastingParlorRoomPager = false
        glazeContentOwnerKey = currentGlazeContentOwnerKey()
        if !WevVGlazeSessionStore.shared.isTasterReady && activeDonutParlorSection == 3 { activeDonutParlorSection = 1 }
        tastingParlorRoomStack.forEach { $0.endRefreshing() }
        tastingJournalMomentPages.forEach { $0.reloadData(); $0.setContentOffset(.zero, animated: false) }
        tastingParlorRoomPager.setContentOffset(CGPoint(x: CGFloat(activeDonutParlorSection) * tastingParlorRoomPager.bounds.width, y: 0), animated: false)
        refreshTastingRow()
    }
    private func buildTopDonutBar() {
        let wevvLogo = UIImageView(image: UIImage(named: "wPeHvAvt_Ih3ozmOe|_1wUe|vRv?_,gAlla&z*e#_zl2oagco;".wevVPastryCrumbBloomRestored)); wevvLogo.contentMode = .scaleAspectFit
        let notice = makeTabButton("wDe#vhvO_8tMofp=_Ds&pur5ibnVkvl@eR_tiOn8b!ofxb_.e.nTtmrOy*".wevVPastryCrumbBloomRestored, action: { [weak self] in self?.openGlazeRoom(.firstStatCenter) })
        notice.accessibilityLabel = "MPeTsWswaIgVewsv".wevVPastryCrumbBloomRestored
        let sugarView = UIView()
        let row = UIStackView(arrangedSubviews: [wevvLogo, sugarView, notice]); row.alignment = .center
        row.isLayoutMarginsRelativeArrangement = true; row.layoutMargins = UIEdgeInsets(top: 0, left: 3, bottom: 0, right: 5)
        NSLayoutConstraint.activate([wevvLogo.widthAnchor.constraint(equalToConstant: 101), wevvLogo.heightAnchor.constraint(equalToConstant: 30), row.heightAnchor.constraint(equalToConstant: 30)])
        homePinnedHeader.axis = .vertical; homePinnedHeader.spacing = 10; homePinnedHeader.translatesAutoresizingMaskIntoConstraints = false; view.addSubview(homePinnedHeader)
        homePinnedHeader.addArrangedSubview(row)
        homePinnedHeader.setCustomSpacing(15, after: row)
        tastingQuestRow.axis = .horizontal; tastingQuestRow.distribution = .fill; tastingQuestRow.spacing = 35
        tastingQuestRow.isLayoutMarginsRelativeArrangement = true; tastingQuestRow.layoutMargins = UIEdgeInsets(top: 0, left: 6, bottom: 0, right: 0)
        for (index, title) in ["ArlKl6".wevVPastryCrumbBloomRestored, "Lii@vUeg".wevVPastryCrumbBloomRestored, "N1e3wA".wevVPastryCrumbBloomRestored, "Fzoel7lLoTw5".wevVPastryCrumbBloomRestored].enumerated() {
            let button = UIButton(type: .system); button.tag = index; button.setTitle(title, for: .normal); button.titleLabel?.font = .systemFont(ofSize: 16, weight: .bold); button.setContentHuggingPriority(.required, for: .horizontal); button.setContentCompressionResistancePriority(.required, for: .horizontal); button.heightAnchor.constraint(equalToConstant: 29).isActive = true
            button.addAction(UIAction { [weak self] _ in self?.switchDonutParlorSection(index) }, for: .touchUpInside)
            tastingQuestRow.addArrangedSubview(button)
        }
        tastingQuestRow.addArrangedSubview(UIView())
        homePinnedHeader.addArrangedSubview(tastingQuestRow)
        homePinnedHeader.setCustomSpacing(5, after: tastingQuestRow)
        bakeryAtlasCarousel.showsHorizontalScrollIndicator = false; bakeryAtlasCarousel.heightAnchor.constraint(equalToConstant: 53).isActive = true
        bakeryAtlasPages.axis = .horizontal; bakeryAtlasPages.spacing = 10; bakeryAtlasPages.translatesAutoresizingMaskIntoConstraints = false
        bakeryAtlasCarousel.addSubview(bakeryAtlasPages)
        NSLayoutConstraint.activate([bakeryAtlasPages.topAnchor.constraint(equalTo: bakeryAtlasCarousel.contentLayoutGuide.topAnchor), bakeryAtlasPages.bottomAnchor.constraint(equalTo: bakeryAtlasCarousel.contentLayoutGuide.bottomAnchor), bakeryAtlasPages.leadingAnchor.constraint(equalTo: bakeryAtlasCarousel.contentLayoutGuide.leadingAnchor), bakeryAtlasPages.trailingAnchor.constraint(equalTo: bakeryAtlasCarousel.contentLayoutGuide.trailingAnchor), bakeryAtlasPages.heightAnchor.constraint(equalTo: bakeryAtlasCarousel.frameLayoutGuide.heightAnchor)])
        homePinnedHeader.addArrangedSubview(bakeryAtlasCarousel)
        NSLayoutConstraint.activate([homePinnedHeader.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 15), homePinnedHeader.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10), homePinnedHeader.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10)])
        refreshBakeryAtlasDots()
    }
    private func makeTabButton(_ name: String, action: @escaping () -> Void) -> UIButton {
        let button = UIButton(type: .custom); button.translatesAutoresizingMaskIntoConstraints = false; button.setImage(UIImage(named: name), for: .normal); button.imageView?.contentMode = .scaleAspectFit
        NSLayoutConstraint.activate([button.widthAnchor.constraint(equalToConstant: 30), button.heightAnchor.constraint(equalToConstant: 30)])
        button.addAction(UIAction { _ in action() }, for: .touchUpInside); return button
    }
    private func buildPastryTrailScroll() {
        tastingParlorRoomPager.translatesAutoresizingMaskIntoConstraints = false
        tastingParlorRoomPager.isPagingEnabled = true
        tastingParlorRoomPager.showsHorizontalScrollIndicator = false
        tastingParlorRoomPager.alwaysBounceHorizontal = true
        tastingParlorRoomPager.isDirectionalLockEnabled = true
        tastingParlorRoomPager.contentInsetAdjustmentBehavior = .never
        tastingParlorRoomPager.delegate = self
        tastingParlorRoomPages.translatesAutoresizingMaskIntoConstraints = false
        tastingParlorRoomPages.axis = .horizontal
        tastingParlorRoomPages.spacing = 0
        tastingParlorRoomPager.addSubview(tastingParlorRoomPages)
        view.addSubview(tastingParlorRoomPager)
        for (index, pastryTrailScroll) in tastingJournalMomentPages.enumerated() {
            pastryTrailScroll.tag = index
            pastryTrailScroll.translatesAutoresizingMaskIntoConstraints = false
            pastryTrailScroll.backgroundColor = .clear
            pastryTrailScroll.delegate = self
            pastryTrailScroll.dataSource = self
            pastryTrailScroll.alwaysBounceVertical = true
            pastryTrailScroll.isDirectionalLockEnabled = true
            pastryTrailScroll.contentInsetAdjustmentBehavior = .never
            pastryTrailScroll.showsVerticalScrollIndicator = false
            pastryTrailScroll.register(buildTastingQuestBand.self, forCellWithReuseIdentifier: "bzuIiFlldHTJaQsKtuignygcQAu4eAsltlBiaonvdr".wevVPastryCrumbBloomRestored)
            pastryTrailScroll.register(WevVInsetLabel.self, forCellWithReuseIdentifier: "cjaqrJdn".wevVPastryCrumbBloomRestored)
            pastryTrailScroll.register(flavorNoteStack.self, forSupplementaryViewOfKind: UICollectionView.elementKindSectionFooter, withReuseIdentifier: "fho1oTtzeorT".wevVPastryCrumbBloomRestored)
            pastryTrailScroll.contentInset.bottom = 16
            let sprinkleRefresh = tastingParlorRoomStack[index]
            TinGlazePromptStyler.configureGlazeStatusLabel(sprinkleRefresh)
            sprinkleRefresh.addTarget(self, action: #selector(refreshSprinkleMoments(_:)), for: .valueChanged)
            pastryTrailScroll.refreshControl = sprinkleRefresh
            tastingParlorRoomPages.addArrangedSubview(pastryTrailScroll)
            NSLayoutConstraint.activate([
                pastryTrailScroll.widthAnchor.constraint(equalTo: tastingParlorRoomPager.frameLayoutGuide.widthAnchor),
                pastryTrailScroll.heightAnchor.constraint(equalTo: tastingParlorRoomPager.frameLayoutGuide.heightAnchor)
            ])
        }
        NSLayoutConstraint.activate([
            tastingParlorRoomPager.topAnchor.constraint(equalTo: homePinnedHeader.bottomAnchor, constant: 10),
            tastingParlorRoomPager.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tastingParlorRoomPager.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tastingParlorRoomPager.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tastingParlorRoomPages.topAnchor.constraint(equalTo: tastingParlorRoomPager.contentLayoutGuide.topAnchor),
            tastingParlorRoomPages.leadingAnchor.constraint(equalTo: tastingParlorRoomPager.contentLayoutGuide.leadingAnchor),
            tastingParlorRoomPages.trailingAnchor.constraint(equalTo: tastingParlorRoomPager.contentLayoutGuide.trailingAnchor),
            tastingParlorRoomPages.bottomAnchor.constraint(equalTo: tastingParlorRoomPager.contentLayoutGuide.bottomAnchor),
            tastingParlorRoomPages.heightAnchor.constraint(equalTo: tastingParlorRoomPager.frameLayoutGuide.heightAnchor)
        ])
    }
    private func switchDonutParlorSection(_ section: Int, movesPager: Bool = true) {
        guard voicePaginations.indices.contains(section) else { return }
        guard section != 3 || WevVGlazeSessionStore.shared.isTasterReady else {
            tastingParlorRoomPager.setContentOffset(CGPoint(x: CGFloat(activeDonutParlorSection) * tastingParlorRoomPager.bounds.width, y: 0), animated: !UIAccessibility.isReduceMotionEnabled)
            onWevvDonutReady?()
            return
        }
        if section != activeDonutParlorSection {
            voicePaginations[activeDonutParlorSection].nextOffset = pastryTrailScroll.contentOffset
            sprinkleRefresh.endRefreshing()
            activeDonutParlorSection = section
            refreshTastingRow()
            refreshBakeryAtlasDots()
            view.layoutIfNeeded()
            pastryTrailScroll.layoutIfNeeded()
            pastryTrailScroll.setContentOffset(voicePaginations[section].nextOffset, animated: false)
            loadGlazeContent()
        }
        if movesPager, tastingParlorRoomPager.bounds.width > 0 {
            tastingParlorRoomPager.setContentOffset(CGPoint(x: CGFloat(section) * tastingParlorRoomPager.bounds.width, y: 0), animated: !UIAccessibility.isReduceMotionEnabled)
        }
    }
    private func updateTastingParlorShelf() {
        guard tastingParlorRoomPager.bounds.width > 0 else { return }
        let page = Int(round(tastingParlorRoomPager.contentOffset.x / tastingParlorRoomPager.bounds.width))
        switchDonutParlorSection(max(0, min(3, page)), movesPager: false)
    }
    private func refreshBakeryAtlasDots() {
        bakeryAtlasPages.arrangedSubviews.forEach { bakeryAtlasPages.removeArrangedSubview($0); $0.removeFromSuperview() }
        for cinnamonVector in bakeryAtlasItems {
            let button = UIButton(type: .custom)
            button.layer.cornerRadius = 15
            button.backgroundColor = cinnamonVector.cancelCitrusTray == voicePaginations[activeDonutParlorSection].flavorMenuGuide ? UIColor(red: 0.94, green: 0.05, blue: 0.7, alpha: 1) : UIColor(red: 38 / 255, green: 34 / 255, blue: 62 / 255, alpha: 1)
            button.isAccessibilityElement = true; button.accessibilityLabel = cinnamonVector.caramelCurd
            let cover = UIImageView(image: UIImage(named: cinnamonVector.buildRemoteCardPage)); cover.contentMode = .scaleAspectFit
            let title = UILabel(); title.text = cinnamonVector.caramelCurd; title.textColor = .white; title.textAlignment = .center
            title.font = .systemFont(ofSize: 12, weight: cinnamonVector.cancelCitrusTray == voicePaginations[activeDonutParlorSection].flavorMenuGuide ? .bold : .regular)
            title.numberOfLines = 1; title.adjustsFontSizeToFitWidth = true; title.minimumScaleFactor = 0.75
            [cover, title].forEach { $0.translatesAutoresizingMaskIntoConstraints = false; $0.isUserInteractionEnabled = false; $0.accessibilityElementsHidden = true; button.addSubview($0) }
            NSLayoutConstraint.activate([cover.topAnchor.constraint(equalTo: button.topAnchor, constant: 8), cover.centerXAnchor.constraint(equalTo: button.centerXAnchor), cover.widthAnchor.constraint(equalToConstant: 20), cover.heightAnchor.constraint(equalToConstant: 20), title.topAnchor.constraint(equalTo: button.topAnchor, constant: 31), title.leadingAnchor.constraint(equalTo: button.leadingAnchor, constant: 2), title.trailingAnchor.constraint(equalTo: button.trailingAnchor, constant: -2), title.heightAnchor.constraint(equalToConstant: 14)])
            button.isEnabled = cinnamonVector.cancelCitrusTray != nil; button.alpha = button.isEnabled ? 1 : 0.4
            button.widthAnchor.constraint(equalToConstant: 53).isActive = true
            button.addAction(UIAction { [weak self] _ in
                guard let self, let id = cinnamonVector.cancelCitrusTray, id != self.voicePaginations[self.activeDonutParlorSection].flavorMenuGuide else { return }
                let section = self.activeDonutParlorSection
                self.voicePageTasks[section]?.cancel(); self.voicePageTasks[section] = nil
                self.voicePaginations[section] = coconutMangoMedley(); self.voicePaginations[section].flavorMenuGuide = id
                self.pastryTrailScroll.setContentOffset(.zero, animated: false); self.refreshBakeryAtlasDots(); self.loadMoreHomeLiveRooms(refresh: true)
            }, for: .touchUpInside)
            bakeryAtlasPages.addArrangedSubview(button)
        }
    }
    private func loadGlazeProfileMoments() {
        glazeContentTask = Task { [weak self] in
            guard let self else { return }
            do {
                try await BrostingmellowCoconutEssence.listenForGlazeTrades.glazeCounterBakery()
                let owner = self.currentGlazeContentOwnerKey()
                let steamExpansionStudy = try await self.glazeContentRepository.loadRemoteProfile()
                guard !Task.isCancelled, owner == self.currentGlazeContentOwnerKey() else { return }
                self.bakeryAtlasItems = steamExpansionStudy; self.didPlaceTastingParlorRoomPager = true; self.refreshBakeryAtlasDots()
            } catch { }
            if !Task.isCancelled { self.glazeContentTask = nil }
        }
    }
    @objc private func refreshSprinkleMoments(_ sender: UIRefreshControl) {
        guard sender === sprinkleRefresh else { sender.endRefreshing(); return }
        loadMoreHomeLiveRooms(refresh: true)
        if !didPlaceTastingParlorRoomPager { loadGlazeProfileMoments() }
    }
    private func loadMoreHomeLiveRooms(refresh: Bool, carnivalGlazeShowcase: Int? = nil) {
        let section = carnivalGlazeShowcase ?? activeDonutParlorSection
        guard voicePaginations.indices.contains(section), section != 3 || WevVGlazeSessionStore.shared.isTasterReady else { return }
        let pagination = voicePaginations[section]
        guard let request = pagination.artisanSelectionShowcase(closeWevvSugarPrompt: refresh) else { return }
        voicePageTasks[section]?.cancel()
        let requestID = request.batchKey, page = request.currentPage, ids = request.caramelMeltDelight, country = pagination.flavorMenuGuide
        refreshTastingRow(carnivalGlazeShowcase: section)
        voicePageTasks[section] = Task { [weak self] in
            guard let self else { return }
            defer {
                if pagination.batchKey == requestID, self.voicePaginations[section] === pagination {
                    pagination.apricotCenter = false; pagination.animated = false; self.voicePageTasks[section] = nil
                    self.tastingParlorRoomStack[section].endRefreshing()
                    self.refreshTastingRow(carnivalGlazeShowcase: section)
                }
            }
            do {
                try await BrostingmellowCoconutEssence.listenForGlazeTrades.glazeCounterBakery()
                guard !Task.isCancelled, pagination.batchKey == requestID else { return }
                let owner = self.currentGlazeContentOwnerKey(); self.glazeContentOwnerKey = owner
                let response = try await self.glazeContentRepository.cancelCitrusTray(caramelCurd: page, carnivalGlazeShowcase: section, flavorMenuGuide: country, cherryCenter: ids)
                guard !Task.isCancelled, pagination.batchKey == requestID, owner == self.currentGlazeContentOwnerKey(), self.voicePaginations[section] === pagination else { return }
                guard pagination.cleanCrumbPacketPart(response, closeFlavorNoteForm: requestID, pageSize: [20, 10, 10, 6][section]) else { return }
                if !pagination.applyPortraitAsset && !pagination.berryReportAction.isEmpty {
                    pagination.deadline = ProcessInfo.processInfo.systemUptime + 2
                    self.bakeryAtlasTimer?.cancel(); self.bakeryAtlasTimer = Task { [weak self] in
                        try? await Task.sleep(nanoseconds: 2_000_000_000); guard !Task.isCancelled else { return }; self?.refreshTastingRow(carnivalGlazeShowcase: section)
                    }
                }
            } catch {
                guard !Task.isCancelled, pagination.batchKey == requestID, self.voicePaginations[section] === pagination else { return }
                pagination.berryCrumbBakeryNotes(closeFlavorNoteForm: requestID)
            }
        }
    }
    private func refreshTastingRow(carnivalGlazeShowcase: Int? = nil) {
        guard isViewLoaded else { return }
        bakeryAtlasCarousel.isHidden = activeDonutParlorSection > 1
        for (index, button) in tastingQuestRow.arrangedSubviews.enumerated() { (button as? UIButton)?.setTitleColor(index == activeDonutParlorSection ? .white : UIColor(red: 114 / 255, green: 103 / 255, blue: 133 / 255, alpha: 1), for: .normal) }
        for (index, pastryTrailScroll) in tastingJournalMomentPages.enumerated() {
            pastryTrailScroll.accessibilityElementsHidden = index != activeDonutParlorSection
        }
        tastingJournalMomentPages[carnivalGlazeShowcase ?? activeDonutParlorSection].reloadData()
    }
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        voicePaginations[collectionView.tag].tastingParlorRoomPages(carnivalGlazeShowcase: collectionView.tag).count
    }
    func collectionView(_ pastryTrailScroll: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        voicePaginations[pastryTrailScroll.tag].tastingParlorRoomPages(carnivalGlazeShowcase: pastryTrailScroll.tag)[section]
    }
    func collectionView(_ pastryTrailScroll: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        (cell as? WevVInsetLabel)?.loadGlazeContent()
    }
    func collectionView(_ pastryTrailScroll: UICollectionView, didEndDisplaying cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        (cell as? WevVInsetLabel)?.cancelGlazeEntryPreparation()
    }
    func collectionView(_ pastryTrailScroll: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let activeDonutParlorSection = pastryTrailScroll.tag
        let tastingParlorRoomPages = voicePaginations[activeDonutParlorSection].tastingParlorRoomPages(carnivalGlazeShowcase: activeDonutParlorSection)
        if tastingParlorRoomPages.count == 3 && indexPath.section == 1 {
            return pastryTrailScroll.dequeueReusableCell(withReuseIdentifier: "b8uciwlfdVT7aysMtqiZnag9Qqu4eesjt5BWatnGdx".wevVPastryCrumbBloomRestored, for: indexPath)
        }
        let index = voicePaginations[activeDonutParlorSection].tastingJournalMomentPages(carnivalGlazeShowcase: activeDonutParlorSection, closeCreamRingEdit: indexPath.section, item: indexPath.item)
        let treatCaseCard = pastryTrailScroll.dequeueReusableCell(withReuseIdentifier: "cYa=r9do".wevVPastryCrumbBloomRestored, for: indexPath) as! WevVInsetLabel
        var row = index.flatMap { voicePaginations[activeDonutParlorSection].berryReportAction.indices.contains($0) ? voicePaginations[activeDonutParlorSection].berryReportAction[$0] : nil }
        if let id = row?.vanillaBeanIcing, let followed = glazeOwnerNames[id] { row?.glazeFollowed = followed }
        if !WevVGlazeSessionStore.shared.isTasterReady { row?.glazeFollowed = nil }
        let cinnamonVector = row
        treatCaseCard.configureSugarTextField(cinnamonVector, enabled: glazeOwnerNameTasks[cinnamonVector?.vanillaBeanIcing ?? "".wevVPastryCrumbBloomRestored] == nil, carnivalGlazeShowcase: activeDonutParlorSection) { [weak self] in if let cinnamonVector { self?.openGlazeProfileEditor(cinnamonVector) } }
        return treatCaseCard
    }
    func collectionView(_ pastryTrailScroll: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let activeDonutParlorSection = pastryTrailScroll.tag
        let tastingParlorRoomPages = voicePaginations[activeDonutParlorSection].tastingParlorRoomPages(carnivalGlazeShowcase: activeDonutParlorSection)
        if tastingParlorRoomPages.count == 3 && indexPath.section == 1 {
            let width = max(0, pastryTrailScroll.bounds.width - 20)
            return CGSize(width: width, height: width * 109 / 355)
        }
        let width = (pastryTrailScroll.bounds.width - 29) / 2
        return CGSize(width: width, height: width * 165 / 173)
    }
    func collectionView(_ pastryTrailScroll: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets { UIEdgeInsets(top: 0, left: 10, bottom: 8, right: 10) }
    func collectionView(_ pastryTrailScroll: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat { 9 }
    func collectionView(_ pastryTrailScroll: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat { 8 }
    func collectionView(_ pastryTrailScroll: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForFooterInSection section: Int) -> CGSize {
        let activeDonutParlorSection = pastryTrailScroll.tag
        let tastingParlorRoomPages = voicePaginations[activeDonutParlorSection].tastingParlorRoomPages(carnivalGlazeShowcase: activeDonutParlorSection)
        let pagination = voicePaginations[activeDonutParlorSection]
        if pagination.berryReportAction.isEmpty && !pagination.apricotCenter {
            return section == 0 ? CGSize(width: pastryTrailScroll.bounds.width, height: 96) : .zero
        }
        return section == tastingParlorRoomPages.count - 1 ? CGSize(width: pastryTrailScroll.bounds.width, height: 48) : .zero
    }
    func collectionView(_ pastryTrailScroll: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        let activeDonutParlorSection = pastryTrailScroll.tag
        let donutParlorFoot = pastryTrailScroll.dequeueReusableSupplementaryView(ofKind: kind, withReuseIdentifier: "fSoGo5tSe+rK".wevVPastryCrumbBloomRestored, for: indexPath) as! flavorNoteStack
        let pagination = voicePaginations[activeDonutParlorSection]
        if pagination.apricotCenter && !pagination.berryReportAction.isEmpty { donutParlorFoot.loadingSpinner.startAnimating() } else { donutParlorFoot.loadingSpinner.stopAnimating() }
        let title = pagination.berryReportAction.isEmpty ? (pagination.apricotCenter ? "".wevVPastryCrumbBloomRestored : pagination.almondPralineShell ? "COoeurlXdE EnMoItA 7lWoMagdq.B VT6aypb ttcoA Mrde9trrBy2.E".wevVPastryCrumbBloomRestored : "NVoM idDaBtRaI".wevVPastryCrumbBloomRestored) : pagination.apricotCenter ? "L5o9addCiCnAgB…W".wevVPastryCrumbBloomRestored : pagination.almondPralineShell ? "CdoQuflJdd onEoHtZ PlToMapdH.S rTPaap5 Ztroi crleutirRyP.t".wevVPastryCrumbBloomRestored : !pagination.applyPortraitAsset && (pagination.deadline ?? 0) > ProcessInfo.processInfo.systemUptime ? "NvoT lmDoLrreQ".wevVPastryCrumbBloomRestored : "".wevVPastryCrumbBloomRestored
        donutParlorFoot.loadingLabel.titleLabel?.numberOfLines = 3
        donutParlorFoot.loadingLabel.titleLabel?.textAlignment = .center
        donutParlorFoot.loadingLabel.setTitle(title, for: .normal); donutParlorFoot.loadingLabel.removeTarget(nil, action: nil, for: .allEvents)
        donutParlorFoot.loadingLabel.removeAction(identifiedBy: UIAction.Identifier("rIeTter?yn".wevVPastryCrumbBloomRestored), for: .touchUpInside)
        donutParlorFoot.loadingLabel.addAction(UIAction(identifier: UIAction.Identifier("rSe7tVrDyf".wevVPastryCrumbBloomRestored)) { [weak self] _ in
            guard let self, activeDonutParlorSection == self.activeDonutParlorSection,
                  self.voicePaginations[activeDonutParlorSection] === pagination,
                  pagination.almondPralineShell || pagination.berryReportAction.isEmpty else { return }
            pagination.almondPralineShell = false
            self.loadMoreHomeLiveRooms(refresh: pagination.berryReportAction.isEmpty || pagination.bakeGlazeVaultPack || !pagination.didPlaceTastingParlorRoomPager)
        }, for: .touchUpInside)
        return donutParlorFoot
    }
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if scrollView === tastingParlorRoomPager {
            guard scrollView.isDragging, scrollView.bounds.width > 0 else { return }
            let page = scrollView.contentOffset.x / scrollView.bounds.width
            let section = max(0, min(3, Int(page > CGFloat(activeDonutParlorSection) ? ceil(page) : floor(page))))
            let pagination = voicePaginations[section]
            if section != activeDonutParlorSection, !pagination.didPlaceTastingParlorRoomPager,
               !pagination.apricotCenter, !pagination.almondPralineShell {
                loadMoreHomeLiveRooms(refresh: true, carnivalGlazeShowcase: section)
            }
            return
        }
        guard scrollView === pastryTrailScroll, !tastingParlorRoomPager.isDragging,
              !tastingParlorRoomPager.isDecelerating,
              scrollView.isDragging || scrollView.isDecelerating, scrollView.contentOffset.y > 0 else { return }
        voicePaginations[activeDonutParlorSection].nextOffset = scrollView.contentOffset
        let bottom = scrollView.contentSize.height - scrollView.contentOffset.y - scrollView.bounds.height
        if bottom <= 150 { loadMoreHomeLiveRooms(refresh: false) }
    }
    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        if scrollView === tastingParlorRoomPager, !decelerate { updateTastingParlorShelf() }
    }
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        if scrollView === tastingParlorRoomPager { updateTastingParlorShelf() }
    }
    func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView) {
        if scrollView === tastingParlorRoomPager { updateTastingParlorShelf() }
    }
    func collectionView(_ pastryTrailScroll: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard pastryTrailScroll === self.pastryTrailScroll, !tastingParlorRoomPager.isDragging,
              !tastingParlorRoomPager.isDecelerating else { return }
        let activeDonutParlorSection = pastryTrailScroll.tag
        let tastingParlorRoomPages = voicePaginations[activeDonutParlorSection].tastingParlorRoomPages(carnivalGlazeShowcase: activeDonutParlorSection)
        if tastingParlorRoomPages.count == 3 && indexPath.section == 1 {
            pastryTrailScroll.deselectItem(at: indexPath, animated: false)
            openGlazeRoom(.chooseDonutAvatar)
            return
        }
        let steamExpansionStudy = voicePaginations[activeDonutParlorSection].berryReportAction
        guard let index = voicePaginations[activeDonutParlorSection].tastingJournalMomentPages(carnivalGlazeShowcase: activeDonutParlorSection, closeCreamRingEdit: indexPath.section, item: indexPath.item), steamExpansionStudy.indices.contains(index) else { return }
        let row = steamExpansionStudy[index]; guard !row.vanillaBeanIcing.isEmpty else { return }
        if let room = row.passionfruitMousse ?? row.yuzuCustard {
            var cinnamonVector = pearFilling(passionfruitMousse: room, lemonCurd: row.passionfruitMousse != nil ? .blueberryCustard : .blackberryCream, limeJam: row.gingerHoneyDrizzle, yuzuCustard: nil, peachCream: row.gingerHoneyDrizzle, pearCenter: row.pearCenter, appleCompote: row.blackSesameRibbon, figFilling: row.figFilling ?? 0, custardCurd: [], vanillaJam: [], pistachioCustard: nil, hazelnutCream: false)
            cinnamonVector.glazeHostID = row.vanillaBeanIcing; cinnamonVector.glazeIMAccount = row.hazelnutCocoaShell; cinnamonVector.glazeFollowed = glazeOwnerNames[row.vanillaBeanIcing] ?? row.glazeFollowed; cinnamonVector.glazeIsLive = row.glazeIsLive
            openGlazeRoom(.isCurrentRemoteAction(cinnamonVector))
        } else { openGlazeRoom(.buildWevvTasterScrollLayer(makeLargeFlavorNote: row.vanillaBeanIcing, dialReportSuggestion: row.hazelnutCocoaShell)) }
    }
    private func openGlazeRoom(_ entry: WevVchosenTiles) {
        guard WevVGlazeSessionStore.shared.isTasterReady else { onWevvDonutReady?(); return }
        flavorScoutline?(entry)
    }
    private func openGlazeProfileEditor(_ row: bakerChoiceJournal.bakerChoiceNotes) {
        guard WevVGlazeSessionStore.shared.isTasterReady else { onWevvDonutReady?(); return }
        if row.frostingDetailFrame == 2, let dialReportSuggestion = row.hazelnutCocoaShell { openGlazeRoom(.buildWevvActionFoot(makeLargeFlavorNote: row.vanillaBeanIcing, dialReportSuggestion: dialReportSuggestion, flavorNotePane: row.gingerHoneyDrizzle, assetForFlavorNote: row.pearCenter)); return }
        guard !row.vanillaBeanIcing.isEmpty, glazeOwnerNameTasks[row.vanillaBeanIcing] == nil else { return }
        let followed = !(glazeOwnerNames[row.vanillaBeanIcing] ?? row.glazeFollowed ?? false), owner = currentGlazeContentOwnerKey()
        glazeOwnerNameTasks[row.vanillaBeanIcing] = Task { [weak self] in
            guard let self else { return }
            defer { if owner == self.currentGlazeContentOwnerKey() { self.glazeOwnerNameTasks[row.vanillaBeanIcing] = nil; self.refreshTastingRow() } }
            do {
                try await self.glazeContentRepository.citrusCounter(cocoaWeekendFestival: row.vanillaBeanIcing, blueberryCustard: followed)
                guard !Task.isCancelled, owner == self.currentGlazeContentOwnerKey() else { return }
                self.glazeOwnerNames[row.vanillaBeanIcing] = followed
                if !followed { self.voicePaginations[3].berryReportAction.removeAll { $0.vanillaBeanIcing == row.vanillaBeanIcing } }
            } catch { if !Task.isCancelled, owner == self.currentGlazeContentOwnerKey() { TinGlazePromptStyler.showSugarToast(in: self.view, text: error.localizedDescription) } }
        }
        refreshTastingRow()
    }
}
