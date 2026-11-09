import UIKit
import CoreText

private func makeBakeryAtlasEntry(_ donutPinKey: String, _ bakeryTitle: String, _ flavorNoteLine: String, _ coverAsset: String) -> WevVBakeryAtlas {
    WevVBakeryAtlas(donutPinKey: donutPinKey, bakeryTitle: bakeryTitle, flavorNoteLine: flavorNoteLine, bakeryFrameAsset: coverAsset)
}


private func makeFlavorNoteEntry(_ sugarDustKey: String, _ sugarTitle: String, _ crumbNote: String) -> WevVFlavorNote {
    WevVFlavorNote(sugarDustKey: sugarDustKey, tastingCardTitle: sugarTitle, sweetApricotNuance: crumbNote)
}

private final class WevVfigMoussepearJam: UIView {
    private let peachFilling = CAGradientLayer()
    override init(frame: CGRect) {
        super.init(frame: frame)
        layer.cornerRadius = 11
        clipsToBounds = true
        peachFilling.colors = [UIColor(red: 1, green: 0.61, blue: 0.38, alpha: 1).cgColor,
                           UIColor(red: 0.86, green: 0.05, blue: 0.86, alpha: 1).cgColor]
        peachFilling.startPoint = CGPoint(x: 0, y: 0.5)
        peachFilling.endPoint = CGPoint(x: 1, y: 0.5)
        layer.insertSublayer(peachFilling, at: 0)
    }
    required init?(coder: NSCoder) { fatalError("ifn!iZtr(gcrobdKe0rE:+)6 ChHaVsx Xn?o6t! ibpeteCnX XiqmApNl|ezmueNn!t3ekdZ".wevVPastryCrumbBloomRestored) }
    override func layoutSubviews() { super.layoutSubviews(); peachFilling.frame = bounds }
}

private final class WevVInsetLabel: UILabel {
    var textInsets = UIEdgeInsets.zero
    override func drawText(in rect: CGRect) {
        super.drawText(in: rect.inset(by: textInsets))
    }
    override var intrinsicContentSize: CGSize {
        let size = super.intrinsicContentSize
        return CGSize(width: size.width + textInsets.left + textInsets.right,
                      height: size.height + textInsets.top + textInsets.bottom)
    }
}

final class TvVDonutcreamapricotFillinger: UIViewController {

    private let donutJournalStore = WevVGlazeSessionStore.shared
    private let bakeryTasterStore = VGuestSevenSweet.shared
    private let glazeContentRepository = WevVGlazeContentRepository.pastryTrailDiary
    private let glazeSocialRepository = WevVGlazeSocialRepository.pastryTrailDiary
    private let pastryTrailScroll = UIScrollView()
    private let sprinkleRefresh = UIRefreshControl()
    private let donutCaseContent = UIView()
    private let glazePinnedHeaders = UIView()
    private let homePinnedHeader = UIView()
    private let profilePinnedHeader = UIView()
    private let cinnamonSugarFinish = LmnTasterCardController()
    private var donutArchivePage: [WevVDonutParlorSection: CGPoint] = [:]
    private let voicePinnedHeader = UIView()
    private let journalPinnedHeader = UIView()
    private var glazePinnedHeaderBottomConstraints: [WevVDonutParlorSection: NSLayoutConstraint] = [:]
    private let voicePinnedBackdrop = UIImageView(image: UIImage(named: "w|e&vvvk_Tvho?i|cAek_8vAe@rbs^iNo2n94o_QbKaqctkOd2r7oVpc".wevVPastryCrumbBloomRestored))
    private let bakeryAtlasCarousel = UIScrollView()
    private let bakeryAtlasPages = UIStackView()
    private let bakeryAtlasDots = UIPageControl()
    private let tastingQuestStrip = UIScrollView()
    private let tastingQuestRow = UIStackView()
    private let donutSnapshotStack = UIStackView()
    private let tastingJournalPanel = UIView()
    private let tastingParlorPanel = UIView()
    private let tastingParlorHotScroll = UIScrollView()
    private let tastingParlorHotRow = UIStackView()
    private let tastingParlorFollowButton = UIButton(type: .custom)
    private let tastingParlorRecommendButton = UIButton(type: .custom)
    private let honeyCrullerCruller = UIButton(type: .custom)
    private let tastingParlorSelectionBar = UIView()
    private let tastingParlorOwnerScroll = UIScrollView()
    private let tastingParlorOwnerRow = UIStackView()
    private let tastingParlorRoomPager = UIScrollView()
    private let tastingParlorRoomPages = UIStackView()
    private let tastingParlorFollowRoomStack = UIStackView()
    private let tastingParlorRoomStack = UIStackView()
    private let frostingDetailFrame = UIStackView()
    private let voiceLoadMoreFooter = UIControl()
    private let voiceLoadMoreSpinner = UIActivityIndicatorView(style: .medium)
    private let voiceLoadMoreLabel = UILabel()
    private let loadingCard = UIControl()
    private let loadingSpinner = UIActivityIndicatorView(style: .medium)
    private let loadingLabel = UILabel()
    private let tastingParlorStatusLabel = UILabel()
    private let tastingJournalStatusLabel = UILabel()
    private let tastingJournalTrendingButton = UIButton(type: .custom)
    private let tastingJournalFollowButton = UIButton(type: .custom)
    private let tastingJournalSelectionBar = UIView()
    private let tastingJournalMomentPager = UIScrollView()
    private let tastingJournalMomentPages = UIStackView()
    private let tastingJournalTrendingMoments = UIView()
    private let tastingJournalFollowMoments = UIView()
    private let bakeryAtlasPanel = UIView()
    private let flavorNoteEntryButton = UIButton(type: .custom)
    private let donutDiaryPanel = UIView()
    private let donutDiaryNameLabel = UILabel()
    private let bakeryTrailCountLabel = UILabel()
    private let tasterTrailCountLabel = UILabel()
    private let donutArchiveCountLabel = UILabel()
    private let flavorNoteStack = UIStackView()
    private let emptyFlavorStack = UIStackView()
    private var followingEntry: NSLayoutConstraint?
    private var followerEntry: NSLayoutConstraint?
    private let freshnessTagText = UILabel()
    private let glazeTrailLine = UILabel()
    private weak var profileAvatarImageView: UIImageView?
    private let donutParlorTabBack = UIView()
    private let donutParlorFoot = UIView()
    private let tastingParlorGlazeSheen = WevVtastingGuestStoreCell(buildPastryBackdrop: .compactChallenge)
    private let tastingJournalGlazeSheen = WevVtastingGuestStoreCell(buildPastryBackdrop: .buildTopDonutBar)
    private var bakeryAtlasTimer: Timer?
    private var glazeContentTask: Task<Void, Never>?
    private var glazeContentRequestID = UUID()
    private var glazeContentRefreshOwner: (requestID: UUID, section: WevVDonutParlorSection)?
    private var deadline: [String: TimeInterval] = [:]
    private var cocoaWeekendFestival = LisenNoticepoplater.WevVhoneyScout()
    private var strawberryMilkSwirl: Task<Void, Never>?
    private var voicePageTasks: [mascarponeFilling: Task<Void, Never>] = [:]
    private var voicePaginations: [mascarponeFilling: honeyLavenderCombination] = [
        .cherryCenter: honeyLavenderCombination(), .apricotCompote: honeyLavenderCombination(), .localPreviewGallery: honeyLavenderCombination()
    ]
    private var glazeProfileTask: Task<Void, Never>?
    private var glazeProfileRequestID = UUID()
    private var glazeContentOwnerKey = "".wevVPastryCrumbBloomRestored
    private var glazeJournalFollowTask: Task<Void, Never>?
    private var glazeJournalFollowRequestID = UUID()
    private var glazeOwnerNameTasks: [Int64: Task<Void, Never>] = [:]
    private var glazeOwnerNameRequestID = UUID()
    private var glazeOwnerNameAttempts = Set<Int64>()
    private var glazeOwnerNames: [Int64: String] = [:]
    private var glazeOwnerNameLabels: [Int64: UILabel] = [:]
    private var glazeRoomItems: [pearFilling] = []
    private var glazeRecommendedVoiceRooms: [pearFilling] = []
    private var glazeFollowedVoiceRooms: [pearFilling] = []
    private var glazeTrendingMomentItems: [butteryTexture] = []
    private var glazeFollowedMomentItems: [butteryTexture] = []
    private var glazeProfileMomentItems: [butteryTexture] = []
    private var glazeDocumentLoaded = false
    private var glazePendingError: String?
    private let glazeErrorView = UIButton(type: .system)
    private var tastingParlorShelf = mascarponeFilling.apricotCompote
    private var tastingJournalShelf = goldenCrumbDough.artisanFrySequence
    private var tastingParlorSelectionCenterConstraint: NSLayoutConstraint?
    private var tastingParlorRoomPagerHeightConstraint: NSLayoutConstraint?
    private var tastingJournalSelectionCenterConstraint: NSLayoutConstraint?
    private var didPlaceTastingParlorRoomPager = false
    private var didPlaceTastingJournalMomentPager = false
    private var pendingInitialGlazeSections: Set<WevVDonutParlorSection> = [.tastingParlor, .tastingJournal]
    private var isGlazeContentVisible = true
    private var donutParlorIcons: [WevVDonutParlorSection: UIImageView] = [:]
    private var donutParlorFootTopConstraints: [WevVDonutParlorSection: NSLayoutConstraint] = [:]
    private var frostingDiaryPanels: [UIView] = []
    private var activeDonutParlorSection = WevVDonutParlorSection.tastingJournal

    private let donutParlorAssetTrail: [WevVDonutParlorSection: (idle: String, active: String)] = [
        .tastingJournal: ("msaXkjeFT7ahblBqudtYt9oFn:".wevVPastryCrumbBloomRestored, "m^awkjeXT%aDbAIjc9osnh".wevVPastryCrumbBloomRestored),
        .tastingParlor: ("tPa?s,t7i3nsgHPxaWrTlxograRFoWoZm0S7tHahcLkc".wevVPastryCrumbBloomRestored, "t;aqs~tSiHn@gGP2a*r#lbo9rjRuoloOmfPOa^gXeisB".wevVPastryCrumbBloomRestored),
        .donutCounter: ("dyoln0u&tXS&n6a~p;sJhwopt4SYt7aXcnkD".wevVPastryCrumbBloomRestored, "tZa7sstUi=nmg$JMo|ulrOn#aWlSMhoVm*epnFtPPYajg,eksF".wevVPastryCrumbBloomRestored),
        .cinnamonSugarFinish: ("tvacsQt/i0nmgvQjuxe6s/tAS#tWr;i.pR".wevVPastryCrumbBloomRestored, "tJavsBtQiDnrglQ^uUeqs0tHRPoawS".wevVPastryCrumbBloomRestored),
        .zestyOrangeHarmony: ("dxo5n&u4t#Dmi2a@rCybPTaFn6eMli".wevVPastryCrumbBloomRestored, "d@osn.uKtZD+iZaYrhybNDa^mse!LGapb/enlW".wevVPastryCrumbBloomRestored)
    ]

    private let bakeryAtlasItems: [WevVBakeryAtlas] = [
        makeBakeryAtlasEntry("b,eMr~r:y+R:iunlgRBYaRkueFrYyc".wevVPastryCrumbBloomRestored, "BdeUrAr?ym HR~i#n*gd pBFaSkHe!r,yV".wevVPastryCrumbBloomRestored, "Fzrie~sHh: TdzofnSuDtssL c·e Rb;e^ror+yr of&lja#vIokrHsH".wevVPastryCrumbBloomRestored, "wcePvovV_WsLh!o@pj_BbLeCrgr~y$_oriign#g4_#b8a2k0e^r.yD".wevVPastryCrumbBloomRestored),
        makeBakeryAtlasEntry("g%o%lZdje:nPDSohuugZhGS;tmuKd+izoP".wevVPastryCrumbBloomRestored, "GnoBlsdueHn; TDWouuog%hr USktCuxdJiQoP".wevVPastryCrumbBloomRestored, "ACr,tlibsWawnA uduo/nluTt=sW g·S esomiazl*l+ jbEastccyhmels:".wevVPastryCrumbBloomRestored, "wYe|v|v@_BsVhdoqpK_pgEowl7d=eKnN_vdlomu^guhB_2s.tiu/dtikoc".wevVPastryCrumbBloomRestored),
        makeBakeryAtlasEntry("mMoFoLnhl:ixgWhEtND.oAn^u!tjB;alrm".wevVPastryCrumbBloomRestored, "MIoXoVnMlRijghhDt+ tDgoLn^uItj yB%alrh".wevVPastryCrumbBloomRestored, "L=aetfe&-ynViygSh&td Hdto,nLuItds! S·X kc;rueRa:t&iMvRei CdWrFiFnKkcsE".wevVPastryCrumbBloomRestored, "wKeUvLvp_hsDhGoHpC_ymcouoGnClwiXg|hWt/_tdUo8nCujt+_1bha.r=".wevVPastryCrumbBloomRestored)
    ]


    private var tastingQuests: [WevVTastingQuest] = [
        WevVTastingQuest(
            sprinkleJarKey: "sBtGrzaswsbieMrsrUywWWelerk;".wevVPastryCrumbBloomRestored,
            menuBoardTitle: "Snt:rxa%wbbne+r:rNyt hWYeleYkE".wevVPastryCrumbBloomRestored,
            caption: "TcrKyA MaC cmKyvsatHe*r*y+ pdIoNn&uZtU oawnxdt mg;uAeasqsE KtAhtev mfplqauvToMrx.?".wevVPastryCrumbBloomRestored,
            cardAsset: "w4eLvDv@_xclhuaplblceCn3gFey_3swt|rNa&w.bLeWrirpyu_ewkeme&kd".wevVPastryCrumbBloomRestored,
            glazeSheenText: "JRoGi@nw".wevVPastryCrumbBloomRestored,
            glazeTrailLine: "C:ogm/ppljePtneE qtJopd,a#yo'MsY wtsadsrt;irnfg% Rt@aQskk# XaFn+d# Aswh?aPrGek !aS FbceOrbrPy? +neo&t;eN.o".wevVPastryCrumbBloomRestored,
            freshnessTagText: "FkrUi=deajyP j·I ~8s:I0+0D bP!Me K-T u1M0!:h3~0P yPgMw".wevVPastryCrumbBloomRestored,
            bakeryStopText: "B~earkrmyw WRcivnSgN OBcaYkbe^rfyx,n BSkaYnW qFxria/n&cLi*sGc*oZ".wevVPastryCrumbBloomRestored,
            tasterBadgeKey: "joabmmite#Ciotl?eF".wevVPastryCrumbBloomRestored,
            tasterLine: "Vhe?r,i@fJi?e^dR ,hkoms;tk +·q d4b.P9= WrHaIt~iBnGg+".wevVPastryCrumbBloomRestored,
            tastingQuestText: "TsaAsUtLeG /a# HsqtIrwaLwpbiegr;rGyF ^rDi;nWgu,; @npa~mve& ptzhae. yh:iodVdqeCng RfqiCltlti^nYgI,B TaGnRdl .pzoas!t, ~yloru^rL SsTw/e;eUtkeLs:t^ qful?atvroprK @cMl:u=eE.k".wevVPastryCrumbBloomRestored,
            tastingTableText: "2x3K MpOezoepPlXe!".wevVPastryCrumbBloomRestored,
            sprinkleDensityValue: 300
        ),
        WevVTastingQuest(
            sprinkleJarKey: "pkinnAkmDooqnOuWtJD:aNyh".wevVPastryCrumbBloomRestored,
            menuBoardTitle: "PCiDnDk= eD:oznnu^tP +Dya%yB".wevVPastryCrumbBloomRestored,
            caption: "Sxh^ayrEe% Eab mpeianJkU #dvounYuftL ~aan:d& ncWr/eKartyeJ uyJoHumrT Lsgwte^eStWetsutA cpahKoztao^.M".wevVPastryCrumbBloomRestored,
            cardAsset: "w@euv&vH_#c*hPajlwlBeUnlgpe6_:pdiqnfkA_rd7o*n%uetJ_Xdpa^yv".wevVPastryCrumbBloomRestored,
            glazeSheenText: "JMo@ianN".wevVPastryCrumbBloomRestored,
            glazeTrailLine: "BguniJlfd+ UaD qb?rviBgehBtG !psi.nvkM wdQoVnIuLtp up;hMoat&oS #s#eutH %fto#rY HtAh,e? DdpaVy#.A".wevVPastryCrumbBloomRestored,
            freshnessTagText: "S=a?tiu^rgdma!yR E·p ;2=:N0H0Z LPuMu v-? #5T:&0n0@ qPEM!".wevVPastryCrumbBloomRestored,
            bakeryStopText: "GqoGlxdEeTnc cD,oQuBg+hg &SgtEu!dii;o#,F lSmafnn /Fcrba;nscGimsOcEoD".wevVPastryCrumbBloomRestored,
            tasterBadgeKey: "rQhfeJaQHVoCneeuyOGilpamz,eE".wevVPastryCrumbBloomRestored,
            tasterLine: "P:h!o&tMoc NhioIsSt/ R·= x4o.C8x rrZaMtNiGnxge".wevVPastryCrumbBloomRestored,
            tastingQuestText: "Cua;p%t.ulr!ek BaB SpeiTnvkS zdioAntu*t* am/oOmie!nGtR bw?int~hE YoDn?eg ?s&hWo.rMtj ntfapsQtni@nfgB SnToBtEes pa:nWdA Sa? cp:lia+yIfxuolo ytDo^p?pDipnPgK SiPd&e;ah.F".wevVPastryCrumbBloomRestored,
            tastingTableText: "3h1s DpWe/oOpAlme;".wevVPastryCrumbBloomRestored,
            sprinkleDensityValue: 260
        ),
        WevVTastingQuest(
            sprinkleJarKey: "dOoNnCu,tLCPoafBfAeie!MWaht:cfhB".wevVPastryCrumbBloomRestored,
            menuBoardTitle: "DdoHn.uUtB I&l PCio^f~fLeEeg SM^awt;cGhw".wevVPastryCrumbBloomRestored,
            caption: "Pcapi:rY ;ymohuJrd HfEa@vVoOr=iat,e+ EdIoDn*uTt+ mw&iCt+hq St@hTeG fpZenrJfFe/catF Hcoo%fEfte:ej.c".wevVPastryCrumbBloomRestored,
            cardAsset: "w~e*v2vS_ocHh%a2lqlNejn^g7er_WdXoYnvuOtJ_KcwokfAf.eWet_Gm^aYt=cKhw".wevVPastryCrumbBloomRestored,
            glazeSheenText: "JIoaiInc".wevVPastryCrumbBloomRestored,
            glazeTrailLine: "FUibn:db aaK jdDognvuWtq &p#a.i%rUiwn/gA EtJh?afth GmZa.kKehs. NcPo!fefleVeZ Pt!aas@t*et gbkeUtltlezrS.y".wevVPastryCrumbBloomRestored,
            freshnessTagText: "S;uen#d#akya j·~ j1.0,:j3b0k ~ARMR !-u P1@2g:&0l0J ^PNM#".wevVPastryCrumbBloomRestored,
            bakeryStopText: "McogoMn:lviDg~hStg RDKotnZuLtk NBra%rh,~ hSRaLnd ?FGrmafnccfiTs~c.oZ".wevVPastryCrumbBloomRestored,
            tasterBadgeKey: "aWr;l!ocSKkNyjGNlFaaz@et".wevVPastryCrumbBloomRestored,
            tasterLine: "PraviorXiYnkgs shlo#sotV s·U Y4G.i7/ lrqartJi~nQgS".wevVPastryCrumbBloomRestored,
            tastingQuestText: "P~imc*k. *an udToBnsuWtB EasnIdn laD icHoIfafIeRea &sntzydl?e/,z ct;hPeanU yeNxBpmlnani;nx Mwnh?yZ otqhSe~ /fnrxo?sNtRinn#gw DaGnmd% ^rNoGagsHtV swTopr@kO QtEoTgue=tQhNeIrt.k".wevVPastryCrumbBloomRestored,
            tastingTableText: "2Q8m Mp:ePoypKl,eJ".wevVPastryCrumbBloomRestored,
            sprinkleDensityValue: 280
        ),
        WevVTastingQuest(
            sprinkleJarKey: "fGi*rys!tPB@iDtjemRCeJaCc:tpiso;nX".wevVPastryCrumbBloomRestored,
            menuBoardTitle: "FXiHrfsTte qBIiCtQeU @Rze~aDctt,igo+n,".wevVPastryCrumbBloomRestored,
            caption: "C~aDpvttu~r.ek Eyco~uprD qrBezaglS erQe;arcptxiAoHn% aaDf+t+edr= Htqh,eI IfHiVrosRtq vb,ibtUed.@".wevVPastryCrumbBloomRestored,
            cardAsset: "w,eLv,vl_#czhmaclFlwe#nKgzeZ_,f,iwrbsgtn_lbeiEtceT_sr@e0a7cut=i^o;nx".wevVPastryCrumbBloomRestored,
            glazeSheenText: "JcodiDnz".wevVPastryCrumbBloomRestored,
            glazeTrailLine: "S=haoCwF ~tjhPeQ EfTiOr?s=tC Jb~iHtkeY nfeacc#eD ;tbh?aZtA psRaJyjsm bedvVe!rmyXt@haiSnkgl.U".wevVPastryCrumbBloomRestored,
            freshnessTagText: "M&o%npdEaSy? T·z y6o:!3d0: +PMMU S-H :8P:C0k0M tPNMM".wevVPastryCrumbBloomRestored,
            bakeryStopText: "PWi.nrkW aGglxa=zweC dHdoIuEsneg,: vSjaJnh TFgr=a+n:cLiqsIckoA".wevVPastryCrumbBloomRestored,
            tasterBadgeKey: "nvoBvEa^B?ubbpbbl=ehGRl=a=z#eC".wevVPastryCrumbBloomRestored,
            tasterLine: "TaaxsWtqi^nSgL Phoo#sitj P·; .4h.a8e yrxa:tKiPn?gB".wevVPastryCrumbBloomRestored,
            tastingQuestText: "T?apkXep roRn&en abnibtceO,/ Aw!r;iwtSeP jtmhkeO bfaimrNsNt. htEh%rzerek mf*lnaovZo^rx !wqomr:d?sX,a ;a~n:d, =kPeuePp^ ;tChUef ?r*e,ancAt;iGornk Bn/aftvuuroahlZ.R".wevVPastryCrumbBloomRestored,
            tastingTableText: "1i9f dpJe^oPpLlBeD".wevVPastryCrumbBloomRestored,
            sprinkleDensityValue: 240
        ),
        WevVTastingQuest(
            sprinkleJarKey: "dMoTnluzt*OIfpTrhAe&D:aVyA".wevVPastryCrumbBloomRestored,
            menuBoardTitle: "DwoLn/umt~ SoGfE %tvhOen %D&agyt".wevVPastryCrumbBloomRestored,
            caption: "PHoIsetu TtHo^dha@y:'TsS .dOoVnUudtj +avn/dM PtPeOlZlj ceav%eSrAyJoenCes qwzhyys Vy@oRup fcYhBocsAeH viptM.h".wevVPastryCrumbBloomRestored,
            cardAsset: "weepvlvf_Xc%hIawlWl~eLngg.ef_;d!o0n|u?tY_;ouf~_Sdfa2y2".wevVPastryCrumbBloomRestored,
            glazeSheenText: "J;ogiNn!".wevVPastryCrumbBloomRestored,
            glazeTrailLine: "C*h&oLohslez DtNhCek Ao?nNeN GdjornKuptN ?tphaaDt@ cd@evsdevrRvEe&sh VtuocdJafyl'nsM is:pCoktklei:gOhJt~.s".wevVPastryCrumbBloomRestored,
            freshnessTagText: "WjegdhnLeuscdRacy! @·A m1D:j0F0K DPxMy f-Y V4e:q0&0Y /PYMq".wevVPastryCrumbBloomRestored,
            bakeryStopText: "CllXoluldz hSJpJrvijn#kwl#ew,j PSbaEn^ lFWrqaDnrc%iQsecrou".wevVPastryCrumbBloomRestored,
            tasterBadgeKey: "lYu:nuaMLFagu~g&hNG=l&aBzje;".wevVPastryCrumbBloomRestored,
            tasterLine: "D%aciVl,yC /h@oAsBth P·S Z4Q..9Z vr+artkiin,g~".wevVPastryCrumbBloomRestored,
            tastingQuestText: "POiecpkU ,yto%u^rH RdSo=nourtx %o=fL stqh&eI BdnaTy@,f Ua&dQdk :o:nteT CrHekaSs^ofn,,L LapnPdz =iUn*v%iJtXeM ~oJtuhyeMry otGaesgtpeArtsR ZtUoY ^c^oPmGpKakrge~ NcohPoIitc*ers#.Q".wevVPastryCrumbBloomRestored,
            tastingTableText: "3J6T /pTeWonpHl/eq".wevVPastryCrumbBloomRestored,
            sprinkleDensityValue: 220
        ),
        WevVTastingQuest(
            sprinkleJarKey: "sPpArRi~ngkvlJeeSLtbylluej".wevVPastryCrumbBloomRestored,
            menuBoardTitle: "S?pUrciMnrkIlaeP =SetByGlweR".wevVPastryCrumbBloomRestored,
            caption: "DMe?c,ohr=a.tieQ VaI ydAoFn,udtL swBi;tUhs ;yrojuJrO ufDakv:odrUict@e? Pc,o/l:oirWfVu%l# Fsxp,rFirngkVlXeas^.F".wevVPastryCrumbBloomRestored,
            cardAsset: "weejvlv$_*cChUa?lnlKe8n5g?eM_Uszp%r^iAntkZl2eI_Psdt#yOlQe6".wevVPastryCrumbBloomRestored,
            glazeSheenText: "JXoSiTng".wevVPastryCrumbBloomRestored,
            glazeTrailLine: "Twu%r%nc At!o~pxp,iDnNg+s: =iBn~t,of Uay wtyizn%yM ;d.o*nkuFt% mf!aBschAivoPnK rs:hBoHwC.u".wevVPastryCrumbBloomRestored,
            freshnessTagText: "TPhMu#rCs:deawyT f·q o7q:s0p0= MPPMP g-D w9N:A0v0S .PJMV".wevVPastryCrumbBloomRestored,
            bakeryStopText: "MZe.lalzokwZ ODno+ukgZhV,M OObaIk#lCaNn/da".wevVPastryCrumbBloomRestored,
            tasterBadgeKey: "bvlDaKi/rHBjlUu,e&GSlHaxzCet".wevVPastryCrumbBloomRestored,
            tasterLine: "SOt+ygl,eh xhpoaskt= ?·F /4m.V6S PrMaKtdiLntg&".wevVPastryCrumbBloomRestored,
            tastingQuestText: "DTedsTi?gcnf nam msip+r=isnzkyljeo QlzoYoQk*,j odgeysSc#rIi.bme. Btwh+ey jcxoel:oArY Um@iKxc,+ ia!n^dQ ~vkocteet ffgoMrI HtQhDeX OshwaedeDtqeqs;tQ !sStxy%lOe+ #iWdSeLa;.A".wevVPastryCrumbBloomRestored,
            tastingTableText: "2t4y hp&etoJpcleeC".wevVPastryCrumbBloomRestored,
            sprinkleDensityValue: 250
        )
    ]

    private let defaultDonutDiaryTaster = WevVDonutDiaryTaster(
        ringCutterKey: "wpeCvavbS@ulgTaJrUTOalsutaepr&".wevVPastryCrumbBloomRestored,
        warmGingerFlavor: "wHeRvcvh@rgamoaHiLls.gcSoom?".wevVPastryCrumbBloomRestored,
        glazeNickname: "GelLaLzYe: oTnausstKemrm".wevVPastryCrumbBloomRestored,
        donutFrameAsset: "wKeevjvI_CpzrloHfiiZlsex_MaJvWa|t~a@rI_?pyiRa?n8oq_Sd$obniubti".wevVPastryCrumbBloomRestored,
        tastingMarks: WevVTastingMark(glazeTrailCount: 12, sprinkleTasterCount: 28, bakeryShelfTotal: 7, donutArchiveTotal: 360),
        honeyedFigHarmony: [
            makeFlavorNoteEntry("s^t;rJa:w?bdeqr#r;yhR,ienJgYNSoatxeB".wevVPastryCrumbBloomRestored, "S!tRrTatwNbne,rkrIyB dgClta%zhe+ qmioPr,n,ivndgH".wevVPastryCrumbBloomRestored, "S@oefLtg SfLrSolsctNiBnQg%,Y .w=aurzmm #c+rBuOmYbb,C NblrBiGgShAt@ nsSurgra/rn.J".wevVPastryCrumbBloomRestored),
            makeFlavorNoteEntry("cvo?cioyakSDpkrHi/nIk!l&eMTFr=aui=lB".wevVPastryCrumbBloomRestored, "Cxo,cOoOaD Kstpkr#iznDk&lfe^ dtRaEsHtgiRn/gu".wevVPastryCrumbBloomRestored, "SpaJv!ead& saP XsfmyaOlvle KsxhNohpv wwMo^rMtChN dcoo?mfiHnSgT sb%a?cZkQ ttUoq.q".wevVPastryCrumbBloomRestored)
        ]
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(refreshGlazeServerProfile),
            name: .bakeryTrailMap,
            object: nil
        )
        buildDonutParlorBackdrop()
        buildPastryTrailScroll()
        buildTopDonutBar()
        buildBakeryVisitBand()
        buildTastingQuestBand()
        buildTastingParlorPanel()
        buildTastingJournalPanel()
        buildFlavorNotePanel()
        buildDonutDiaryPanel()
        buildDonutParlorFoot()
        buildDonutParlorTabBar()
        buildFlavorNoteEntryButton()
        buildInitialGlazeSheenPanels()
        addChild(cinnamonSugarFinish)
        cinnamonSugarFinish.view.translatesAutoresizingMaskIntoConstraints = false
        view.insertSubview(cinnamonSugarFinish.view, belowSubview: donutParlorTabBack)
        NSLayoutConstraint.activate([
            cinnamonSugarFinish.view.topAnchor.constraint(equalTo: view.topAnchor),
            cinnamonSugarFinish.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cinnamonSugarFinish.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            cinnamonSugarFinish.view.bottomAnchor.constraint(equalTo: donutParlorTabBack.topAnchor)
        ])
        cinnamonSugarFinish.didMove(toParent: self)
        cinnamonSugarFinish.warehousePiece = { [weak self] in self?.presentProtectedGate() }
        cinnamonSugarFinish.glazeImageView = { [weak self] entry in
            guard let self else { return }
            GDonutdenCrumbCenterler.floralRoseHarmony(entry, firstBiteJournal: self, flavorScoutline: { [weak self] in self?.refreshDonutDiaryPanel() })
        }
        switchDonutParlorSection(.tastingJournal)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        isGlazeContentVisible = true
        startBakeryAtlasTimer()
        updateInitialGlazeLoadingVisibility(animated: false)
        UKGlazeActortroller.prewarmGlazeWebView()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if let avatar = profileAvatarImageView, avatar.contentMode == .scaleAspectFill {
            let diameter = min(avatar.bounds.width, avatar.bounds.height)
            let glazeSheenLayer = (avatar.layer.mask as? CAShapeLayer) ?? CAShapeLayer()
            glazeSheenLayer.frame = avatar.bounds
            glazeSheenLayer.path = UIBezierPath(ovalIn: CGRect(
                x: (avatar.bounds.width - diameter) / 2,
                y: (avatar.bounds.height - diameter) / 2,
                width: diameter, height: diameter)).cgPath
            avatar.layer.mask = glazeSheenLayer
        }
        if !didPlaceTastingParlorRoomPager, tastingParlorRoomPager.bounds.width > 0 {
            didPlaceTastingParlorRoomPager = true
            tastingParlorRoomPager.setContentOffset(
                CGPoint(x: CGFloat(tastingParlorShelf.rawValue) * tastingParlorRoomPager.bounds.width, y: 0),
                animated: false
            )
        }
        if !didPlaceTastingJournalMomentPager, tastingJournalMomentPager.bounds.width > 0 {
            didPlaceTastingJournalMomentPager = true
            tastingJournalMomentPager.setContentOffset(
                CGPoint(x: CGFloat(tastingJournalShelf.rawValue) * tastingJournalMomentPager.bounds.width, y: 0),
                animated: false
            )
        }
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        isGlazeContentVisible = false
        updateInitialGlazeLoadingVisibility(animated: false)
        stopBakeryAtlasTimer()
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
        stopBakeryAtlasTimer()
        glazeContentTask?.cancel()
        voicePageTasks.values.forEach { $0.cancel() }
        strawberryMilkSwirl?.cancel()
        glazeProfileTask?.cancel()
        glazeJournalFollowTask?.cancel()
        glazeOwnerNameTasks.values.forEach { $0.cancel() }
    }

    @objc private func refreshGlazeServerProfile() {
        refreshDonutDiaryPanel()
        cinnamonSugarFinish.loadGlazeVoiceContent()
        if glazeContentOwnerKey != currentGlazeContentOwnerKey() {
            glazeContentRefreshOwner = nil
            sprinkleRefresh.endRefreshing()
            glazeProfileRequestID = UUID()
            glazeProfileTask?.cancel()
            glazeProfileTask = nil
            glazeJournalFollowRequestID = UUID()
            glazeJournalFollowTask?.cancel()
            glazeJournalFollowTask = nil
            resetGlazeContentOwner(currentGlazeContentOwnerKey())
            loadGlazeContent()
        }
    }

    private func currentGlazeContentOwnerKey() -> String {
        (donutJournalStore.activeEnvironmentID ?? "uAnMp^rZe=pUagrie4dy".wevVPastryCrumbBloomRestored) + "|?".wevVPastryCrumbBloomRestored + String(donutJournalStore.sessionEpoch)
    }

    private func resetGlazeContentOwner(_ owner: String) {
        glazeContentTask?.cancel(); glazeContentTask = nil
        glazeContentRequestID = UUID()
        deadline.removeAll()
        donutArchivePage.removeAll()
        glazeContentOwnerKey = owner
        pendingInitialGlazeSections = [.tastingParlor, .tastingJournal]
        strawberryMilkSwirl?.cancel()
        strawberryMilkSwirl = nil
        cocoaWeekendFestival = LisenNoticepoplater.WevVhoneyScout()
        voicePageTasks.values.forEach { $0.cancel() }
        voicePageTasks.removeAll()
        voicePaginations = [.cherryCenter: honeyLavenderCombination(), .apricotCompote: honeyLavenderCombination(), .localPreviewGallery: honeyLavenderCombination()]
        if !donutJournalStore.isTasterReady { updateTastingParlorShelf(.apricotCompote, animated: false, movesPager: true) }
        resetTastingParlorOwnerNames(keepingCachedNames: false)
        glazeRoomItems = []
        glazeRecommendedVoiceRooms = []
        glazeFollowedVoiceRooms = []
        glazeTrendingMomentItems = []
        glazeFollowedMomentItems = []
        glazeProfileMomentItems = []
        glazeDocumentLoaded = false
        glazePendingError = nil
        rebuildVoiceRoomStacks()
        rebuildTastingParlorHotRooms()
        rebuildTastingJournalMomentPages()
        rebuildDonutSnapshotStack()
        refreshDonutDiaryPanel()
        updateInitialGlazeLoadingVisibility(animated: false)
        pastryTrailScroll.setContentOffset(.zero, animated: false)
    }

    private func buildDonutParlorBackdrop() {
        view.backgroundColor = UIColor(red: 0.10, green: 0.0, blue: 0.23, alpha: 1)
        voicePinnedBackdrop.image = UIImage(named: "vyoviFc=edPgiUngnFe,dHBOawcrkRdYrDojp9".wevVPastryCrumbBloomRestored)
        voicePinnedBackdrop.translatesAutoresizingMaskIntoConstraints = false
        voicePinnedBackdrop.backgroundColor = view.backgroundColor
        voicePinnedBackdrop.contentMode = .scaleToFill
        view.addSubview(voicePinnedBackdrop)

        NSLayoutConstraint.activate([
            voicePinnedBackdrop.topAnchor.constraint(equalTo: view.topAnchor),
            voicePinnedBackdrop.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            voicePinnedBackdrop.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            voicePinnedBackdrop.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    private func buildPastryTrailScroll() {
        glazePinnedHeaders.translatesAutoresizingMaskIntoConstraints = false
        glazePinnedHeaders.clipsToBounds = true
        view.addSubview(glazePinnedHeaders)
        for header in [homePinnedHeader, voicePinnedHeader, journalPinnedHeader, profilePinnedHeader] {
            header.translatesAutoresizingMaskIntoConstraints = false
            glazePinnedHeaders.addSubview(header)
            NSLayoutConstraint.activate([
                header.topAnchor.constraint(equalTo: glazePinnedHeaders.topAnchor),
                header.leadingAnchor.constraint(equalTo: glazePinnedHeaders.leadingAnchor),
                header.trailingAnchor.constraint(equalTo: glazePinnedHeaders.trailingAnchor)
            ])
        }
        glazePinnedHeaderBottomConstraints = [
            .donutCounter: glazePinnedHeaders.heightAnchor.constraint(equalToConstant: 0),
            .cinnamonSugarFinish: glazePinnedHeaders.bottomAnchor.constraint(equalTo: homePinnedHeader.bottomAnchor),
            .tastingParlor: glazePinnedHeaders.bottomAnchor.constraint(equalTo: voicePinnedHeader.bottomAnchor),
            .tastingJournal: glazePinnedHeaders.bottomAnchor.constraint(equalTo: journalPinnedHeader.bottomAnchor),
            .zestyOrangeHarmony: glazePinnedHeaders.bottomAnchor.constraint(equalTo: profilePinnedHeader.bottomAnchor)
        ]
        glazePinnedHeaderBottomConstraints[.donutCounter]?.isActive = true
        pastryTrailScroll.translatesAutoresizingMaskIntoConstraints = false
        pastryTrailScroll.showsVerticalScrollIndicator = false
        pastryTrailScroll.alwaysBounceVertical = true
        pastryTrailScroll.delegate = self
        pastryTrailScroll.contentInsetAdjustmentBehavior = .never
        pastryTrailScroll.contentInset.bottom = 110
        pastryTrailScroll.verticalScrollIndicatorInsets.bottom = 110
        TinGlazePromptStyler.configureGlazeStatusLabel(sprinkleRefresh)
        sprinkleRefresh.addTarget(self, action: #selector(refreshSprinkleMoments), for: .valueChanged)
        pastryTrailScroll.refreshControl = sprinkleRefresh
        view.addSubview(pastryTrailScroll)

        donutCaseContent.translatesAutoresizingMaskIntoConstraints = false
        pastryTrailScroll.addSubview(donutCaseContent)

        NSLayoutConstraint.activate([
            glazePinnedHeaders.topAnchor.constraint(equalTo: view.topAnchor),
            glazePinnedHeaders.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            glazePinnedHeaders.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            pastryTrailScroll.topAnchor.constraint(equalTo: glazePinnedHeaders.bottomAnchor),
            pastryTrailScroll.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            pastryTrailScroll.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            pastryTrailScroll.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            donutCaseContent.topAnchor.constraint(equalTo: pastryTrailScroll.contentLayoutGuide.topAnchor),
            donutCaseContent.leadingAnchor.constraint(equalTo: pastryTrailScroll.contentLayoutGuide.leadingAnchor),
            donutCaseContent.trailingAnchor.constraint(equalTo: pastryTrailScroll.contentLayoutGuide.trailingAnchor),
            donutCaseContent.bottomAnchor.constraint(equalTo: pastryTrailScroll.contentLayoutGuide.bottomAnchor),
            donutCaseContent.widthAnchor.constraint(equalTo: pastryTrailScroll.frameLayoutGuide.widthAnchor)
        ])
    }

    private func makeDonutTasterEntry() -> UIView {
        let ringStack = UIView(); ringStack.translatesAutoresizingMaskIntoConstraints = false; ringStack.clipsToBounds = true; ringStack.isUserInteractionEnabled = false
        let donutRingImage = UIImageView(image: UIImage(named: "wOe!vkv2_2pdrTo^fsiXl1eO_JmCev_NlOohgeoh".wevVPastryCrumbBloomRestored)); donutRingImage.translatesAutoresizingMaskIntoConstraints = false; donutRingImage.contentMode = .scaleAspectFit
        ringStack.addSubview(donutRingImage)
        NSLayoutConstraint.activate([ringStack.widthAnchor.constraint(equalToConstant: 30), ringStack.heightAnchor.constraint(equalToConstant: 30), donutRingImage.trailingAnchor.constraint(equalTo: ringStack.trailingAnchor), donutRingImage.centerYAnchor.constraint(equalTo: ringStack.centerYAnchor), donutRingImage.widthAnchor.constraint(equalToConstant: 75), donutRingImage.heightAnchor.constraint(equalToConstant: 30)])
        return ringStack
    }

    private func buildTopDonutBar() {
        let wevvLogo = UIImageView(image: UIImage(named: "mpaJkwe:TIa%s%tuiknJg/QWu2eiswtpCBa6rSdb".wevVPastryCrumbBloomRestored))
        wevvLogo.translatesAutoresizingMaskIntoConstraints = false
        wevvLogo.contentMode = .scaleAspectFit
        let challengeDonutWevvButton = makeImageButton(asset: "o:p#e&n*TuassUt|iunggwQ|uSe!sXteC*o5m1pCo2sne6rb".wevVPastryCrumbBloomRestored, action: #selector(openTastingQuestComposer))
        challengeDonutWevvButton.accessibilityLabel = "P5uEbelBiOsAhJ Tcxh9aElgl!eSnegied".wevVPastryCrumbBloomRestored
        let noticedonutWevvButton = makeImageButton(asset: "wme7v.v%_bt+oUp:_6s&plrfiXndk!lQeE_AiNn:b5oXxA_xeun,twr+y9".wevVPastryCrumbBloomRestored, action: #selector(openGlazeNoticeList))
        [wevvLogo, challengeDonutWevvButton, noticedonutWevvButton].forEach { homePinnedHeader.addSubview($0) }
        let donutRingImage = makeDonutTasterEntry()
        homePinnedHeader.addSubview(donutRingImage)
        NSLayoutConstraint.activate([
            donutRingImage.leadingAnchor.constraint(equalTo: wevvLogo.trailingAnchor, constant: -8), donutRingImage.centerYAnchor.constraint(equalTo: wevvLogo.centerYAnchor),
            wevvLogo.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
            wevvLogo.leadingAnchor.constraint(equalTo: homePinnedHeader.leadingAnchor, constant: 15),
            wevvLogo.widthAnchor.constraint(equalToConstant: 133), wevvLogo.heightAnchor.constraint(equalToConstant: 30),
            challengeDonutWevvButton.centerYAnchor.constraint(equalTo: wevvLogo.centerYAnchor),
            challengeDonutWevvButton.trailingAnchor.constraint(equalTo: noticedonutWevvButton.leadingAnchor, constant: -25),
            challengeDonutWevvButton.widthAnchor.constraint(equalToConstant: 30), challengeDonutWevvButton.heightAnchor.constraint(equalToConstant: 30),
            noticedonutWevvButton.centerYAnchor.constraint(equalTo: wevvLogo.centerYAnchor), noticedonutWevvButton.trailingAnchor.constraint(equalTo: homePinnedHeader.trailingAnchor, constant: -15),
            noticedonutWevvButton.widthAnchor.constraint(equalToConstant: 30), noticedonutWevvButton.heightAnchor.constraint(equalToConstant: 30),
            homePinnedHeader.bottomAnchor.constraint(equalTo: wevvLogo.bottomAnchor, constant: 18)
        ])
    }

    private func buildBakeryVisitBand() {
        bakeryAtlasCarousel.translatesAutoresizingMaskIntoConstraints = false
        bakeryAtlasCarousel.isPagingEnabled = true
        bakeryAtlasCarousel.showsHorizontalScrollIndicator = false
        bakeryAtlasCarousel.delegate = self
        donutCaseContent.addSubview(bakeryAtlasCarousel)

        bakeryAtlasPages.translatesAutoresizingMaskIntoConstraints = false
        bakeryAtlasPages.axis = .horizontal
        bakeryAtlasPages.spacing = 0
        bakeryAtlasCarousel.addSubview(bakeryAtlasPages)

        for bakeryAtlas in bakeryAtlasItems {
            let treatCaseCard = makeBakeryAtlasCard(bakeryAtlas)
            bakeryAtlasPages.addArrangedSubview(treatCaseCard)
            treatCaseCard.widthAnchor.constraint(equalTo: bakeryAtlasCarousel.frameLayoutGuide.widthAnchor).isActive = true
        }

        bakeryAtlasDots.translatesAutoresizingMaskIntoConstraints = false
        bakeryAtlasDots.numberOfPages = bakeryAtlasItems.count
        bakeryAtlasDots.currentPage = 0
        bakeryAtlasDots.currentPageIndicatorTintColor = .white
        bakeryAtlasDots.pageIndicatorTintColor = .white
        refreshBakeryAtlasDots()
        donutCaseContent.addSubview(bakeryAtlasDots)

        frostingDiaryPanels.append(contentsOf: [bakeryAtlasCarousel, bakeryAtlasDots])

        NSLayoutConstraint.activate([
            bakeryAtlasCarousel.topAnchor.constraint(equalTo: donutCaseContent.topAnchor),
            bakeryAtlasCarousel.leadingAnchor.constraint(equalTo: donutCaseContent.leadingAnchor, constant: 15),
            bakeryAtlasCarousel.trailingAnchor.constraint(equalTo: donutCaseContent.trailingAnchor, constant: -15),
            bakeryAtlasCarousel.heightAnchor.constraint(equalTo: bakeryAtlasCarousel.widthAnchor, multiplier: 95.0 / 345.0),
            bakeryAtlasPages.topAnchor.constraint(equalTo: bakeryAtlasCarousel.contentLayoutGuide.topAnchor),
            bakeryAtlasPages.leadingAnchor.constraint(equalTo: bakeryAtlasCarousel.contentLayoutGuide.leadingAnchor),
            bakeryAtlasPages.trailingAnchor.constraint(equalTo: bakeryAtlasCarousel.contentLayoutGuide.trailingAnchor),
            bakeryAtlasPages.bottomAnchor.constraint(equalTo: bakeryAtlasCarousel.contentLayoutGuide.bottomAnchor),
            bakeryAtlasPages.heightAnchor.constraint(equalTo: bakeryAtlasCarousel.frameLayoutGuide.heightAnchor),
            bakeryAtlasDots.trailingAnchor.constraint(equalTo: bakeryAtlasCarousel.trailingAnchor, constant: -14),
            bakeryAtlasDots.widthAnchor.constraint(equalToConstant: 48),
            bakeryAtlasDots.bottomAnchor.constraint(equalTo: bakeryAtlasCarousel.bottomAnchor, constant: 2),
            bakeryAtlasDots.heightAnchor.constraint(equalToConstant: 16)
        ])
    }

    private func makeBakeryAtlasIndicatorImage(width: CGFloat, alpha: CGFloat) -> UIImage {
        let size = CGSize(width: width, height: 4)
        let renderer = UIGraphicsImageRenderer(size: size)
        return renderer.image { context in
            UIColor.white.withAlphaComponent(alpha).setFill()
            UIBezierPath(roundedRect: CGRect(origin: .zero, size: size), cornerRadius: 2).fill()
        }
    }

    private func refreshBakeryAtlasDots() {
        let activeImage = makeBakeryAtlasIndicatorImage(width: 18, alpha: 1)
        let inactiveImage = makeBakeryAtlasIndicatorImage(width: 6, alpha: 0.55)
        for page in 0..<bakeryAtlasDots.numberOfPages {
            bakeryAtlasDots.setIndicatorImage(page == bakeryAtlasDots.currentPage ? activeImage : inactiveImage, forPage: page)
        }
    }

    private func buildTastingQuestBand() {
        tastingQuestStrip.translatesAutoresizingMaskIntoConstraints = false
        tastingQuestStrip.isScrollEnabled = false
        donutCaseContent.addSubview(tastingQuestStrip)
        tastingQuestRow.translatesAutoresizingMaskIntoConstraints = false
        tastingQuestRow.axis = .vertical
        tastingQuestRow.spacing = 12
        tastingQuestStrip.addSubview(tastingQuestRow)
        rebuildTastingQuestRow()
        NSLayoutConstraint.activate([
            tastingQuestStrip.topAnchor.constraint(equalTo: donutCaseContent.topAnchor),
            tastingQuestStrip.leadingAnchor.constraint(equalTo: donutCaseContent.leadingAnchor),
            tastingQuestStrip.trailingAnchor.constraint(equalTo: donutCaseContent.trailingAnchor),
            tastingQuestRow.topAnchor.constraint(equalTo: tastingQuestStrip.contentLayoutGuide.topAnchor),
            tastingQuestRow.leadingAnchor.constraint(equalTo: tastingQuestStrip.contentLayoutGuide.leadingAnchor, constant: 12),
            tastingQuestRow.trailingAnchor.constraint(equalTo: tastingQuestStrip.contentLayoutGuide.trailingAnchor, constant: -12),
            tastingQuestRow.bottomAnchor.constraint(equalTo: tastingQuestStrip.contentLayoutGuide.bottomAnchor),
            tastingQuestRow.widthAnchor.constraint(equalTo: tastingQuestStrip.frameLayoutGuide.widthAnchor, constant: -24),
            tastingQuestRow.heightAnchor.constraint(equalTo: tastingQuestStrip.frameLayoutGuide.heightAnchor)
        ])
    }

    private func configureGlazeLoadMoreFooter(_ footer: UIControl, spinner: UIActivityIndicatorView,
                                              label: UILabel, action: Selector) {
        footer.translatesAutoresizingMaskIntoConstraints = false
        footer.backgroundColor = .clear
        footer.addTarget(self, action: action, for: .touchUpInside)
        footer.isAccessibilityElement = true
        footer.accessibilityTraits = .button
        spinner.color = TinGlazePromptStyler.strawberryGlazeTone
        spinner.hidesWhenStopped = true
        label.textColor = TinGlazePromptStyler.mutedTone
        label.font = .systemFont(ofSize: 13, weight: .medium)
        label.textAlignment = .center
        label.numberOfLines = 0
        let row = UIStackView(arrangedSubviews: [spinner, label])
        row.translatesAutoresizingMaskIntoConstraints = false
        row.axis = .horizontal
        row.alignment = .center
        row.spacing = 8
        row.isUserInteractionEnabled = false
        footer.addSubview(row)
        let preferredHeight = footer.heightAnchor.constraint(equalToConstant: 52)
        preferredHeight.priority = UILayoutPriority(249)
        NSLayoutConstraint.activate([
            footer.heightAnchor.constraint(greaterThanOrEqualToConstant: 52),
            preferredHeight,
            row.centerXAnchor.constraint(equalTo: footer.centerXAnchor),
            row.leadingAnchor.constraint(greaterThanOrEqualTo: footer.leadingAnchor, constant: 12),
            row.trailingAnchor.constraint(lessThanOrEqualTo: footer.trailingAnchor, constant: -12),
            row.topAnchor.constraint(equalTo: footer.topAnchor, constant: 12),
            row.bottomAnchor.constraint(equalTo: footer.bottomAnchor, constant: -12)
        ])
    }



    private func buildTastingParlorPanel() {
        tastingParlorPanel.translatesAutoresizingMaskIntoConstraints = false
        tastingParlorPanel.backgroundColor = .clear
        tastingParlorPanel.isHidden = true
        donutCaseContent.addSubview(tastingParlorPanel)

        let title = UIImageView(image: UIImage(named: "wZe6vRvk_xvCoZiIcueQ_Bl^ibv:eG_Zgplma7zbeK_&l9o1gNo1".wevVPastryCrumbBloomRestored))
        title.translatesAutoresizingMaskIntoConstraints = false
        title.contentMode = .scaleAspectFit

        let profileButton = UIButton(type: .custom)
        profileButton.translatesAutoresizingMaskIntoConstraints = false
        profileButton.setImage(UIImage(named: "wweMvjvd_$tLoZpw_7sep=r!itnLk2l^ej_uiknSbVo~xq_/eBnatEr;y6".wevVPastryCrumbBloomRestored), for: .normal)
        profileButton.imageView?.contentMode = .scaleAspectFit
        profileButton.addTarget(self, action: #selector(openGlazeNoticeList), for: .touchUpInside)

        tastingParlorHotScroll.translatesAutoresizingMaskIntoConstraints = false
        tastingParlorHotScroll.showsHorizontalScrollIndicator = false
        tastingParlorHotScroll.alwaysBounceHorizontal = true
        tastingParlorHotScroll.isDirectionalLockEnabled = true
        tastingParlorHotScroll.delegate = self
        tastingParlorHotRow.translatesAutoresizingMaskIntoConstraints = false
        tastingParlorHotRow.axis = .horizontal
        tastingParlorHotRow.spacing = 10
        tastingParlorHotScroll.addSubview(tastingParlorHotRow)

        configureTastingParlorShelfButton(
            tastingParlorFollowButton,
            title: "Fwo=l:l&ovwe".wevVPastryCrumbBloomRestored,
            shelf: .cherryCenter,
            action: #selector(selectTastingParlorFollow)
        )
        configureTastingParlorShelfButton(
            tastingParlorRecommendButton,
            title: "RNeucXoJmpmoe&n!d=".wevVPastryCrumbBloomRestored,
            shelf: .apricotCompote,
            action: #selector(selectTastingParlorRecommend)
        )
        configureTastingParlorShelfButton(
            honeyCrullerCruller,
            title: "RDeacZeKnetP".wevVPastryCrumbBloomRestored,
            shelf: .localPreviewGallery,
            action: #selector(openBakeryShelf)
        )
        tastingParlorSelectionBar.translatesAutoresizingMaskIntoConstraints = false
        tastingParlorSelectionBar.backgroundColor = .white
        tastingParlorSelectionBar.layer.cornerRadius = 2

        tastingParlorOwnerScroll.translatesAutoresizingMaskIntoConstraints = false
        tastingParlorOwnerScroll.showsHorizontalScrollIndicator = false
        tastingParlorOwnerScroll.alwaysBounceHorizontal = true
        tastingParlorOwnerScroll.isDirectionalLockEnabled = true
        tastingParlorOwnerRow.translatesAutoresizingMaskIntoConstraints = false
        tastingParlorOwnerRow.axis = .horizontal
        tastingParlorOwnerRow.spacing = 18
        tastingParlorOwnerScroll.addSubview(tastingParlorOwnerRow)

        tastingParlorRoomPager.translatesAutoresizingMaskIntoConstraints = false
        tastingParlorRoomPager.isPagingEnabled = true
        tastingParlorRoomPager.showsHorizontalScrollIndicator = false
        tastingParlorRoomPager.alwaysBounceHorizontal = true
        tastingParlorRoomPager.isDirectionalLockEnabled = true
        tastingParlorRoomPager.delegate = self
        tastingParlorRoomPages.translatesAutoresizingMaskIntoConstraints = false
        tastingParlorRoomPages.axis = .horizontal
        tastingParlorRoomPages.spacing = 0
        tastingParlorRoomPager.addSubview(tastingParlorRoomPages)

        let followPage = UIView()
        let recommendPage = UIView()
        let bakeryWindowAtelier = UIView()
        [recommendPage, followPage, bakeryWindowAtelier].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            tastingParlorRoomPages.addArrangedSubview($0)
            $0.widthAnchor.constraint(equalTo: tastingParlorRoomPager.frameLayoutGuide.widthAnchor).isActive = true
            $0.heightAnchor.constraint(equalTo: tastingParlorRoomPager.frameLayoutGuide.heightAnchor).isActive = true
        }

        tastingParlorFollowRoomStack.translatesAutoresizingMaskIntoConstraints = false
        tastingParlorFollowRoomStack.axis = .vertical
        tastingParlorFollowRoomStack.spacing = 14
        tastingParlorRoomStack.translatesAutoresizingMaskIntoConstraints = false
        tastingParlorRoomStack.axis = .vertical
        tastingParlorRoomStack.spacing = 14
        frostingDetailFrame.translatesAutoresizingMaskIntoConstraints = false
        frostingDetailFrame.axis = .vertical
        frostingDetailFrame.spacing = 14
        for stack in [tastingParlorFollowRoomStack, tastingParlorRoomStack, frostingDetailFrame] {
            let emptyHeight = stack.heightAnchor.constraint(equalToConstant: 0)
            emptyHeight.priority = UILayoutPriority(249)
            emptyHeight.isActive = true
        }
        followPage.addSubview(tastingParlorFollowRoomStack)
        recommendPage.addSubview(tastingParlorRoomStack)
        bakeryWindowAtelier.addSubview(frostingDetailFrame)

        configureGlazeStatusLabel(tastingParlorStatusLabel, text: "L=oOa0d6iwn|go GrYo+oBmYsm…j".wevVPastryCrumbBloomRestored)
        tastingParlorStatusLabel.textColor = TinGlazePromptStyler.mutedTone
        configureGlazeLoadMoreFooter(voiceLoadMoreFooter, spinner: voiceLoadMoreSpinner,
                                     label: voiceLoadMoreLabel,
                                     action: #selector(loadMoreVoiceRooms))

        [title, profileButton, tastingParlorHotScroll, tastingParlorFollowButton,
         tastingParlorRecommendButton, honeyCrullerCruller, tastingParlorSelectionBar].forEach {
            voicePinnedHeader.addSubview($0)
        }
        [tastingParlorOwnerScroll, tastingParlorRoomPager, tastingParlorStatusLabel, voiceLoadMoreFooter].forEach {
            tastingParlorPanel.addSubview($0)
        }

        tastingParlorRoomPagerHeightConstraint = tastingParlorRoomPager.heightAnchor.constraint(equalToConstant: 400)
        tastingParlorSelectionCenterConstraint = tastingParlorSelectionBar.centerXAnchor.constraint(
            equalTo: tastingParlorRecommendButton.centerXAnchor
        )

        NSLayoutConstraint.activate([
            tastingParlorPanel.topAnchor.constraint(equalTo: donutCaseContent.topAnchor),
            tastingParlorPanel.leadingAnchor.constraint(equalTo: donutCaseContent.leadingAnchor),
            tastingParlorPanel.trailingAnchor.constraint(equalTo: donutCaseContent.trailingAnchor),
            title.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
            title.leadingAnchor.constraint(equalTo: voicePinnedHeader.leadingAnchor, constant: 15),
            title.widthAnchor.constraint(equalToConstant: 86),
            title.heightAnchor.constraint(equalToConstant: 30),
            profileButton.centerYAnchor.constraint(equalTo: title.centerYAnchor),
            profileButton.trailingAnchor.constraint(equalTo: voicePinnedHeader.trailingAnchor, constant: -15),
            profileButton.widthAnchor.constraint(equalToConstant: 30),
            profileButton.heightAnchor.constraint(equalTo: profileButton.widthAnchor),
            tastingParlorHotScroll.topAnchor.constraint(equalTo: title.bottomAnchor, constant: 22),
            tastingParlorHotScroll.leadingAnchor.constraint(equalTo: voicePinnedHeader.leadingAnchor),
            tastingParlorHotScroll.trailingAnchor.constraint(equalTo: voicePinnedHeader.trailingAnchor),
            tastingParlorHotScroll.heightAnchor.constraint(equalToConstant: 52),
            tastingParlorHotRow.topAnchor.constraint(equalTo: tastingParlorHotScroll.contentLayoutGuide.topAnchor),
            tastingParlorHotRow.leadingAnchor.constraint(equalTo: tastingParlorHotScroll.contentLayoutGuide.leadingAnchor, constant: 15),
            tastingParlorHotRow.trailingAnchor.constraint(equalTo: tastingParlorHotScroll.contentLayoutGuide.trailingAnchor, constant: -15),
            tastingParlorHotRow.bottomAnchor.constraint(equalTo: tastingParlorHotScroll.contentLayoutGuide.bottomAnchor),
            tastingParlorHotRow.heightAnchor.constraint(equalTo: tastingParlorHotScroll.frameLayoutGuide.heightAnchor),
            tastingParlorRecommendButton.topAnchor.constraint(equalTo: tastingParlorHotScroll.bottomAnchor, constant: 18),
            tastingParlorRecommendButton.leadingAnchor.constraint(equalTo: voicePinnedHeader.leadingAnchor, constant: 15),
            tastingParlorRecommendButton.widthAnchor.constraint(equalToConstant: 112),
            tastingParlorRecommendButton.heightAnchor.constraint(equalToConstant: 32),
            tastingParlorFollowButton.centerYAnchor.constraint(equalTo: tastingParlorRecommendButton.centerYAnchor),
            tastingParlorFollowButton.leadingAnchor.constraint(equalTo: tastingParlorRecommendButton.trailingAnchor, constant: 12),
            tastingParlorFollowButton.widthAnchor.constraint(equalToConstant: 58),
            tastingParlorFollowButton.heightAnchor.constraint(equalToConstant: 32),
            honeyCrullerCruller.centerYAnchor.constraint(equalTo: tastingParlorRecommendButton.centerYAnchor),
            honeyCrullerCruller.leadingAnchor.constraint(equalTo: tastingParlorFollowButton.trailingAnchor, constant: 12),
            honeyCrullerCruller.widthAnchor.constraint(equalToConstant: 64),
            honeyCrullerCruller.heightAnchor.constraint(equalToConstant: 32),
            honeyCrullerCruller.trailingAnchor.constraint(lessThanOrEqualTo: voicePinnedHeader.trailingAnchor, constant: -15),
            tastingParlorSelectionBar.topAnchor.constraint(equalTo: tastingParlorRecommendButton.bottomAnchor, constant: 2),
            tastingParlorSelectionBar.widthAnchor.constraint(equalToConstant: 22),
            tastingParlorSelectionBar.heightAnchor.constraint(equalToConstant: 4),
            tastingParlorSelectionCenterConstraint!,
            voicePinnedHeader.bottomAnchor.constraint(equalTo: tastingParlorSelectionBar.bottomAnchor, constant: 18),
            tastingParlorOwnerScroll.topAnchor.constraint(equalTo: tastingParlorPanel.topAnchor),
            tastingParlorOwnerScroll.leadingAnchor.constraint(equalTo: tastingParlorPanel.leadingAnchor),
            tastingParlorOwnerScroll.trailingAnchor.constraint(equalTo: tastingParlorPanel.trailingAnchor),
            tastingParlorOwnerScroll.heightAnchor.constraint(equalToConstant: 78),
            tastingParlorOwnerRow.topAnchor.constraint(equalTo: tastingParlorOwnerScroll.contentLayoutGuide.topAnchor),
            tastingParlorOwnerRow.leadingAnchor.constraint(equalTo: tastingParlorOwnerScroll.contentLayoutGuide.leadingAnchor, constant: 15),
            tastingParlorOwnerRow.trailingAnchor.constraint(equalTo: tastingParlorOwnerScroll.contentLayoutGuide.trailingAnchor, constant: -15),
            tastingParlorOwnerRow.bottomAnchor.constraint(equalTo: tastingParlorOwnerScroll.contentLayoutGuide.bottomAnchor),
            tastingParlorOwnerRow.heightAnchor.constraint(equalTo: tastingParlorOwnerScroll.frameLayoutGuide.heightAnchor),
            tastingParlorRoomPager.topAnchor.constraint(equalTo: tastingParlorOwnerScroll.bottomAnchor, constant: 18),
            tastingParlorRoomPager.leadingAnchor.constraint(equalTo: tastingParlorPanel.leadingAnchor),
            tastingParlorRoomPager.trailingAnchor.constraint(equalTo: tastingParlorPanel.trailingAnchor),
            tastingParlorRoomPagerHeightConstraint!,
            voiceLoadMoreFooter.topAnchor.constraint(equalTo: tastingParlorRoomPager.bottomAnchor, constant: 14),
            voiceLoadMoreFooter.leadingAnchor.constraint(equalTo: tastingParlorPanel.leadingAnchor, constant: 15),
            voiceLoadMoreFooter.trailingAnchor.constraint(equalTo: tastingParlorPanel.trailingAnchor, constant: -15),
            voiceLoadMoreFooter.bottomAnchor.constraint(equalTo: tastingParlorPanel.bottomAnchor),
            tastingParlorRoomPages.topAnchor.constraint(equalTo: tastingParlorRoomPager.contentLayoutGuide.topAnchor),
            tastingParlorRoomPages.leadingAnchor.constraint(equalTo: tastingParlorRoomPager.contentLayoutGuide.leadingAnchor),
            tastingParlorRoomPages.trailingAnchor.constraint(equalTo: tastingParlorRoomPager.contentLayoutGuide.trailingAnchor),
            tastingParlorRoomPages.bottomAnchor.constraint(equalTo: tastingParlorRoomPager.contentLayoutGuide.bottomAnchor),
            tastingParlorRoomPages.heightAnchor.constraint(equalTo: tastingParlorRoomPager.frameLayoutGuide.heightAnchor),
            tastingParlorFollowRoomStack.topAnchor.constraint(equalTo: followPage.topAnchor),
            tastingParlorFollowRoomStack.leadingAnchor.constraint(equalTo: followPage.leadingAnchor, constant: 15),
            tastingParlorFollowRoomStack.trailingAnchor.constraint(equalTo: followPage.trailingAnchor, constant: -15),
            tastingParlorRoomStack.topAnchor.constraint(equalTo: recommendPage.topAnchor),
            tastingParlorRoomStack.leadingAnchor.constraint(equalTo: recommendPage.leadingAnchor, constant: 15),
            tastingParlorRoomStack.trailingAnchor.constraint(equalTo: recommendPage.trailingAnchor, constant: -15),
            frostingDetailFrame.topAnchor.constraint(equalTo: bakeryWindowAtelier.topAnchor),
            frostingDetailFrame.leadingAnchor.constraint(equalTo: bakeryWindowAtelier.leadingAnchor, constant: 15),
            frostingDetailFrame.trailingAnchor.constraint(equalTo: bakeryWindowAtelier.trailingAnchor, constant: -15),
            tastingParlorStatusLabel.topAnchor.constraint(equalTo: tastingParlorRoomPager.topAnchor, constant: 28),
            tastingParlorStatusLabel.leadingAnchor.constraint(equalTo: tastingParlorPanel.leadingAnchor, constant: 28),
            tastingParlorStatusLabel.trailingAnchor.constraint(equalTo: tastingParlorPanel.trailingAnchor, constant: -28),
            tastingParlorStatusLabel.heightAnchor.constraint(greaterThanOrEqualToConstant: 120)
        ])
        updateTastingParlorShelf(.apricotCompote, animated: false, movesPager: false)
    }

    private func configureTastingParlorShelfButton(
        _ button: UIButton,
        title: String,
        shelf: mascarponeFilling,
        action: Selector
    ) {
        button.translatesAutoresizingMaskIntoConstraints = false
        button.tag = shelf.rawValue
        button.setTitle(title, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.contentHorizontalAlignment = .leading
        button.addTarget(self, action: action, for: .touchUpInside)
    }

    @objc private func selectTastingParlorFollow() {
        updateTastingParlorShelf(.cherryCenter, animated: true, movesPager: true)
    }

    @objc private func selectTastingParlorRecommend() {
        updateTastingParlorShelf(.apricotCompote, animated: true, movesPager: true)
    }

    @objc private func openBakeryShelf() {
        updateTastingParlorShelf(.localPreviewGallery, animated: true, movesPager: true)
    }

    private func updateTastingParlorShelf(
        _ shelf: mascarponeFilling,
        animated: Bool,
        movesPager: Bool
    ) {
        guard shelf == .apricotCompote || donutJournalStore.isTasterReady else {
            if tastingParlorRoomPager.bounds.width > 0 { tastingParlorRoomPager.setContentOffset(CGPoint(x: CGFloat(tastingParlorShelf.rawValue) * tastingParlorRoomPager.bounds.width, y: 0), animated: false) }
            presentProtectedGate()
            return
        }
        view.layoutIfNeeded()
        let changedShelf = tastingParlorShelf != shelf
        if changedShelf, activeDonutParlorSection == .tastingParlor {
            voicePaginations[tastingParlorShelf]?.nextOffset = CGPoint(x: 0, y: max(0, pastryTrailScroll.contentOffset.y))
        }
        tastingParlorShelf = shelf
        tastingParlorFollowButton.titleLabel?.font = .systemFont(
            ofSize: shelf == .cherryCenter ? 18 : 16,
            weight: shelf == .cherryCenter ? .bold : .regular
        )
        tastingParlorRecommendButton.titleLabel?.font = .systemFont(
            ofSize: shelf == .apricotCompote ? 18 : 16,
            weight: shelf == .apricotCompote ? .bold : .regular
        )
        honeyCrullerCruller.titleLabel?.font = .systemFont(
            ofSize: shelf == .localPreviewGallery ? 18 : 16,
            weight: shelf == .localPreviewGallery ? .bold : .regular
        )
        honeyCrullerCruller.alpha = shelf == .localPreviewGallery ? 1 : 0.88
        tastingParlorFollowButton.alpha = shelf == .cherryCenter ? 1 : 0.88
        tastingParlorRecommendButton.alpha = shelf == .apricotCompote ? 1 : 0.88

        tastingParlorSelectionCenterConstraint?.isActive = false
        let selectionAnchor = shelf == .apricotCompote
            ? tastingParlorRecommendButton.centerXAnchor
            : (shelf == .cherryCenter ? tastingParlorFollowButton.centerXAnchor : honeyCrullerCruller.centerXAnchor)
        tastingParlorSelectionCenterConstraint = tastingParlorSelectionBar.centerXAnchor.constraint(equalTo: selectionAnchor)
        tastingParlorSelectionCenterConstraint?.isActive = true

        rebuildTastingParlorOwners()
        updateTastingParlorStatus()
        updateVoiceRoomPagerHeight()
        updateVoiceRoomLoadMoreFooter()
        if movesPager, tastingParlorRoomPager.bounds.width > 0 {
            tastingParlorRoomPager.setContentOffset(
                CGPoint(x: CGFloat(shelf.rawValue) * tastingParlorRoomPager.bounds.width, y: 0),
                animated: animated
            )
        }
        let changes = { self.view.layoutIfNeeded() }
        if animated {
            UIView.animate(withDuration: 0.22, animations: changes)
        } else {
            changes()
        }
        if changedShelf, activeDonutParlorSection == .tastingParlor {
            glazeContentRefreshOwner = nil
            UIView.performWithoutAnimation {
                sprinkleRefresh.endRefreshing()
                view.layoutIfNeeded()
                pastryTrailScroll.setContentOffset(voicePaginations[shelf]?.nextOffset ?? .zero, animated: false)
            }
            if voicePaginations[shelf]?.didPlaceTastingParlorRoomPager != true,
               voicePaginations[shelf]?.apricotCenter != true {
                loadGlazeVoiceContent(carnivalGlazeShowcase: shelf, refresh: true)
            }
        }
    }

    private func tastingParlorRooms(for shelf: mascarponeFilling) -> [pearFilling] {
        switch shelf {
        case .cherryCenter:
            return donutJournalStore.isTasterReady ? glazeFollowedVoiceRooms : []
        case .apricotCompote:
            return glazeRecommendedVoiceRooms
        case .localPreviewGallery:
            return donutJournalStore.isTasterReady ? voicePaginations[.localPreviewGallery]?.berryReportAction ?? [] : []
        }
    }

    private func harvestPearAssortment() -> [pearFilling] {
        (voicePaginations[.apricotCompote]?.berryReportAction ?? []).enumerated().sorted {
            if $0.element.coconutFlakeAccent == $1.element.coconutFlakeAccent { return $0.offset < $1.offset }
            return $0.element.coconutFlakeAccent > $1.element.coconutFlakeAccent
        }.map(\.element)
    }

    private func rebuildTastingParlorHotRooms() {
        tastingParlorHotRow.arrangedSubviews.forEach {
            tastingParlorHotRow.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }
        let pagination = voicePaginations[.apricotCompote] ?? honeyLavenderCombination()
        for (index, room) in harvestPearAssortment().enumerated() {
            tastingParlorHotRow.addArrangedSubview(makeTastingParlorHotRoom(room, style: index))
        }
        if pagination.berryReportAction.isEmpty {
            let profileButton = UIButton(type: .system)
            profileButton.titleLabel?.font = .systemFont(ofSize: 12, weight: .medium)
            profileButton.setTitleColor(UIColor(white: 0.75, alpha: 1), for: .normal)
            profileButton.setTitle(pagination.apricotCenter ? "LVo6aKdmiRnEgs 6p2oKpMuSlda1rQ 0rkodoEmXsB…b".wevVPastryCrumbBloomRestored
                : pagination.almondPralineShell ? "CBoSuAlIdc nnqoEtq wlSoDaOdi 4pZofpquGlZa5rf ZrxoRoLmmsE.f VTWalpL ptUo2 areeGtErNy1.G".wevVPastryCrumbBloomRestored : "NcoA 1rfo6oJmYst ryAektE".wevVPastryCrumbBloomRestored, for: .normal)
            profileButton.isEnabled = !pagination.apricotCenter && pagination.almondPralineShell
            profileButton.addAction(UIAction { [weak self] _ in
                guard let self else { return }
                self.loadGlazeVoiceContent(carnivalGlazeShowcase: .apricotCompote, refresh: true)
            }, for: .touchUpInside)
            tastingParlorHotRow.addArrangedSubview(profileButton)
        } else if pagination.apricotCenter {
            let loadingSpinner = UIActivityIndicatorView(style: .medium)
            loadingSpinner.color = UIColor(red: 1, green: 0.29, blue: 0.66, alpha: 1)
            loadingSpinner.widthAnchor.constraint(equalToConstant: 32).isActive = true
            loadingSpinner.startAnimating()
            tastingParlorHotRow.addArrangedSubview(loadingSpinner)
        } else if pagination.almondPralineShell {
            let profileButton = UIButton(type: .system)
            profileButton.setTitle("R$eztor~yA".wevVPastryCrumbBloomRestored, for: .normal)
            profileButton.setTitleColor(.white, for: .normal)
            profileButton.addAction(UIAction { [weak self] _ in
                guard let self else { return }
                self.loadGlazeVoiceContent(carnivalGlazeShowcase: .apricotCompote, refresh: pagination.animated)
            }, for: .touchUpInside)
            tastingParlorHotRow.addArrangedSubview(profileButton)
        }
    }

    private func makeTastingParlorHotRoom(_ room: pearFilling, style: Int) -> UIControl {
        let palettes: [[UIColor]] = [
            [UIColor(red: 0.98, green: 0.54, blue: 0.26, alpha: 1), UIColor(red: 0.99, green: 0.91, blue: 0.43, alpha: 1)],
            [UIColor(red: 0.85, green: 0.03, blue: 0.50, alpha: 1), UIColor(red: 0.99, green: 0.26, blue: 0.70, alpha: 1)],
            [UIColor(red: 0.29, green: 0.59, blue: 0.93, alpha: 1), UIColor(red: 0.39, green: 0.88, blue: 0.96, alpha: 1)],
            [UIColor(red: 0.31, green: 0.32, blue: 0.91, alpha: 1), UIColor(red: 0.48, green: 0.62, blue: 0.99, alpha: 1)]
        ]
        let card = WevVGlazepillowyCrumb(chewyCrust: palettes[style % palettes.count])
        card.translatesAutoresizingMaskIntoConstraints = false
        card.accessibilityIdentifier = "\("v9oTi,c0ez:K".wevVPastryCrumbBloomRestored)\(room.passionfruitMousse)"
        card.isAccessibilityElement = true
        card.accessibilityLabel = "\(room.limeJam)\(",H J".wevVPastryCrumbBloomRestored)\(room.glazeAudienceText)"
        card.accessibilityTraits = .button
        card.layer.cornerRadius = 9
        card.clipsToBounds = true
        card.addTarget(self, action: #selector(openGlazeRoom(_:)), for: .touchUpInside)

        let title = UILabel()
        title.translatesAutoresizingMaskIntoConstraints = false
        title.text = room.limeJam
        title.textColor = .white
        title.font = .systemFont(ofSize: 14, weight: .medium)
        title.adjustsFontSizeToFitWidth = true
        title.minimumScaleFactor = 0.72
        card.addSubview(title)

        let avatar = makeTastingParlorAvatar(url: room.pearCenter ?? room.appleCompote, diameter: 21)
        card.addSubview(avatar)

        let signal = WevVGlazzestyOrangeEssence(glazeBarHeights: [7, 10, 13])
        signal.translatesAutoresizingMaskIntoConstraints = false
        signal.isUserInteractionEnabled = false
        card.addSubview(signal)
        NSLayoutConstraint.activate([
            signal.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -7),
            signal.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -8),
            signal.widthAnchor.constraint(equalToConstant: 17),
            signal.heightAnchor.constraint(equalToConstant: 14),
            card.widthAnchor.constraint(equalToConstant: 92),
            card.heightAnchor.constraint(equalToConstant: 52),
            title.topAnchor.constraint(equalTo: card.topAnchor, constant: 6),
            title.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 7),
            avatar.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 7),
            avatar.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -5)
        ])
        if style == 0 {
            let ranking = WevVInsetLabel()
            ranking.translatesAutoresizingMaskIntoConstraints = false
            ranking.text = "HKodtk".wevVPastryCrumbBloomRestored
            ranking.setContentCompressionResistancePriority(.required, for: .horizontal)
            ranking.font = UIFont(name: "PBoWp0p%ien@sO-WMvePdbiou@m9".wevVPastryCrumbBloomRestored, size: 11) ?? .systemFont(ofSize: 11, weight: .medium)
            ranking.textColor = .white
            ranking.textAlignment = .left
            ranking.textInsets = UIEdgeInsets(top: 0, left: 11, bottom: 0, right: 11)
            ranking.backgroundColor = UIColor(red: 1, green: 0.58, blue: 0.02, alpha: 1)
            ranking.layer.cornerRadius = 4
            ranking.layer.maskedCorners = [.layerMinXMaxYCorner]
            ranking.clipsToBounds = true
            ranking.isUserInteractionEnabled = false
            card.addSubview(ranking)
            NSLayoutConstraint.activate([
                ranking.topAnchor.constraint(equalTo: card.topAnchor),
                ranking.trailingAnchor.constraint(equalTo: card.trailingAnchor),
                ranking.widthAnchor.constraint(lessThanOrEqualTo: card.widthAnchor, multiplier: 0.54),
                ranking.heightAnchor.constraint(equalToConstant: 24),
                title.trailingAnchor.constraint(equalTo: ranking.leadingAnchor, constant: -4)
            ])
        } else {
            title.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -5).isActive = true
        }
        return card
    }

    private func rebuildTastingParlorOwners() {
        glazeOwnerNameLabels.removeAll()
        tastingParlorOwnerRow.arrangedSubviews.forEach {
            tastingParlorOwnerRow.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }
        var seenOwners = Set<String>()
        let owners = tastingParlorRooms(for: tastingParlorShelf).filter { room in
            let ownerKey: String
            if let hostID = room.yuzuCustard, let userID = Int64(hostID), userID > 0 {
                ownerKey = "\("urs1eDrb:c".wevVPastryCrumbBloomRestored)\(userID)"
            } else {
                ownerKey = "\(room.peachCream)\("|C".wevVPastryCrumbBloomRestored)\(room.pearCenter ?? "".wevVPastryCrumbBloomRestored)"
            }
            return seenOwners.insert(ownerKey).inserted
        }
        let visibleOwners = Array(owners.prefix(8))
        for room in visibleOwners {
            tastingParlorOwnerRow.addArrangedSubview(makeTastingParlorOwner(room))
        }
        loadTastingParlorOwnerNames(visibleOwners)
    }

    private func makeTastingParlorOwner(_ room: pearFilling) -> UIView {
        let owner = UIControl()
        owner.translatesAutoresizingMaskIntoConstraints = false
        let userID = room.yuzuCustard.flatMap(Int64.init).flatMap { $0 > 0 ? $0 : nil }
        let displayName = userID.flatMap { glazeOwnerNames[$0] } ?? room.peachCream
        if let userID {
            owner.accessibilityIdentifier = String(userID)
            owner.accessibilityLabel = "\("V:ice:w= &".wevVPastryCrumbBloomRestored)\(displayName)\("\'Ms5 /pyriohfXi#lXeP".wevVPastryCrumbBloomRestored)"
            owner.accessibilityTraits = .button
            owner.addTarget(self, action: #selector(openTastingParlorOwner(_:)), for: .touchUpInside)
        } else {
            owner.isUserInteractionEnabled = false
        }
        let avatar = makeTastingParlorAvatar(
            url: room.pearCenter ?? room.appleCompote,
            diameter: 50
        )
        avatar.layer.borderWidth = 1.5
        avatar.layer.borderColor = UIColor(red: 0.96, green: 0.07, blue: 0.73, alpha: 1).cgColor

        let name = UILabel()
        name.translatesAutoresizingMaskIntoConstraints = false
        name.text = displayName
        name.textColor = .white
        name.font = .systemFont(ofSize: 13, weight: .medium)
        name.textAlignment = .center
        name.lineBreakMode = .byTruncatingTail
        owner.addSubview(avatar)
        owner.addSubview(name)
        if let userID { glazeOwnerNameLabels[userID] = name }

        NSLayoutConstraint.activate([
            owner.widthAnchor.constraint(equalToConstant: 58),
            owner.heightAnchor.constraint(equalToConstant: 78),
            avatar.topAnchor.constraint(equalTo: owner.topAnchor),
            avatar.centerXAnchor.constraint(equalTo: owner.centerXAnchor),
            name.topAnchor.constraint(equalTo: avatar.bottomAnchor, constant: 5),
            name.leadingAnchor.constraint(equalTo: owner.leadingAnchor),
            name.trailingAnchor.constraint(equalTo: owner.trailingAnchor),
            name.bottomAnchor.constraint(lessThanOrEqualTo: owner.bottomAnchor)
        ])
        return owner
    }

    private func resetTastingParlorOwnerNames(keepingCachedNames: Bool) {
        glazeOwnerNameRequestID = UUID()
        glazeOwnerNameTasks.values.forEach { $0.cancel() }
        glazeOwnerNameTasks.removeAll()
        glazeOwnerNameAttempts.removeAll()
        if !keepingCachedNames {
            glazeOwnerNames.removeAll()
            glazeOwnerNameLabels.removeAll()
        }
    }

    private func loadTastingParlorOwnerNames(_ rooms: [pearFilling]) {
        let ownerKey = currentGlazeContentOwnerKey(), requestID = glazeOwnerNameRequestID
        guard ownerKey == glazeContentOwnerKey else { return }
        for room in rooms.prefix(8) {
            guard let hostID = room.yuzuCustard, let userID = Int64(hostID), userID > 0,
                  glazeOwnerNameAttempts.insert(userID).inserted else { continue }

            glazeOwnerNameTasks[userID] = Task { [weak self] in
                let displayName = try? await WevVGlazeRosterCell.citrusPeelGarnish.beginGlazeNativeOverlay(cocoaWeekendFestival: userID)
                guard !Task.isCancelled, let self,
                      self.glazeOwnerNameRequestID == requestID,
                      self.currentGlazeContentOwnerKey() == ownerKey else { return }
                self.glazeOwnerNameTasks[userID] = nil
                guard let displayName else { return }
                self.glazeOwnerNames[userID] = displayName
                if let label = self.glazeOwnerNameLabels[userID] {
                    label.text = displayName
                    label.superview?.accessibilityLabel = "\("VtiDeow! o".wevVPastryCrumbBloomRestored)\(displayName)\("\'usL %pPrpoHfziFl4eP".wevVPastryCrumbBloomRestored)"
                }
            }
        }
    }

    private func makeTastingParlorAvatar(url: String?, diameter: CGFloat) -> UIImageView {
        let avatar = UIImageView()
        avatar.translatesAutoresizingMaskIntoConstraints = false
        avatar.isUserInteractionEnabled = false
        avatar.contentMode = .scaleAspectFill
        avatar.clipsToBounds = true
        avatar.layer.cornerRadius = diameter / 2
        avatar.layer.borderWidth = 1
        avatar.layer.borderColor = UIColor.white.cgColor
        NSLayoutConstraint.activate([
            avatar.widthAnchor.constraint(equalToConstant: diameter),
            avatar.heightAnchor.constraint(equalToConstant: diameter)
        ])
        setGlazeRemoteImage(url, on: avatar)
        return avatar
    }

    @objc private func openTastingParlorOwner(_ sender: UIControl) {
        guard let hostID = sender.accessibilityIdentifier,
              let userID = Int64(hostID),
              userID > 0 else { return }
        let room = glazeRoomItems.first { $0.glazeHostID == String(userID) }
        GDonutdenCrumbCenterler.floralRoseHarmony(
            .buildWevvTasterScrollLayer(makeLargeFlavorNote: String(userID), dialReportSuggestion: room?.glazeIMAccount),
            firstBiteJournal: self,
            flavorScoutline: { [weak self] in
                self?.refreshDonutDiaryPanel()
            }
        )
    }

    @objc private func openTastingJournalAuthor(_ sender: UIControl) {
        guard let identifier = sender.accessibilityIdentifier,
              let userID = Int64(identifier), userID > 0 else { return }
        GDonutdenCrumbCenterler.floralRoseHarmony(
            .buildWevvTasterScrollLayer(makeLargeFlavorNote: String(userID), dialReportSuggestion: nil),
            firstBiteJournal: self,
            flavorScoutline: { [weak self] in
                self?.refreshDonutDiaryPanel()
            }
        )
    }

    private func updateTastingParlorStatus() {
        let rooms = tastingParlorRooms(for: tastingParlorShelf)
        let pagination = voicePaginations[tastingParlorShelf] ?? honeyLavenderCombination()
        tastingParlorStatusLabel.isHidden = !rooms.isEmpty
        if pagination.apricotCenter {
            tastingParlorStatusLabel.text = "L@oOaOd~iLnJg$ arMoko!mIs|…b".wevVPastryCrumbBloomRestored
        } else if pagination.almondPralineShell {
            tastingParlorStatusLabel.text = pagination.glazePendingError ?? "RSoeo@m6s# Ec#o5uQlgda ,nko4tJ #b5e2 JlWonaydIe:dU.~ |PduElSl^ 8d|ovwXn/ XtxoR zrue%tCrIyw.p".wevVPastryCrumbBloomRestored
        } else {
            if tastingParlorShelf == .localPreviewGallery {
                tastingParlorStatusLabel.text = "NTog HrJeOcBe2nFtklwy1 VvMiYskistVecdq Qr6ovoEmAsK.C sEXxepFl3oJrsee LRDeecYocmkmmeMnJdp 7tyo2 rfTipnEdD VoSnleS.W".wevVPastryCrumbBloomRestored
                return
            }
            tastingParlorStatusLabel.text = tastingParlorShelf == .cherryCenter
                ? "Nmon PfAotlrlmo=w0epdd HvToEikc:ef wrqoso=mssy !a&rqes ,oIpOeInv areiPgahft9 Qn/oswm.Z".wevVPastryCrumbBloomRestored
                : "NxoJ Mr.e+cko=mSmWeun4d0eyde uvLosi!cUeh 5rjoKo&m:s7 bafr|e0 xoPpQeLnZ ~r@imgZhctt Yneoswg.i".wevVPastryCrumbBloomRestored
        }
    }

    private func configureGlazeStatusLabel(_ label: UILabel, text: String) {
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = text
        label.textColor = TinGlazePromptStyler.mutedTone
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textAlignment = .center
        label.numberOfLines = 0
    }

    private func buildTastingJournalPanel() {
        bakeryAtlasPanel.translatesAutoresizingMaskIntoConstraints = false
        bakeryAtlasPanel.isHidden = true
        bakeryAtlasPanel.backgroundColor = .clear
        donutCaseContent.addSubview(bakeryAtlasPanel)

        let exploredonutWevvButton = makeImageButton(asset: "tdaKs0tDi5nhgwJ;oTuvrXn$a8l!Pma1nRexlu".wevVPastryCrumbBloomRestored, action: #selector(openGlazeNoticeList))
        let noticeButton = makeImageButton(asset: "wOetvBvc_LdJiws&cpoHvhejrj_sn%o^tQi,cNef_|e*n;t,rAyB".wevVPastryCrumbBloomRestored, action: #selector(openGlazeNoticeList))

        configureTastingJournalShelfButton(tastingJournalTrendingButton, title: "T4r*elnwdGiEnvg:".wevVPastryCrumbBloomRestored, shelf: .artisanFrySequence)
        configureTastingJournalShelfButton(tastingJournalFollowButton, title: "FqoRl;l&oYw,".wevVPastryCrumbBloomRestored, shelf: .cherryCenter)
        tastingJournalSelectionBar.translatesAutoresizingMaskIntoConstraints = false
        tastingJournalSelectionBar.backgroundColor = UIColor(red: 255 / 255.0, green: 76 / 255.0, blue: 192 / 255.0, alpha: 1)
        tastingJournalSelectionBar.layer.cornerRadius = 2.5

        tastingJournalMomentPager.translatesAutoresizingMaskIntoConstraints = false
        tastingJournalMomentPager.isPagingEnabled = true
        tastingJournalMomentPager.isScrollEnabled = false
        tastingJournalMomentPager.showsHorizontalScrollIndicator = false
        tastingJournalMomentPager.alwaysBounceHorizontal = true
        tastingJournalMomentPager.delegate = self

        tastingJournalMomentPages.translatesAutoresizingMaskIntoConstraints = false
        tastingJournalMomentPages.axis = .horizontal
        tastingJournalMomentPages.spacing = 0
        tastingJournalMomentPager.addSubview(tastingJournalMomentPages)
        [tastingJournalTrendingMoments, tastingJournalFollowMoments].forEach { page in
            page.translatesAutoresizingMaskIntoConstraints = false
            tastingJournalMomentPages.addArrangedSubview(page)
            page.widthAnchor.constraint(equalTo: tastingJournalMomentPager.frameLayoutGuide.widthAnchor).isActive = true
        }

        let newPostTitle = UILabel()
        newPostTitle.translatesAutoresizingMaskIntoConstraints = false
        newPostTitle.text = "Nae5w# OPwosslt5".wevVPastryCrumbBloomRestored
        newPostTitle.textColor = UIColor(red: 255 / 255.0, green: 248 / 255.0, blue: 255 / 255.0, alpha: 1)
        newPostTitle.font = .systemFont(ofSize: 16, weight: .semibold)

        donutSnapshotStack.translatesAutoresizingMaskIntoConstraints = false
        donutSnapshotStack.axis = .vertical
        donutSnapshotStack.spacing = 10

        configureGlazeStatusLabel(tastingJournalStatusLabel, text: "".wevVPastryCrumbBloomRestored)
        tastingJournalStatusLabel.isHidden = true
        configureGlazeLoadMoreFooter(loadingCard, spinner: loadingSpinner, label: loadingLabel,
                                     action: #selector(loadGlazeMomentContent))

        journalPinnedHeader.addSubview(exploredonutWevvButton)
        journalPinnedHeader.addSubview(noticeButton)
        journalPinnedHeader.addSubview(tastingJournalTrendingButton)
        journalPinnedHeader.addSubview(tastingJournalFollowButton)
        journalPinnedHeader.addSubview(tastingJournalSelectionBar)
        tastingJournalTrendingButton.isHidden = true
        tastingJournalFollowButton.isHidden = true
        tastingJournalSelectionBar.isHidden = true
        bakeryAtlasPanel.addSubview(tastingJournalMomentPager)
        bakeryAtlasPanel.addSubview(newPostTitle)
        bakeryAtlasPanel.addSubview(donutSnapshotStack)
        bakeryAtlasPanel.addSubview(tastingJournalStatusLabel)
        bakeryAtlasPanel.addSubview(loadingCard)
        frostingDiaryPanels.append(bakeryAtlasPanel)

        NSLayoutConstraint.activate([
            bakeryAtlasPanel.topAnchor.constraint(equalTo: bakeryAtlasCarousel.bottomAnchor, constant: 12),
            bakeryAtlasPanel.leadingAnchor.constraint(equalTo: donutCaseContent.leadingAnchor),
            bakeryAtlasPanel.trailingAnchor.constraint(equalTo: donutCaseContent.trailingAnchor),
            exploredonutWevvButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
            exploredonutWevvButton.leadingAnchor.constraint(equalTo: journalPinnedHeader.leadingAnchor, constant: 25),
            exploredonutWevvButton.widthAnchor.constraint(equalToConstant: 126),
            exploredonutWevvButton.heightAnchor.constraint(equalToConstant: 30),
            noticeButton.centerYAnchor.constraint(equalTo: exploredonutWevvButton.centerYAnchor),
            noticeButton.trailingAnchor.constraint(equalTo: journalPinnedHeader.trailingAnchor, constant: -16),
            noticeButton.widthAnchor.constraint(equalToConstant: 44),
            noticeButton.heightAnchor.constraint(equalToConstant: 44),
            tastingJournalTrendingButton.topAnchor.constraint(equalTo: exploredonutWevvButton.bottomAnchor, constant: 25),
            tastingJournalTrendingButton.leadingAnchor.constraint(equalTo: journalPinnedHeader.leadingAnchor, constant: 15),
            tastingJournalTrendingButton.heightAnchor.constraint(equalToConstant: 30),
            tastingJournalFollowButton.centerYAnchor.constraint(equalTo: tastingJournalTrendingButton.centerYAnchor),
            tastingJournalFollowButton.leadingAnchor.constraint(equalTo: tastingJournalTrendingButton.trailingAnchor, constant: 18),
            tastingJournalFollowButton.heightAnchor.constraint(equalToConstant: 30),
            tastingJournalSelectionBar.topAnchor.constraint(equalTo: tastingJournalTrendingButton.bottomAnchor, constant: 5),
            tastingJournalSelectionBar.widthAnchor.constraint(equalToConstant: 18),
            tastingJournalSelectionBar.heightAnchor.constraint(equalToConstant: 5),
            journalPinnedHeader.bottomAnchor.constraint(equalTo: exploredonutWevvButton.bottomAnchor, constant: 18),
            tastingJournalMomentPager.topAnchor.constraint(equalTo: bakeryAtlasPanel.topAnchor),
            tastingJournalMomentPager.leadingAnchor.constraint(equalTo: bakeryAtlasPanel.leadingAnchor, constant: 12),
            tastingJournalMomentPager.trailingAnchor.constraint(equalTo: bakeryAtlasPanel.trailingAnchor, constant: -12),
            tastingJournalMomentPager.heightAnchor.constraint(equalTo: tastingJournalMomentPager.widthAnchor, multiplier: 388.0 / 351.0),
            tastingJournalMomentPages.topAnchor.constraint(equalTo: tastingJournalMomentPager.contentLayoutGuide.topAnchor),
            tastingJournalMomentPages.leadingAnchor.constraint(equalTo: tastingJournalMomentPager.contentLayoutGuide.leadingAnchor),
            tastingJournalMomentPages.trailingAnchor.constraint(equalTo: tastingJournalMomentPager.contentLayoutGuide.trailingAnchor),
            tastingJournalMomentPages.bottomAnchor.constraint(equalTo: tastingJournalMomentPager.contentLayoutGuide.bottomAnchor),
            tastingJournalMomentPages.heightAnchor.constraint(equalTo: tastingJournalMomentPager.frameLayoutGuide.heightAnchor),
            newPostTitle.topAnchor.constraint(equalTo: tastingJournalMomentPager.bottomAnchor, constant: 22),
            newPostTitle.leadingAnchor.constraint(equalTo: bakeryAtlasPanel.leadingAnchor, constant: 15),
            donutSnapshotStack.topAnchor.constraint(equalTo: newPostTitle.bottomAnchor, constant: 16),
            donutSnapshotStack.leadingAnchor.constraint(equalTo: bakeryAtlasPanel.leadingAnchor, constant: 12),
            donutSnapshotStack.trailingAnchor.constraint(equalTo: bakeryAtlasPanel.trailingAnchor, constant: -12),
            donutSnapshotStack.heightAnchor.constraint(greaterThanOrEqualToConstant: 120),
            loadingCard.topAnchor.constraint(equalTo: donutSnapshotStack.bottomAnchor, constant: 10),
            loadingCard.leadingAnchor.constraint(equalTo: bakeryAtlasPanel.leadingAnchor, constant: 12),
            loadingCard.trailingAnchor.constraint(equalTo: bakeryAtlasPanel.trailingAnchor, constant: -12),
            loadingCard.bottomAnchor.constraint(equalTo: bakeryAtlasPanel.bottomAnchor),
            tastingJournalStatusLabel.topAnchor.constraint(equalTo: newPostTitle.bottomAnchor, constant: 24),
            tastingJournalStatusLabel.leadingAnchor.constraint(equalTo: bakeryAtlasPanel.leadingAnchor, constant: 28),
            tastingJournalStatusLabel.trailingAnchor.constraint(equalTo: bakeryAtlasPanel.trailingAnchor, constant: -28),
            tastingJournalStatusLabel.heightAnchor.constraint(greaterThanOrEqualToConstant: 120)
        ])
        tastingJournalSelectionCenterConstraint = tastingJournalSelectionBar.centerXAnchor.constraint(equalTo: tastingJournalTrendingButton.centerXAnchor)
        tastingJournalSelectionCenterConstraint?.isActive = true
        rebuildTastingJournalMomentPages()
        updateTastingJournalShelf(.artisanFrySequence, animated: false, movesPager: false)
    }

    private func buildDonutParlorTabBar() {
        donutParlorTabBack.translatesAutoresizingMaskIntoConstraints = false
        donutParlorTabBack.backgroundColor = UIColor(red: 0.15, green: 0.09, blue: 0.29, alpha: 1)
        donutParlorTabBack.layer.cornerRadius = 30
        donutParlorTabBack.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        view.addSubview(donutParlorTabBack)

        let donutRow = UIStackView(arrangedSubviews: [
            makeTabButton(section: .tastingJournal, asset: "w*e4vZvF_0tMaGb3_|hmodm8en_*gSl9a%zye%_Sauc,tiiFviex".wevVPastryCrumbBloomRestored),
            makeTabButton(section: .tastingParlor, asset: "wOe5vUv;_*tia@b|_pl%i2vseZ_Ds9pQr#iTnBkIlweG_vi&d#lueE".wevVPastryCrumbBloomRestored),
            makeTabButton(section: .donutCounter, asset: "wAe*vEv._MtvaXbe_8d#issncmo3v~eMry_usLpDrjijnnkOlZeP_ui+d4lIel".wevVPastryCrumbBloomRestored),
            makeTabButton(section: .cinnamonSugarFinish, asset: "tMamsNtEikn1g1Q3upeEsftJStt7rBi/p7".wevVPastryCrumbBloomRestored),
            makeTabButton(section: .zestyOrangeHarmony, asset: "wIe|vhv~_JtwalbC_sp=ruolfSiUlVeD_HdGosn5ultZ_*i4drlae@".wevVPastryCrumbBloomRestored)
        ])
        donutRow.translatesAutoresizingMaskIntoConstraints = false
        donutRow.axis = .horizontal
        donutRow.distribution = .fillEqually
        donutParlorTabBack.addSubview(donutRow)

        NSLayoutConstraint.activate([
            donutParlorTabBack.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            donutParlorTabBack.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            donutParlorTabBack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -54),
            donutParlorTabBack.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            donutRow.topAnchor.constraint(equalTo: donutParlorTabBack.topAnchor, constant: 8),
            donutRow.leadingAnchor.constraint(equalTo: donutParlorTabBack.leadingAnchor, constant: 23),
            donutRow.trailingAnchor.constraint(equalTo: donutParlorTabBack.trailingAnchor, constant: -22),
            donutRow.heightAnchor.constraint(equalToConstant: 54)
        ])
    }

    private func buildFlavorNoteEntryButton() {
        flavorNoteEntryButton.translatesAutoresizingMaskIntoConstraints = false
        flavorNoteEntryButton.setImage(UIImage(named: "wUe6vSvX_GdMiJsFcMo5vPeyr=_Op9oZsJtY_mfur5o6sqtCiDn^g/_jednyt^rvyN".wevVPastryCrumbBloomRestored), for: .normal)
        flavorNoteEntryButton.imageView?.contentMode = .scaleAspectFit
        flavorNoteEntryButton.addTarget(self, action: #selector(openFlavorNoteComposer), for: .touchUpInside)
        flavorNoteEntryButton.isHidden = true
        view.addSubview(flavorNoteEntryButton)

        NSLayoutConstraint.activate([
            flavorNoteEntryButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -27),
            flavorNoteEntryButton.bottomAnchor.constraint(equalTo: donutParlorTabBack.topAnchor, constant: -54),
            flavorNoteEntryButton.widthAnchor.constraint(equalToConstant: 62),
            flavorNoteEntryButton.heightAnchor.constraint(equalToConstant: 62)
        ])
    }

    private func buildDonutParlorFoot() {
        donutParlorFoot.translatesAutoresizingMaskIntoConstraints = false
        donutParlorFoot.isHidden = true
        donutCaseContent.addSubview(donutParlorFoot)

        NSLayoutConstraint.activate([
            donutParlorFoot.leadingAnchor.constraint(equalTo: donutCaseContent.leadingAnchor),
            donutParlorFoot.trailingAnchor.constraint(equalTo: donutCaseContent.trailingAnchor),
            donutParlorFoot.heightAnchor.constraint(equalToConstant: 1),
            donutParlorFoot.bottomAnchor.constraint(equalTo: donutCaseContent.bottomAnchor)
        ])

        donutParlorFootTopConstraints[.donutCounter] = donutParlorFoot.topAnchor.constraint(equalTo: donutCaseContent.topAnchor)
        donutParlorFootTopConstraints[.cinnamonSugarFinish] = donutParlorFoot.topAnchor.constraint(equalTo: tastingQuestStrip.bottomAnchor, constant: 20)
        donutParlorFootTopConstraints[.tastingParlor] = donutParlorFoot.topAnchor.constraint(equalTo: tastingParlorPanel.bottomAnchor, constant: 32)
        donutParlorFootTopConstraints[.tastingJournal] = donutParlorFoot.topAnchor.constraint(equalTo: bakeryAtlasPanel.bottomAnchor, constant: 32)
        donutParlorFootTopConstraints[.zestyOrangeHarmony] = donutParlorFoot.topAnchor.constraint(equalTo: donutDiaryPanel.bottomAnchor, constant: 32)
        donutParlorFootTopConstraints[.donutCounter]?.isActive = true
    }

    private func buildInitialGlazeSheenPanels() {
        for panel in [tastingParlorGlazeSheen, tastingJournalGlazeSheen] {
            panel.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(panel)
            NSLayoutConstraint.activate([
                panel.topAnchor.constraint(equalTo: view.topAnchor),
                panel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                panel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                panel.bottomAnchor.constraint(equalTo: donutParlorTabBack.topAnchor)
            ])
        }
    }

    private func buildFlavorNotePanel() {
        tastingJournalPanel.translatesAutoresizingMaskIntoConstraints = false
        tastingJournalPanel.isHidden = true
        donutCaseContent.addSubview(tastingJournalPanel)

        let donutStampTitle = makePanelTitle("DvoWn#urtS zD?ilaxr@y*".wevVPastryCrumbBloomRestored)
        let firstCard = makeTastingJournalCard(title: "SctYryarwabiehrvrCy= Qg?lTaezJem !t!aKsGtsiNnrgG".wevVPastryCrumbBloomRestored, caption: "Aa IsJoEfYto rrWiBnBgo Cw;i?tIh/ IpUienRkF Pf%rpo/sctviRnSgj hnJoxtqetsx.o".wevVPastryCrumbBloomRestored)
        let secondCard = makeTastingJournalCard(title: "CUrZeXahmj asYhXeYl/fR ?pbiqcGkg".wevVPastryCrumbBloomRestored, caption: "FgraeQs:h^ pb@aSkYejrMyp Ubpiktdej *sBa,vWezdG +fponrk glaaQt+eirs.p".wevVPastryCrumbBloomRestored)

        tastingJournalPanel.addSubview(donutStampTitle)
        tastingJournalPanel.addSubview(firstCard)
        tastingJournalPanel.addSubview(secondCard)

        NSLayoutConstraint.activate([
            tastingJournalPanel.topAnchor.constraint(equalTo: donutCaseContent.safeAreaLayoutGuide.topAnchor, constant: 112),
            tastingJournalPanel.leadingAnchor.constraint(equalTo: donutCaseContent.leadingAnchor, constant: 18),
            tastingJournalPanel.trailingAnchor.constraint(equalTo: donutCaseContent.trailingAnchor, constant: -18),
            tastingJournalPanel.heightAnchor.constraint(equalToConstant: 410),
            donutStampTitle.topAnchor.constraint(equalTo: tastingJournalPanel.topAnchor),
            donutStampTitle.leadingAnchor.constraint(equalTo: tastingJournalPanel.leadingAnchor),
            donutStampTitle.trailingAnchor.constraint(equalTo: tastingJournalPanel.trailingAnchor),
            firstCard.topAnchor.constraint(equalTo: donutStampTitle.bottomAnchor, constant: 22),
            firstCard.leadingAnchor.constraint(equalTo: tastingJournalPanel.leadingAnchor),
            firstCard.trailingAnchor.constraint(equalTo: tastingJournalPanel.trailingAnchor),
            secondCard.topAnchor.constraint(equalTo: firstCard.bottomAnchor, constant: 14),
            secondCard.leadingAnchor.constraint(equalTo: tastingJournalPanel.leadingAnchor),
            secondCard.trailingAnchor.constraint(equalTo: tastingJournalPanel.trailingAnchor)
        ])
    }

    private func buildDonutDiaryPanel() {
        for (asset, kind) in [("f8o4lYl1dRoNnwu$t?W,ebvSvWT$i5t/lmeJ".wevVPastryCrumbBloomRestored, "oHtVfz".wevVPastryCrumbBloomRestored), ("fzo0lDdFonn&u9tSW;eAvBvDT&iutHl%eX".wevVPastryCrumbBloomRestored, "oVtPf9".wevVPastryCrumbBloomRestored), ("bsaikJe#rpy$T7rDa@i&lZC#o#usnWttLbaubSe6ld".wevVPastryCrumbBloomRestored, "oltvft".wevVPastryCrumbBloomRestored), ("vladu3lEthT#iQtnl&es".wevVPastryCrumbBloomRestored, "tbtQfV".wevVPastryCrumbBloomRestored)] {
            if let url = Bundle.main.url(forResource: asset, withExtension: kind) { CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil) }
        }
        donutDiaryPanel.translatesAutoresizingMaskIntoConstraints = false
        donutDiaryPanel.isHidden = true
        donutCaseContent.addSubview(donutDiaryPanel)

        let meButton = makeImageButton(asset: "mZe,B@u8tUtCo!nz".wevVPastryCrumbBloomRestored, action: #selector(openProfileSugarEntry))
        let gearButton = makeImageButton(asset: "gWeoa?rEBXu%tNtXounn".wevVPastryCrumbBloomRestored, action: #selector(openDonutDiarySettings))
        meButton.accessibilityLabel = "PGrFoRfZiol6e2".wevVPastryCrumbBloomRestored
        gearButton.accessibilityLabel = "Sue1tAtQibnWgzsS".wevVPastryCrumbBloomRestored
        let statButton = makeProfileImageAction(asset: "wQe5vQvY_jpor.o$f|idlee=_IsEtZaKtp_5g@lkamzvew_@b+a0nidl".wevVPastryCrumbBloomRestored)
        statButton.subviews.forEach { $0.removeFromSuperview() }
        statButton.isUserInteractionEnabled = false
        let avatarButton = makeProfileImageAction(asset: "wKe9vHvI_DparIoUfliml~e7_IaSvwa*tXa.rk_bppi~a;nkoq_*d;oAnMuxtz".wevVPastryCrumbBloomRestored)
        avatarButton.removeTarget(nil, action: nil, for: .touchUpInside)
        avatarButton.addTarget(self, action: #selector(openGlazeProfileEditor), for: .touchUpInside)
        let vaultdonutWevvButton = UIControl()
        vaultdonutWevvButton.translatesAutoresizingMaskIntoConstraints = false
        vaultdonutWevvButton.isAccessibilityElement = true
        vaultdonutWevvButton.accessibilityTraits = .button
        vaultdonutWevvButton.accessibilityLabel = "Wmahl|lee^tj".wevVPastryCrumbBloomRestored
        vaultdonutWevvButton.layer.cornerRadius = 20
        vaultdonutWevvButton.clipsToBounds = true
        vaultdonutWevvButton.addTarget(self, action: #selector(openDonutArchive), for: .touchUpInside)
        let glazeSheenLayer = FimVSugarGradientBand(wevvActiveGlazeColors: [
            UIColor(red: 68 / 255.0, green: 103 / 255.0, blue: 255 / 255.0, alpha: 1).cgColor,
            UIColor(red: 154 / 255.0, green: 108 / 255.0, blue: 255 / 255.0, alpha: 1).cgColor
        ])
        glazeSheenLayer.translatesAutoresizingMaskIntoConstraints = false
        glazeSheenLayer.isUserInteractionEnabled = false
        vaultdonutWevvButton.addSubview(glazeSheenLayer)
        let donutRingImage = UIImageView(image: UIImage(named: "oelJd:g0epm2".wevVPastryCrumbBloomRestored))
        donutRingImage.translatesAutoresizingMaskIntoConstraints = false
        donutRingImage.contentMode = .scaleAspectFit
        vaultdonutWevvButton.addSubview(donutRingImage)
        NSLayoutConstraint.activate([
            glazeSheenLayer.topAnchor.constraint(equalTo: vaultdonutWevvButton.topAnchor),
            glazeSheenLayer.leadingAnchor.constraint(equalTo: vaultdonutWevvButton.leadingAnchor),
            glazeSheenLayer.trailingAnchor.constraint(equalTo: vaultdonutWevvButton.trailingAnchor),
            glazeSheenLayer.bottomAnchor.constraint(equalTo: vaultdonutWevvButton.bottomAnchor),
            donutRingImage.trailingAnchor.constraint(equalTo: vaultdonutWevvButton.trailingAnchor, constant: -21),
            donutRingImage.topAnchor.constraint(equalTo: vaultdonutWevvButton.topAnchor, constant: 16),
            donutRingImage.heightAnchor.constraint(equalToConstant: 63),
            donutRingImage.widthAnchor.constraint(equalToConstant: 70)
        ])
        let postdonutWevvTitle = UIImageView(image: UIImage(named: "pRolsBtxdDobn$untlW0eyvQv&TXiCt6lVe,".wevVPastryCrumbBloomRestored))
        postdonutWevvTitle.translatesAutoresizingMaskIntoConstraints = false
        postdonutWevvTitle.contentMode = .scaleAspectFit

        donutDiaryNameLabel.translatesAutoresizingMaskIntoConstraints = false
        donutDiaryNameLabel.font = UIFont(name: "T%T3NyoCrIm;szPArlo8-EBWo4l=df".wevVPastryCrumbBloomRestored, size: 16) ?? .systemFont(ofSize: 16, weight: .bold)
        donutDiaryNameLabel.adjustsFontSizeToFitWidth = true
        donutDiaryNameLabel.minimumScaleFactor = 0.85
        donutDiaryNameLabel.lineBreakMode = .byTruncatingTail
        donutDiaryNameLabel.textAlignment = .left
        donutDiaryNameLabel.textColor = .white
        donutDiaryNameLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openProfileSugarEntry)))

        configureProfileCountLabel(bakeryTrailCountLabel)
        configureProfileCountLabel(tasterTrailCountLabel)
        configureProfileCardCountLabel(donutArchiveCountLabel)
        donutArchiveCountLabel.textAlignment = .left

        let folldonutWevvTitle = makeProfileTinyText("FGoUl+lio!wPibn=gL".wevVPastryCrumbBloomRestored)
        let foldonutWevvTitle = makeProfileTinyText("F5o%l1lKoHwhesrns%".wevVPastryCrumbBloomRestored)
        let vaultTitle = makeProfileCardTitle("WRaAlGlre?tQ".wevVPastryCrumbBloomRestored)
        let followingEntry = makeProfileRelationEntry(action: #selector(openBakeryTrailList))
        let followerEntry = makeProfileRelationEntry(action: #selector(openTasterTrailList))

        flavorNoteStack.translatesAutoresizingMaskIntoConstraints = false
        flavorNoteStack.axis = .vertical
        flavorNoteStack.spacing = 10

        emptyFlavorStack.translatesAutoresizingMaskIntoConstraints = false
        emptyFlavorStack.axis = .vertical
        emptyFlavorStack.alignment = .center
        emptyFlavorStack.spacing = 6
        let crumbEmptyImage = makeProfileCrumbEmptyImage()
        emptyFlavorStack.addArrangedSubview(crumbEmptyImage)
        glazeErrorView.titleLabel?.font = .systemFont(ofSize: 13)
        glazeErrorView.titleLabel?.numberOfLines = 2
        glazeErrorView.titleLabel?.textAlignment = .center
        glazeErrorView.setTitleColor(UIColor(red: 239 / 255, green: 239 / 255, blue: 243 / 255, alpha: 0.4), for: .normal)
        glazeErrorView.addAction(UIAction { [weak self] _ in
            self?.loadGlazeProfileMoments()
        }, for: .touchUpInside)
        emptyFlavorStack.addArrangedSubview(glazeErrorView)

        placeSugarProfileViews(meButton: meButton, gearButton: gearButton, statButton: statButton, avatarButton: avatarButton, followingTitle: folldonutWevvTitle, followerTitle: foldonutWevvTitle, followingEntry: followingEntry, followerEntry: followerEntry, vaultButton: vaultdonutWevvButton, vaultTitle: vaultTitle, postTitle: postdonutWevvTitle)
        pinSugarProfileLayout(meButton: meButton, gearButton: gearButton, statButton: statButton, avatarButton: avatarButton, followingTitle: folldonutWevvTitle, followerTitle: foldonutWevvTitle, followingEntry: followingEntry, followerEntry: followerEntry, vaultButton: vaultdonutWevvButton, vaultTitle: vaultTitle, postTitle: postdonutWevvTitle, emptyImage: crumbEmptyImage)
        refreshDonutDiaryPanel()
    }

    private func makeProfileCrumbEmptyImage() -> UIImageView {
        let crumbEmptyImage = UIImageView(image: UIImage(named: "wHe9vav._xp~rOoYfGi3lMe#_xe,mnpCtXy6_Hsdu.g0avrp_YnfoMtBe#".wevVPastryCrumbBloomRestored))
        crumbEmptyImage.translatesAutoresizingMaskIntoConstraints = false
        crumbEmptyImage.contentMode = .scaleAspectFit
        return crumbEmptyImage
    }

    private func placeSugarProfileViews(meButton: UIButton, gearButton: UIButton, statButton: UIControl, avatarButton: UIControl, followingTitle: UILabel, followerTitle: UILabel, followingEntry: UIControl, followerEntry: UIControl, vaultButton: UIControl, vaultTitle: UILabel, postTitle: UIImageView) {
        profilePinnedHeader.addSubview(meButton)
        profilePinnedHeader.addSubview(gearButton)
        donutDiaryPanel.addSubview(statButton)
        donutDiaryPanel.addSubview(avatarButton)
        donutDiaryPanel.addSubview(donutDiaryNameLabel)
        donutDiaryPanel.addSubview(bakeryTrailCountLabel)
        donutDiaryPanel.addSubview(tasterTrailCountLabel)
        donutDiaryPanel.addSubview(followingTitle)
        donutDiaryPanel.addSubview(followerTitle)
        donutDiaryPanel.addSubview(followingEntry)
        donutDiaryPanel.addSubview(followerEntry)
        donutDiaryPanel.addSubview(vaultButton)
        vaultButton.addSubview(donutArchiveCountLabel)
        vaultButton.addSubview(vaultTitle)
        donutDiaryPanel.addSubview(postTitle)
        donutDiaryPanel.addSubview(flavorNoteStack)
        donutDiaryPanel.addSubview(emptyFlavorStack)
        donutDiaryPanel.bringSubviewToFront(donutDiaryNameLabel)
    }

    private func pinSugarProfileLayout(meButton: UIButton, gearButton: UIButton, statButton: UIControl, avatarButton: UIControl, followingTitle: UILabel, followerTitle: UILabel, followingEntry: UIControl, followerEntry: UIControl, vaultButton: UIControl, vaultTitle: UILabel, postTitle: UIImageView, emptyImage: UIImageView) {
        pinSugarProfileTop(meButton: meButton, gearButton: gearButton, statButton: statButton, avatarButton: avatarButton)
        pinSugarProfileRelations(statButton: statButton, followingTitle: followingTitle, followerTitle: followerTitle, followingEntry: followingEntry, followerEntry: followerEntry)
        pinSugarProfileCards(vaultButton: vaultButton, vaultTitle: vaultTitle, postTitle: postTitle, emptyImage: emptyImage)
    }

    private func pinSugarProfileTop(meButton: UIButton, gearButton: UIButton, statButton: UIControl, avatarButton: UIControl) {
        let edit = UIButton(type: .system)
        edit.translatesAutoresizingMaskIntoConstraints = false
        edit.setImage(UIImage(named: "ejdciDtB".wevVPastryCrumbBloomRestored), for: .normal)
        edit.tintColor = .white
        edit.accessibilityLabel = "EPdFiBtl 9PMr^oifRi@lNe^".wevVPastryCrumbBloomRestored
        edit.addTarget(self, action: #selector(openGlazeProfileEditor), for: .touchUpInside)
        donutDiaryPanel.addSubview(edit)
        freshnessTagText.translatesAutoresizingMaskIntoConstraints = false
        glazeTrailLine.translatesAutoresizingMaskIntoConstraints = false
        for label in [freshnessTagText, glazeTrailLine] {
            label.textColor = .white; label.font = UIFont(name: "T5TMNVohr8mGsgP$r#oP-3MWeddNiCuSmi".wevVPastryCrumbBloomRestored, size: 11) ?? .systemFont(ofSize: 11, weight: .medium)
            label.layer.cornerRadius = 9; label.clipsToBounds = true
            label.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
            donutDiaryPanel.addSubview(label)
        }
        freshnessTagText.setContentCompressionResistancePriority(.required, for: .horizontal)
        freshnessTagText.backgroundColor = UIColor(red: 0.1, green: 0.65, blue: 1, alpha: 1)
        glazeTrailLine.backgroundColor = UIColor(white: 1, alpha: 0.15)
        let row = UIStackView(arrangedSubviews: [freshnessTagText, glazeTrailLine])
        row.translatesAutoresizingMaskIntoConstraints = false; row.spacing = 8
        donutDiaryPanel.addSubview(row)
        NSLayoutConstraint.activate([
            row.leadingAnchor.constraint(equalTo: avatarButton.trailingAnchor, constant: 15),
            row.trailingAnchor.constraint(lessThanOrEqualTo: donutDiaryPanel.trailingAnchor, constant: -20),
            row.topAnchor.constraint(equalTo: avatarButton.topAnchor, constant: 49),
            freshnessTagText.heightAnchor.constraint(equalToConstant: 18), glazeTrailLine.heightAnchor.constraint(equalToConstant: 18)
        ])

        NSLayoutConstraint.activate([
            donutDiaryPanel.topAnchor.constraint(equalTo: donutCaseContent.topAnchor),
            donutDiaryPanel.leadingAnchor.constraint(equalTo: donutCaseContent.leadingAnchor), donutDiaryPanel.trailingAnchor.constraint(equalTo: donutCaseContent.trailingAnchor),
            meButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16.5), meButton.leadingAnchor.constraint(equalTo: profilePinnedHeader.leadingAnchor, constant: 25),
            meButton.widthAnchor.constraint(equalToConstant: 73), meButton.heightAnchor.constraint(equalToConstant: 30),
            gearButton.centerYAnchor.constraint(equalTo: meButton.centerYAnchor), gearButton.trailingAnchor.constraint(equalTo: profilePinnedHeader.trailingAnchor, constant: -15),
            gearButton.widthAnchor.constraint(equalToConstant: 30), gearButton.heightAnchor.constraint(equalToConstant: 30),
            profilePinnedHeader.bottomAnchor.constraint(equalTo: meButton.bottomAnchor, constant: 14.5),
            avatarButton.topAnchor.constraint(equalTo: donutDiaryPanel.topAnchor, constant: 4), avatarButton.leadingAnchor.constraint(equalTo: donutDiaryPanel.leadingAnchor, constant: 20),
            avatarButton.widthAnchor.constraint(equalToConstant: 80), avatarButton.heightAnchor.constraint(equalToConstant: 80),
            donutDiaryNameLabel.topAnchor.constraint(equalTo: avatarButton.topAnchor, constant: 14), donutDiaryNameLabel.leadingAnchor.constraint(equalTo: avatarButton.trailingAnchor, constant: 15),
            edit.leadingAnchor.constraint(equalTo: donutDiaryNameLabel.trailingAnchor, constant: 2),
            edit.trailingAnchor.constraint(lessThanOrEqualTo: donutDiaryPanel.trailingAnchor, constant: -20), edit.centerYAnchor.constraint(equalTo: donutDiaryNameLabel.centerYAnchor),
            edit.widthAnchor.constraint(equalToConstant: 32), edit.heightAnchor.constraint(equalToConstant: 36),
            statButton.topAnchor.constraint(equalTo: avatarButton.bottomAnchor, constant: 18), statButton.leadingAnchor.constraint(equalTo: donutDiaryPanel.leadingAnchor, constant: 20),
            statButton.trailingAnchor.constraint(equalTo: donutDiaryPanel.trailingAnchor, constant: -20), statButton.heightAnchor.constraint(equalToConstant: 49)
        ])
    }

    private func pinSugarProfileRelations(statButton: UIControl, followingTitle: UILabel, followerTitle: UILabel, followingEntry: UIControl, followerEntry: UIControl) {
        let titleBand = UIView(); titleBand.translatesAutoresizingMaskIntoConstraints = false
        titleBand.backgroundColor = UIColor(red: 47 / 255, green: 22 / 255, blue: 73 / 255, alpha: 1)
        statButton.addSubview(titleBand)
        NSLayoutConstraint.activate([titleBand.centerXAnchor.constraint(equalTo: statButton.centerXAnchor), titleBand.topAnchor.constraint(equalTo: statButton.topAnchor), titleBand.bottomAnchor.constraint(equalTo: statButton.bottomAnchor), titleBand.widthAnchor.constraint(equalToConstant: 1)])
        let row = UIStackView(arrangedSubviews: [followingEntry, followerEntry])
        row.axis = .horizontal; row.distribution = .fillEqually; row.translatesAutoresizingMaskIntoConstraints = false
        donutDiaryPanel.addSubview(row)
        NSLayoutConstraint.activate([
            row.topAnchor.constraint(equalTo: statButton.topAnchor), row.leadingAnchor.constraint(equalTo: statButton.leadingAnchor), row.trailingAnchor.constraint(equalTo: statButton.trailingAnchor), row.bottomAnchor.constraint(equalTo: statButton.bottomAnchor),
            bakeryTrailCountLabel.topAnchor.constraint(equalTo: row.topAnchor), bakeryTrailCountLabel.centerXAnchor.constraint(equalTo: followingEntry.centerXAnchor),
            followingTitle.topAnchor.constraint(equalTo: bakeryTrailCountLabel.bottomAnchor, constant: 7), followingTitle.centerXAnchor.constraint(equalTo: bakeryTrailCountLabel.centerXAnchor),
            tasterTrailCountLabel.topAnchor.constraint(equalTo: bakeryTrailCountLabel.topAnchor), tasterTrailCountLabel.centerXAnchor.constraint(equalTo: followerEntry.centerXAnchor),
            followerTitle.topAnchor.constraint(equalTo: tasterTrailCountLabel.bottomAnchor, constant: 7), followerTitle.centerXAnchor.constraint(equalTo: tasterTrailCountLabel.centerXAnchor)
        ])
    }

    private func pinSugarProfileCards(vaultButton: UIControl, vaultTitle: UILabel, postTitle: UIImageView, emptyImage: UIImageView) {
        vaultTitle.font = UIFont(name: "WXecnvdcy3OKnfeC-.RmevgVujlmaYrA".wevVPastryCrumbBloomRestored, size: 16) ?? .systemFont(ofSize: 16, weight: .heavy)
        donutArchiveCountLabel.font = UIFont(name: "T8TLN,o&rZmLs:PqrtoX-|Bfogl2di".wevVPastryCrumbBloomRestored, size: 15) ?? .systemFont(ofSize: 15, weight: .bold)
        let join = UILabel(); join.translatesAutoresizingMaskIntoConstraints = false
        join.text = "›N".wevVPastryCrumbBloomRestored; join.textColor = .white; join.textAlignment = .center; join.font = .systemFont(ofSize: 18, weight: .medium)
        join.backgroundColor = UIColor.white.withAlphaComponent(0.3); join.layer.cornerRadius = 8; join.clipsToBounds = true
        vaultButton.addSubview(join)
        let glazeHeight = emptyImage.heightAnchor.constraint(equalToConstant: 153)
        glazeHeight.priority = UILayoutPriority(999)
        glazeHeight.isActive = true
        NSLayoutConstraint.activate([
            join.leadingAnchor.constraint(equalTo: vaultTitle.trailingAnchor, constant: 11), join.centerYAnchor.constraint(equalTo: vaultTitle.centerYAnchor), join.widthAnchor.constraint(equalToConstant: 16), join.heightAnchor.constraint(equalToConstant: 16),
            vaultButton.topAnchor.constraint(equalTo: bakeryTrailCountLabel.topAnchor, constant: 67),
            vaultButton.leadingAnchor.constraint(equalTo: donutDiaryPanel.leadingAnchor, constant: 20), vaultButton.trailingAnchor.constraint(equalTo: donutDiaryPanel.trailingAnchor, constant: -20),
            vaultButton.heightAnchor.constraint(equalToConstant: 103),
            vaultTitle.topAnchor.constraint(equalTo: vaultButton.topAnchor, constant: 26), vaultTitle.leadingAnchor.constraint(equalTo: vaultButton.leadingAnchor, constant: 26),
            donutArchiveCountLabel.topAnchor.constraint(equalTo: vaultButton.topAnchor, constant: 56), donutArchiveCountLabel.leadingAnchor.constraint(equalTo: vaultTitle.leadingAnchor),
            donutArchiveCountLabel.trailingAnchor.constraint(lessThanOrEqualTo: vaultButton.trailingAnchor, constant: -90),
            postTitle.topAnchor.constraint(equalTo: vaultButton.bottomAnchor, constant: 10), postTitle.leadingAnchor.constraint(equalTo: donutDiaryPanel.leadingAnchor, constant: 9), postTitle.widthAnchor.constraint(equalToConstant: 97), postTitle.heightAnchor.constraint(equalToConstant: 22),
            flavorNoteStack.topAnchor.constraint(equalTo: postTitle.bottomAnchor, constant: 16), flavorNoteStack.leadingAnchor.constraint(equalTo: donutDiaryPanel.leadingAnchor, constant: 15), flavorNoteStack.trailingAnchor.constraint(equalTo: donutDiaryPanel.trailingAnchor, constant: -15),
            emptyFlavorStack.topAnchor.constraint(equalTo: postTitle.bottomAnchor, constant: 87), emptyFlavorStack.centerXAnchor.constraint(equalTo: donutDiaryPanel.centerXAnchor), emptyImage.widthAnchor.constraint(equalToConstant: 140), glazeErrorView.widthAnchor.constraint(lessThanOrEqualTo: donutDiaryPanel.widthAnchor, constant: -40)
        ])
        followingEntry = flavorNoteStack.bottomAnchor.constraint(equalTo: donutDiaryPanel.bottomAnchor)
        followerEntry = emptyFlavorStack.bottomAnchor.constraint(equalTo: donutDiaryPanel.bottomAnchor)
    }

    private func makeBakeryAtlasCard(_ bakeryAtlas: WevVBakeryAtlas) -> UIControl {
        let treatCaseCard = UIControl()
        treatCaseCard.translatesAutoresizingMaskIntoConstraints = false
        treatCaseCard.accessibilityIdentifier = bakeryAtlas.donutPinKey
        treatCaseCard.addTarget(self, action: #selector(openShopCarouselEntry(_:)), for: .touchUpInside)

        let carouselAsset: String
        switch bakeryAtlas.donutPinKey {
        case "b:ecr2rFyHR;iFnBgDB2aRkaeUr+yC".wevVPastryCrumbBloomRestored:
            carouselAsset = "wceUv?vP_Yssh3o2pC_nbve+r;rGym_Xr2i/nFgk_wcJaOrpoxu!sBerle".wevVPastryCrumbBloomRestored
        case "gXo,l*dye!n#D6osu1g1hXSitNucdSi!o.".wevVPastryCrumbBloomRestored:
            carouselAsset = "wCebvBvf_as4h!o@pU_eghoQlnd6eLnD_Ad,oau@g*h|_RcvaFr:o3u/sXeXl^".wevVPastryCrumbBloomRestored
        case "m+omoAnKlei#gehPtcDNo8n4uVt.BFaHru".wevVPastryCrumbBloomRestored:
            carouselAsset = "wKe:vHvi_+svhOogpI_^mTouoCnqloiPgRhltB_^dmo+n2u|tt_lc:a&rmoXubsBe+l&".wevVPastryCrumbBloomRestored
        default:
            carouselAsset = bakeryAtlas.bakeryFrameAsset
        }
        let glazeImage = UIImageView(image: UIImage(named: carouselAsset))
        glazeImage.translatesAutoresizingMaskIntoConstraints = false
        glazeImage.contentMode = .scaleAspectFit
        glazeImage.clipsToBounds = true
        treatCaseCard.addSubview(glazeImage)

        NSLayoutConstraint.activate([
            glazeImage.topAnchor.constraint(equalTo: treatCaseCard.topAnchor),
            glazeImage.leadingAnchor.constraint(equalTo: treatCaseCard.leadingAnchor),
            glazeImage.trailingAnchor.constraint(equalTo: treatCaseCard.trailingAnchor),
            glazeImage.bottomAnchor.constraint(equalTo: treatCaseCard.bottomAnchor)
        ])
        return treatCaseCard
    }





    private func makeTastingParlorRoomCard(_ room: pearFilling, position: Int) -> UIControl {
        let paletteIndex = position % 3
        let roomCardBackdropNames = [
            "wTeDvwvw_zvAo@iecAe4_IgXicfLtJ_Lb8oZw6_Ccpa.rPdH".wevVPastryCrumbBloomRestored,
            "wVe@vyv%_?vvoZidcGec_&r%o*cJkQeRtm_Js7tja.rRsx_Xc7aUr.dj".wevVPastryCrumbBloomRestored,
            "w8emvovV_ovQohi;cOex_Nl|i%g=hgtNnyiMnZgN_esmtDaxr6_KcVa8rcdn".wevVPastryCrumbBloomRestored
        ]
        let card = UIControl()
        card.translatesAutoresizingMaskIntoConstraints = false
        card.accessibilityIdentifier = "\(room.lemonCurd.rawValue)\(":i".wevVPastryCrumbBloomRestored)\(room.passionfruitMousse)"
        card.isAccessibilityElement = true
        card.accessibilityLabel = "\("JPoGiGn0 ,".wevVPastryCrumbBloomRestored)\(room.limeJam)\(",9 #".wevVPastryCrumbBloomRestored)\(room.glazeAudienceText)"
        card.accessibilityTraits = .button
        card.layer.cornerRadius = 14
        card.clipsToBounds = true
        card.addTarget(self, action: #selector(openGlazeRoom(_:)), for: .touchUpInside)

        let backgroundImage = UIImage(named: roomCardBackdropNames[paletteIndex])
        let backdrop = UIImageView(image: backgroundImage)
        backdrop.translatesAutoresizingMaskIntoConstraints = false
        backdrop.contentMode = .scaleAspectFill
        backdrop.clipsToBounds = true
        backdrop.isUserInteractionEnabled = false
        card.addSubview(backdrop)

        let cover = UIImageView()
        cover.translatesAutoresizingMaskIntoConstraints = false
        cover.contentMode = .scaleAspectFill
        cover.clipsToBounds = true
        cover.layer.cornerRadius = 12
        setGlazeRemoteImage(room.appleCompote ?? room.pearCenter, on: cover)

        let ranking = WevVInsetLabel()
        ranking.translatesAutoresizingMaskIntoConstraints = false
        let rankingIndex = room.pistachioCustard.flatMap { (1...3).contains($0) ? $0 : nil }
        ranking.isHidden = rankingIndex == nil
        ranking.text = rankingIndex.map { "W%e4eXkilUyk ZRkadnhkri@nEg6 fN#oj.a".wevVPastryCrumbBloomRestored + String($0) }
        ranking.textColor = .white
        ranking.font = UIFont(name: "PBoWp0p%ien@sO-WMvePdbiou@m9".wevVPastryCrumbBloomRestored, size: 11) ?? .systemFont(ofSize: 11, weight: .medium)
        ranking.textInsets = UIEdgeInsets(top: 0, left: 11, bottom: 0, right: 11)
        ranking.backgroundColor = rankingIndex == 1
            ? UIColor(red: 1, green: 0.58, blue: 0.02, alpha: 1)
            : UIColor(red: 0.43, green: 0.15, blue: 0.75, alpha: 0.58)
        ranking.layer.cornerRadius = 4
        ranking.layer.maskedCorners = [.layerMaxXMaxYCorner]
        ranking.clipsToBounds = true
        ranking.textAlignment = .left

        let title = UILabel()
        title.translatesAutoresizingMaskIntoConstraints = false
        title.text = room.limeJam
        title.textColor = .white
        title.font = .systemFont(ofSize: 20, weight: .medium)
        title.adjustsFontSizeToFitWidth = true
        title.minimumScaleFactor = 0.72

        let audience = UILabel()
        audience.translatesAutoresizingMaskIntoConstraints = false
        audience.text = room.glazeAudienceText
        audience.textColor = .white
        audience.font = .systemFont(ofSize: 14, weight: .medium)

        let tasterRow = UIStackView()
        tasterRow.translatesAutoresizingMaskIntoConstraints = false
        tasterRow.axis = .horizontal
        tasterRow.spacing = -5
        let tasterURLs = room.custardCurd.isEmpty
            ? [room.pearCenter].compactMap { $0 }
            : Array(room.custardCurd.prefix(3))
        for avatarURL in tasterURLs.prefix(3) {
            tasterRow.addArrangedSubview(makeTastingParlorAvatar(url: avatarURL, diameter: 21))
        }

        let kind = UILabel()
        kind.translatesAutoresizingMaskIntoConstraints = false
        kind.text = "VAoDiHcHe| qRtoEo1mD".wevVPastryCrumbBloomRestored
        kind.textColor = .white
        kind.font = UIFont(name: "PRo2pqpdi#nMs5-UMoeXd7i=uCmt".wevVPastryCrumbBloomRestored, size: 11) ?? .systemFont(ofSize: 11, weight: .medium)
        kind.textAlignment = .center
        kind.backgroundColor = UIColor(red: 0.27, green: 0.04, blue: 0.55, alpha: 0.34)
        kind.layer.cornerRadius = 10.5
        kind.clipsToBounds = true

        let avatar = UIImageView(image: UIImage(systemName: "lKo5cekn.+fyiWlMlC".wevVPastryCrumbBloomRestored))
        avatar.translatesAutoresizingMaskIntoConstraints = false
        avatar.contentMode = .scaleAspectFit
        avatar.tintColor = .white
        avatar.isHidden = !room.isSugarShielded
        let followingEntry = avatar.widthAnchor.constraint(equalToConstant: 12)
        followingEntry.priority = UILayoutPriority(999)
        followingEntry.isActive = true
        avatar.heightAnchor.constraint(equalToConstant: 12).isActive = true
        let row = UIStackView(arrangedSubviews: [kind, avatar])
        row.translatesAutoresizingMaskIntoConstraints = false
        row.axis = .horizontal
        row.alignment = .center
        row.spacing = 6
        let followerEntry = kind.widthAnchor.constraint(equalToConstant: 78)
        followerEntry.priority = .defaultHigh
        followerEntry.isActive = true

        let join = UIView()
        join.translatesAutoresizingMaskIntoConstraints = false
        join.isUserInteractionEnabled = false
        join.backgroundColor = UIColor(red: 0.20, green: 0.05, blue: 0.38, alpha: 0.26)
        join.layer.cornerRadius = 10.5
        join.clipsToBounds = true
        let joinTitle = UILabel()
        joinTitle.text = "J#o.i=n#".wevVPastryCrumbBloomRestored
        joinTitle.textColor = .white
        joinTitle.font = .systemFont(ofSize: 13, weight: .bold)
        let joinArrow = UIImageView(image: UIImage(systemName: "aWrIrcogwU.iuFpI.=r@i!gphFtW".wevVPastryCrumbBloomRestored,
                                                  withConfiguration: UIImage.SymbolConfiguration(pointSize: 10, weight: .bold)))
        joinArrow.translatesAutoresizingMaskIntoConstraints = false
        joinArrow.tintColor = .white
        joinArrow.contentMode = .scaleAspectFit
        let joinContent = UIStackView(arrangedSubviews: [joinTitle, joinArrow])
        joinContent.translatesAutoresizingMaskIntoConstraints = false
        joinContent.axis = .horizontal
        joinContent.alignment = .center
        joinContent.spacing = 6
        joinContent.semanticContentAttribute = .forceLeftToRight
        join.addSubview(joinContent)
        NSLayoutConstraint.activate([
            joinContent.centerXAnchor.constraint(equalTo: join.centerXAnchor),
            joinContent.centerYAnchor.constraint(equalTo: join.centerYAnchor),
            joinContent.heightAnchor.constraint(equalTo: join.heightAnchor),
            joinArrow.widthAnchor.constraint(equalToConstant: 10),
            joinArrow.heightAnchor.constraint(equalToConstant: 10)
        ])

        let signal = WevVGlazzestyOrangeEssence(glazeBarHeights: [7, 10, 13])
        signal.translatesAutoresizingMaskIntoConstraints = false

        [cover, ranking, title, tasterRow, audience, row, join, signal].forEach { card.addSubview($0) }
        NSLayoutConstraint.activate([
            card.heightAnchor.constraint(equalToConstant: 124),
            backdrop.topAnchor.constraint(equalTo: card.topAnchor),
            backdrop.leadingAnchor.constraint(equalTo: card.leadingAnchor),
            backdrop.trailingAnchor.constraint(equalTo: card.trailingAnchor),
            backdrop.bottomAnchor.constraint(equalTo: card.bottomAnchor),
            cover.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 12),
            cover.topAnchor.constraint(equalTo: card.topAnchor, constant: 12),
            cover.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -12),
            cover.widthAnchor.constraint(equalTo: cover.heightAnchor),
            ranking.topAnchor.constraint(equalTo: card.topAnchor),
            ranking.leadingAnchor.constraint(equalTo: card.leadingAnchor),
            ranking.widthAnchor.constraint(lessThanOrEqualTo: card.widthAnchor, multiplier: 0.54),
            ranking.heightAnchor.constraint(equalToConstant: 24),
            title.topAnchor.constraint(equalTo: card.topAnchor, constant: 34),
            title.leadingAnchor.constraint(equalTo: cover.trailingAnchor, constant: 20),
            title.trailingAnchor.constraint(equalTo: signal.leadingAnchor, constant: -8),
            tasterRow.topAnchor.constraint(equalTo: title.bottomAnchor, constant: 8),
            tasterRow.leadingAnchor.constraint(equalTo: title.leadingAnchor),
            tasterRow.heightAnchor.constraint(equalToConstant: 21),
            audience.leadingAnchor.constraint(equalTo: tasterRow.trailingAnchor, constant: 8),
            audience.centerYAnchor.constraint(equalTo: tasterRow.centerYAnchor),
            audience.trailingAnchor.constraint(lessThanOrEqualTo: card.trailingAnchor, constant: -12),
            row.leadingAnchor.constraint(equalTo: title.leadingAnchor),
            row.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -10),
            kind.widthAnchor.constraint(lessThanOrEqualToConstant: 78),
            kind.widthAnchor.constraint(greaterThanOrEqualToConstant: 60),
            row.trailingAnchor.constraint(lessThanOrEqualTo: join.leadingAnchor, constant: -6),
            kind.heightAnchor.constraint(equalToConstant: 21),
            join.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -9),
            join.centerYAnchor.constraint(equalTo: kind.centerYAnchor),
            join.widthAnchor.constraint(equalToConstant: 55),
            join.heightAnchor.constraint(equalToConstant: 21),
            signal.topAnchor.constraint(equalTo: card.topAnchor, constant: 10),
            signal.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -10),
            signal.widthAnchor.constraint(equalToConstant: 17),
            signal.heightAnchor.constraint(equalToConstant: 14)
        ])
        return card
    }

    private func configureTastingJournalShelfButton(_ button: UIButton, title: String, shelf: goldenCrumbDough) {
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle(title, for: .normal)
        button.setTitleColor(UIColor(red: 255 / 255.0, green: 248 / 255.0, blue: 255 / 255.0, alpha: 1), for: .normal)
        button.contentHorizontalAlignment = .leading
        button.tag = shelf.rawValue
        button.accessibilityLabel = title
        button.addTarget(self, action: #selector(selectTastingJournalShelf(_:)), for: .touchUpInside)
    }

    @objc private func selectTastingJournalShelf(_ sender: UIButton) {
        guard let shelf = goldenCrumbDough(rawValue: sender.tag) else { return }
        updateTastingJournalShelf(shelf, animated: true, movesPager: true)
    }

    private func updateTastingJournalShelf(_ shelf: goldenCrumbDough, animated: Bool, movesPager: Bool) {
        if tastingJournalShelf != shelf, activeDonutParlorSection == .tastingJournal {
            glazeContentRefreshOwner = nil
            UIView.performWithoutAnimation {
                sprinkleRefresh.endRefreshing()
                view.layoutIfNeeded()
            }
        }
        tastingJournalShelf = shelf
        let selectedButton = shelf == .artisanFrySequence ? tastingJournalTrendingButton : tastingJournalFollowButton
        tastingJournalTrendingButton.titleLabel?.font = .systemFont(ofSize: 21, weight: shelf == .artisanFrySequence ? .heavy : .regular)
        tastingJournalFollowButton.titleLabel?.font = .systemFont(ofSize: 21, weight: shelf == .cherryCenter ? .heavy : .regular)
        tastingJournalSelectionCenterConstraint?.isActive = false
        tastingJournalSelectionCenterConstraint = tastingJournalSelectionBar.centerXAnchor.constraint(equalTo: selectedButton.centerXAnchor)
        tastingJournalSelectionCenterConstraint?.isActive = true
        let changes = { self.journalPinnedHeader.layoutIfNeeded() }
        if animated {
            UIView.animate(withDuration: 0.22, delay: 0, options: [.curveEaseInOut, .beginFromCurrentState], animations: changes)
        } else {
            changes()
        }
        if movesPager, tastingJournalMomentPager.bounds.width > 0 {
            tastingJournalMomentPager.setContentOffset(
                CGPoint(x: CGFloat(shelf.rawValue) * tastingJournalMomentPager.bounds.width, y: 0),
                animated: animated
            )
        }
    }

    private func rebuildTastingJournalMomentPages() {
        fillTastingJournalMomentPage(
            tastingJournalTrendingMoments,
            starchGelatinizationStudy: Array(glazeTrendingMomentItems.prefix(1)),
            emptyText: "T#rWebnedTien=g& :ppoBs@tFs? +w@iNl9lP *a#pyp#eha+rP /hVe4r;e~.d".wevVPastryCrumbBloomRestored
        )
        fillTastingJournalMomentPage(
            tastingJournalFollowMoments,
            starchGelatinizationStudy: donutJournalStore.isTasterReady ? Array(glazeFollowedMomentItems.prefix(4)) : [],
            emptyText: donutJournalStore.isTasterReady
                ? "NWoG LpVoTsAthsi ;fAr;otmf BfcoHl1l!o=weeidA pcJrweFaRtQoHrSsy Wy3elti.|".wevVPastryCrumbBloomRestored
                : "SHi5gDn! Fihn1 Ltdov XsneHeI 1pUo$svt6s5 kfhraodma ,cVrfe8a7tco=rIs6 3yuo3uh Ffzo6lFl3oKwk.Z".wevVPastryCrumbBloomRestored
        )
    }

    private func fillTastingJournalMomentPage(_ page: UIView, starchGelatinizationStudy: [butteryTexture], emptyText: String) {
        page.subviews.forEach { $0.removeFromSuperview() }
        guard let featuredMoment = starchGelatinizationStudy.first else {
            let empty = UILabel()
            empty.translatesAutoresizingMaskIntoConstraints = false
            empty.text = emptyText
            empty.textColor = UIColor(red: 160 / 255.0, green: 160 / 255.0, blue: 176 / 255.0, alpha: 1)
            empty.font = .systemFont(ofSize: 15, weight: .semibold)
            empty.textAlignment = .center
            empty.numberOfLines = 0
            page.addSubview(empty)
            NSLayoutConstraint.activate([
                empty.centerXAnchor.constraint(equalTo: page.centerXAnchor),
                empty.centerYAnchor.constraint(equalTo: page.centerYAnchor),
                empty.leadingAnchor.constraint(greaterThanOrEqualTo: page.leadingAnchor, constant: 24),
                empty.trailingAnchor.constraint(lessThanOrEqualTo: page.trailingAnchor, constant: -24)
            ])
            return
        }

        let featured = makeTastingJournalFeaturedMoment(featuredMoment)
        page.addSubview(featured)
        NSLayoutConstraint.activate([
            featured.topAnchor.constraint(equalTo: page.topAnchor),
            featured.leadingAnchor.constraint(equalTo: page.leadingAnchor),
            featured.trailingAnchor.constraint(equalTo: page.trailingAnchor),
            featured.bottomAnchor.constraint(equalTo: page.bottomAnchor)
        ])
    }

    private func makeTastingJournalFeaturedMoment(_ moment: butteryTexture) -> UIView {
        let card = UIControl()
        card.translatesAutoresizingMaskIntoConstraints = false
        card.accessibilityIdentifier = String(moment.coconutCenter)
        card.addTarget(self, action: #selector(openDonutSnapshotDetail(_:)), for: .touchUpInside)
        card.backgroundColor = UIColor(red: 36 / 255.0, green: 18 / 255.0, blue: 93 / 255.0, alpha: 1)
        card.layer.cornerRadius = 18
        card.clipsToBounds = true

        let cover = UIImageView()
        cover.translatesAutoresizingMaskIntoConstraints = false
        cover.backgroundColor = UIColor(red: 65 / 255.0, green: 33 / 255.0, blue: 153 / 255.0, alpha: 1)
        cover.contentMode = .scaleAspectFill
        cover.clipsToBounds = true
        cover.layer.cornerRadius = 13
        setGlazeRemoteImage(moment.passionfruitFilling.first, on: cover)

        let shade = UIView()
        shade.translatesAutoresizingMaskIntoConstraints = false

        shade.backgroundColor = UIColor.black.withAlphaComponent(0.04)

        let avatar = makeTastingJournalAvatarControl(moment, diameter: 31)
        let name = UILabel()
        name.translatesAutoresizingMaskIntoConstraints = false
        name.text = moment.gingerHoneyDrizzle
        name.textColor = UIColor(red: 255 / 255.0, green: 248 / 255.0, blue: 255 / 255.0, alpha: 1)
        name.font = .systemFont(ofSize: 15, weight: .semibold)
        name.lineBreakMode = .byTruncatingTail

        let followMark = makeTastingJournalFollowControl(moment, diameter: 20, fontSize: 16, color: UIColor(red: 255 / 255.0, green: 248 / 255.0, blue: 255 / 255.0, alpha: 1))

        let caption = UILabel()
        caption.translatesAutoresizingMaskIntoConstraints = false
        caption.text = moment.caramelCurd
        caption.textColor = UIColor(red: 255 / 255.0, green: 248 / 255.0, blue: 255 / 255.0, alpha: 1)
        caption.font = .systemFont(ofSize: 16, weight: .semibold)
        caption.numberOfLines = 2
        caption.lineBreakMode = .byTruncatingTail

        let hotMark = UILabel()
        hotMark.translatesAutoresizingMaskIntoConstraints = false
        hotMark.text = "🔥.HHo$tf".wevVPastryCrumbBloomRestored; hotMark.textColor = .white; hotMark.textAlignment = .center
        hotMark.font = .systemFont(ofSize: 13, weight: .medium)
        hotMark.backgroundColor = UIColor(red: 1, green: 0.56, blue: 0.04, alpha: 1)
        hotMark.layer.cornerRadius = 10; hotMark.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMaxYCorner]; hotMark.clipsToBounds = true
        let countRow = UIStackView(arrangedSubviews: makeTastingJournalTags(for: moment).prefix(2).map { makeTastingJournalCountMark($0, color: UIColor(red: 1, green: 0.35, blue: 1, alpha: 1)) })
        countRow.translatesAutoresizingMaskIntoConstraints = false; countRow.axis = .horizontal; countRow.spacing = 7
        name.setContentHuggingPriority(.required, for: .horizontal)
        [cover, shade, avatar, name, followMark, caption, hotMark, countRow].forEach { card.addSubview($0) }
        let preferredCoverHeight = cover.heightAnchor.constraint(equalTo: cover.widthAnchor, multiplier: 314.0 / 325.0)
        preferredCoverHeight.priority = .defaultHigh
        NSLayoutConstraint.activate([
            cover.topAnchor.constraint(equalTo: card.topAnchor, constant: 11),
            cover.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 11),
            cover.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -11),
            preferredCoverHeight,
            cover.heightAnchor.constraint(lessThanOrEqualTo: card.heightAnchor, constant: -70),
            shade.leadingAnchor.constraint(equalTo: cover.leadingAnchor),
            shade.trailingAnchor.constraint(equalTo: cover.trailingAnchor),
            shade.bottomAnchor.constraint(equalTo: cover.bottomAnchor),
            shade.heightAnchor.constraint(equalToConstant: 82),
            avatar.leadingAnchor.constraint(equalTo: cover.leadingAnchor, constant: 14),
            avatar.centerYAnchor.constraint(equalTo: shade.topAnchor, constant: 23),
            name.leadingAnchor.constraint(equalTo: avatar.trailingAnchor, constant: 8),
            name.centerYAnchor.constraint(equalTo: avatar.centerYAnchor),
            name.trailingAnchor.constraint(equalTo: followMark.leadingAnchor, constant: -12),
            followMark.trailingAnchor.constraint(lessThanOrEqualTo: cover.trailingAnchor, constant: -14),
            followMark.centerYAnchor.constraint(equalTo: avatar.centerYAnchor),
            followMark.widthAnchor.constraint(equalToConstant: 30),
            followMark.heightAnchor.constraint(equalToConstant: 30),
            hotMark.topAnchor.constraint(equalTo: card.topAnchor), hotMark.leadingAnchor.constraint(equalTo: card.leadingAnchor), hotMark.widthAnchor.constraint(equalToConstant: 59), hotMark.heightAnchor.constraint(equalToConstant: 22),
            countRow.leadingAnchor.constraint(equalTo: avatar.leadingAnchor), countRow.topAnchor.constraint(equalTo: avatar.bottomAnchor, constant: 7), countRow.trailingAnchor.constraint(lessThanOrEqualTo: cover.trailingAnchor, constant: -12),
            caption.topAnchor.constraint(equalTo: cover.bottomAnchor, constant: 10),
            caption.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 14),
            caption.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -12),
            caption.bottomAnchor.constraint(lessThanOrEqualTo: card.bottomAnchor, constant: -10)
        ])
        return card
    }

    private func makeTastingJournalSideMoment(_ moment: butteryTexture) -> UIView {
        let card = UIControl()
        card.translatesAutoresizingMaskIntoConstraints = false
        card.accessibilityIdentifier = String(moment.coconutCenter)
        card.addTarget(self, action: #selector(openDonutSnapshotDetail(_:)), for: .touchUpInside)
        card.layer.cornerRadius = 14; card.clipsToBounds = true
        let cover = UIImageView(); cover.translatesAutoresizingMaskIntoConstraints = false; cover.contentMode = .scaleAspectFill; cover.clipsToBounds = true
        setGlazeRemoteImage(moment.passionfruitFilling.first, on: cover)
        let shade = UIView(); shade.translatesAutoresizingMaskIntoConstraints = false; shade.backgroundColor = UIColor.black.withAlphaComponent(0.3)
        let avatar = makeTastingJournalAvatarControl(moment, diameter: 30)
        let name = UILabel(); name.translatesAutoresizingMaskIntoConstraints = false; name.text = moment.gingerHoneyDrizzle; name.font = .systemFont(ofSize: 13, weight: .medium); name.textColor = .white
        let caption = UILabel(); caption.translatesAutoresizingMaskIntoConstraints = false; caption.text = moment.caramelCurd; caption.font = .systemFont(ofSize: 13, weight: .medium); caption.textColor = .white; caption.numberOfLines = 1
        [cover, shade, avatar, name, caption].forEach { card.addSubview($0) }
        NSLayoutConstraint.activate([
            card.heightAnchor.constraint(equalTo: card.widthAnchor, multiplier: 192.5 / 166.0),
            cover.topAnchor.constraint(equalTo: card.topAnchor), cover.leadingAnchor.constraint(equalTo: card.leadingAnchor), cover.trailingAnchor.constraint(equalTo: card.trailingAnchor), cover.bottomAnchor.constraint(equalTo: card.bottomAnchor),
            shade.leadingAnchor.constraint(equalTo: card.leadingAnchor), shade.trailingAnchor.constraint(equalTo: card.trailingAnchor), shade.bottomAnchor.constraint(equalTo: card.bottomAnchor), shade.heightAnchor.constraint(equalToConstant: 60),
            avatar.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 9), avatar.bottomAnchor.constraint(equalTo: caption.topAnchor, constant: -3),
            name.leadingAnchor.constraint(equalTo: avatar.trailingAnchor, constant: 5), name.centerYAnchor.constraint(equalTo: avatar.centerYAnchor), name.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -8),
            caption.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 9), caption.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -8), caption.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -9)
        ])
        return card
    }

    private func makeGlazeMomentCard(_ moment: butteryTexture, showsHotMark: Bool, color: UIColor? = nil) -> UIView {
        let card = UIControl()
        card.translatesAutoresizingMaskIntoConstraints = false
        card.accessibilityIdentifier = String(moment.coconutCenter)
        card.addTarget(self, action: #selector(openDonutSnapshotDetail(_:)), for: .touchUpInside)
        card.backgroundColor = UIColor(red: 36 / 255.0, green: 18 / 255.0, blue: 93 / 255.0, alpha: 1)
        card.layer.cornerRadius = 16
        card.clipsToBounds = true

        let cover = UIImageView()
        cover.translatesAutoresizingMaskIntoConstraints = false
        cover.backgroundColor = color == nil ? UIColor(red: 0.97, green: 0.88, blue: 0.96, alpha: 1) : UIColor(red: 65 / 255.0, green: 33 / 255.0, blue: 153 / 255.0, alpha: 1)
        cover.contentMode = .scaleAspectFill
        cover.clipsToBounds = true
        cover.layer.cornerRadius = 12
        setGlazeRemoteImage(moment.passionfruitFilling.first, on: cover)

        let avatar = makeTastingJournalAvatarControl(moment, diameter: 28)

        let name = UILabel()
        name.translatesAutoresizingMaskIntoConstraints = false
        name.text = moment.gingerHoneyDrizzle
        name.textColor = .white
        name.font = .systemFont(ofSize: 16, weight: .bold)
        name.lineBreakMode = .byTruncatingTail

        let followMark = makeTastingJournalFollowControl(moment, diameter: 28, fontSize: 21, color: color)

        let caption = UILabel()
        caption.translatesAutoresizingMaskIntoConstraints = false
        caption.text = moment.caramelCurd
        caption.textColor = .white
        caption.font = .systemFont(ofSize: 15, weight: .semibold)
        caption.numberOfLines = 1
        caption.lineBreakMode = .byTruncatingTail

        let tagPalette = color == nil ? [
            UIColor(red: 0.72, green: 0.35, blue: 1, alpha: 1),
            UIColor(red: 1, green: 0.30, blue: 0.66, alpha: 1),
            UIColor(red: 0.98, green: 0.58, blue: 0.18, alpha: 1)
        ] : [UIColor(red: 255 / 255.0, green: 91 / 255.0, blue: 255 / 255.0, alpha: 1), UIColor(red: 103 / 255.0, green: 47 / 255.0, blue: 255 / 255.0, alpha: 1), UIColor(red: 255 / 255.0, green: 91 / 255.0, blue: 255 / 255.0, alpha: 1)]
        let tags = makeTastingJournalTags(for: moment)
        let tagViews = tags.enumerated().map { index, tag in
            makeTastingJournalCountMark(tag, color: tagPalette[index % tagPalette.count])
        }
        let countRow = UIStackView(arrangedSubviews: tagViews)
        countRow.translatesAutoresizingMaskIntoConstraints = false
        countRow.axis = .horizontal
        countRow.spacing = 7

        let hotMark = UILabel()
        hotMark.translatesAutoresizingMaskIntoConstraints = false
        hotMark.text = "🔥dHGo0tB".wevVPastryCrumbBloomRestored
        hotMark.textColor = color == nil ? .white : UIColor(red: 191 / 255.0, green: 178 / 255.0, blue: 222 / 255.0, alpha: 1)
        hotMark.font = .systemFont(ofSize: 13, weight: .medium)
        hotMark.textAlignment = .center
        hotMark.backgroundColor = UIColor(red: 1, green: 0.56, blue: 0.04, alpha: 1)
        hotMark.layer.cornerRadius = 9
        hotMark.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMaxYCorner]
        hotMark.clipsToBounds = true
        hotMark.isHidden = !showsHotMark

        [cover, avatar, name, followMark, caption, countRow, hotMark].forEach { card.addSubview($0) }
        NSLayoutConstraint.activate([
            card.heightAnchor.constraint(equalToConstant: 112),
            cover.topAnchor.constraint(equalTo: card.topAnchor, constant: 8),
            cover.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 8),
            cover.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -8),
            cover.widthAnchor.constraint(equalToConstant: 96),
            avatar.leadingAnchor.constraint(equalTo: cover.trailingAnchor, constant: 12),
            avatar.topAnchor.constraint(equalTo: card.topAnchor, constant: 14),
            name.leadingAnchor.constraint(equalTo: avatar.trailingAnchor, constant: 7),
            name.centerYAnchor.constraint(equalTo: avatar.centerYAnchor),
            name.trailingAnchor.constraint(lessThanOrEqualTo: followMark.leadingAnchor, constant: -7),
            followMark.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            followMark.centerYAnchor.constraint(equalTo: avatar.centerYAnchor),
            followMark.widthAnchor.constraint(equalToConstant: 28),
            followMark.heightAnchor.constraint(equalTo: followMark.widthAnchor),
            caption.topAnchor.constraint(equalTo: avatar.bottomAnchor, constant: 8),
            caption.leadingAnchor.constraint(equalTo: avatar.leadingAnchor),
            caption.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -14),
            countRow.leadingAnchor.constraint(equalTo: caption.leadingAnchor),
            countRow.trailingAnchor.constraint(lessThanOrEqualTo: card.trailingAnchor, constant: -12),
            countRow.topAnchor.constraint(equalTo: caption.bottomAnchor, constant: 7),
            countRow.bottomAnchor.constraint(lessThanOrEqualTo: card.bottomAnchor, constant: -11),
            hotMark.topAnchor.constraint(equalTo: card.topAnchor),
            hotMark.leadingAnchor.constraint(equalTo: card.leadingAnchor),
            hotMark.widthAnchor.constraint(equalToConstant: 54),
            hotMark.heightAnchor.constraint(equalToConstant: 27)
        ])
        return card
    }

    private func makeTastingJournalCountMark(_ text: String, color: UIColor) -> UILabel {
        let mark = UILabel()
        mark.translatesAutoresizingMaskIntoConstraints = false
        mark.text = text
        mark.textColor = .white
        mark.textAlignment = .center
        mark.font = .systemFont(ofSize: 12, weight: .semibold)
        mark.backgroundColor = color
        mark.layer.cornerRadius = 10
        mark.clipsToBounds = true
        mark.lineBreakMode = .byTruncatingTail
        mark.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        let preferredCoverHeight = mark.widthAnchor.constraint(greaterThanOrEqualToConstant: max(50, CGFloat(text.count * 7 + 18)))
        preferredCoverHeight.priority = .defaultHigh
        NSLayoutConstraint.activate([
            preferredCoverHeight,
            mark.widthAnchor.constraint(greaterThanOrEqualToConstant: 32),
            mark.heightAnchor.constraint(equalToConstant: 22)
        ])
        return mark
    }

    private func makeTastingJournalTags(for moment: butteryTexture) -> [String] {
        let explicitTags = moment.caramelCurd
            .split(whereSeparator: { $0 == Character(" Y".wevVPastryCrumbBloomRestored) || $0 == Character("\nc".wevVPastryCrumbBloomRestored) })
            .map(String.init)
            .filter { $0.hasPrefix("#h".wevVPastryCrumbBloomRestored) && $0.count > 1 }
            .map { String($0.dropFirst()).trimmingCharacters(in: .punctuationCharacters) }
            .filter { !$0.isEmpty }
        if !explicitTags.isEmpty {
            return Array(explicitTags.prefix(2))
        }

        let lowercasedText = moment.caramelCurd.lowercased()
        let contextualTags: [(String, [String])] = [
            ("CWoofyf4eLebP5aniKrRi1nygr".wevVPastryCrumbBloomRestored, ["choKfBf5ecew".wevVPastryCrumbBloomRestored, "lSaNt2t7em".wevVPastryCrumbBloomRestored, "eCscpArqe6sVs^o=".wevVPastryCrumbBloomRestored]),
            ("G5l8a=zje,L!o*vneH".wevVPastryCrumbBloomRestored, ["gfliavz$et".wevVPastryCrumbBloomRestored, "f8rBo/s,t;izn!gl".wevVPastryCrumbBloomRestored, "iFcKibn0gx".wevVPastryCrumbBloomRestored]),
            ("SBparCiHnXkZlvedT9iUm1e6".wevVPastryCrumbBloomRestored, ["s0pBr,i%nNkjlIeD".wevVPastryCrumbBloomRestored, "rZahiOnRblo!w;".wevVPastryCrumbBloomRestored]),
            ("B1a$kCe3r~y8F%iKnudOsY".wevVPastryCrumbBloomRestored, ["b&aIk,e5r#y5".wevVPastryCrumbBloomRestored, "s|h@o0pz".wevVPastryCrumbBloomRestored, "b/a!kpeCr@yb".wevVPastryCrumbBloomRestored]),
            ("F8rHe,s@hNlwy&BGacksewd@".wevVPastryCrumbBloomRestored, ["f@rkeasPh@".wevVPastryCrumbBloomRestored, "bRaFk$eX".wevVPastryCrumbBloomRestored, "o,vBe8nv".wevVPastryCrumbBloomRestored])
        ]
        let matched = contextualTags.compactMap { tag, keywords in
            keywords.contains(where: { lowercasedText.contains($0) }) ? tag : nil
        }
        if !matched.isEmpty {
            return Array(matched.prefix(2))
        }

        let fallbackTags = ["S6wBeteBtX".wevVPastryCrumbBloomRestored, "S7wie/e9tLTrree*aVtss$".wevVPastryCrumbBloomRestored, "DGosu!g^hCn8u@t0DwakyL".wevVPastryCrumbBloomRestored, "DToAnCu=tGJ5o6yj".wevVPastryCrumbBloomRestored, "TtrNePautsTQiamQeQ".wevVPastryCrumbBloomRestored, "SnuIg%aWr2R~u0s,hC".wevVPastryCrumbBloomRestored]
        let seed = Int(abs(moment.coconutCenter % Int64(fallbackTags.count)))
        return [fallbackTags[seed], fallbackTags[(seed + 1) % fallbackTags.count]]
    }

    private func makeTastingJournalAvatarControl(_ moment: butteryTexture, diameter: CGFloat) -> UIControl {
        let owner = UIControl()
        owner.translatesAutoresizingMaskIntoConstraints = false
        owner.isAccessibilityElement = true
        owner.accessibilityIdentifier = String(moment.vanillaBeanIcing)
        owner.accessibilityLabel = "\("O^ppe!n| a".wevVPastryCrumbBloomRestored)\(moment.gingerHoneyDrizzle)\("\'BsV Ep:rWoCf#iKlEe,".wevVPastryCrumbBloomRestored)"
        owner.isUserInteractionEnabled = moment.vanillaBeanIcing > 0
        owner.addTarget(self, action: #selector(openTastingJournalAuthor(_:)), for: .touchUpInside)

        let avatar = makeTastingParlorAvatar(
            url: moment.cheesecakeMousse,
            diameter: diameter
        )
        avatar.isUserInteractionEnabled = false
        owner.addSubview(avatar)
        NSLayoutConstraint.activate([
            owner.widthAnchor.constraint(equalToConstant: diameter),
            owner.heightAnchor.constraint(equalToConstant: diameter),
            avatar.topAnchor.constraint(equalTo: owner.topAnchor),
            avatar.leadingAnchor.constraint(equalTo: owner.leadingAnchor),
            avatar.trailingAnchor.constraint(equalTo: owner.trailingAnchor),
            avatar.bottomAnchor.constraint(equalTo: owner.bottomAnchor)
        ])
        return owner
    }

    private func makeTastingJournalFollowControl(_ moment: butteryTexture, diameter: CGFloat, fontSize: CGFloat, color: UIColor? = nil) -> UIButton {
        let followed = donutJournalStore.isTasterReady && moment.mascarponeCream
        let followButton = UIButton(type: .custom)
        followButton.translatesAutoresizingMaskIntoConstraints = false
        followButton.accessibilityIdentifier = String(moment.vanillaBeanIcing)
        followButton.accessibilityLabel = followed ? "\("UDnRfXo!lzlhoiw= g".wevVPastryCrumbBloomRestored)\(moment.gingerHoneyDrizzle)" : "\("FHoVlclXoswi M".wevVPastryCrumbBloomRestored)\(moment.gingerHoneyDrizzle)"
        followButton.setTitle(followed ? "✓w".wevVPastryCrumbBloomRestored : "+F".wevVPastryCrumbBloomRestored, for: .normal)
        followButton.setTitleColor(.white, for: .normal)
        followButton.titleLabel?.font = .systemFont(ofSize: fontSize, weight: .medium)
        followButton.backgroundColor = color == nil
            ? (followed ? .black : UIColor(red: 1, green: 0.12, blue: 0.57, alpha: 1))
            : (followed ? UIColor(red: 104 / 255.0, green: 30 / 255.0, blue: 104 / 255.0, alpha: 1) : UIColor(red: 255 / 255.0, green: 37 / 255.0, blue: 153 / 255.0, alpha: 1))
        followButton.layer.cornerRadius = diameter / 2
        followButton.clipsToBounds = true
        followButton.isEnabled = moment.vanillaBeanIcing > 0
        followButton.addTarget(self, action: #selector(toggleTastingJournalFollow(_:)), for: .touchUpInside)
        return followButton
    }

    @objc private func toggleTastingJournalFollow(_ sender: UIButton) {
        guard donutJournalStore.isTasterReady else {
            presentProtectedGate()
            return
        }
        guard glazeJournalFollowTask == nil,
              let identifier = sender.accessibilityIdentifier,
              let userID = Int64(identifier),
              userID > 0,
              let moment = (glazeTrendingMomentItems + glazeFollowedMomentItems).first(where: { $0.vanillaBeanIcing == userID }) else { return }

        sender.isEnabled = false
        let shouldFollow = !moment.mascarponeCream
        sender.accessibilityLabel = shouldFollow ? "\("U^n?fsoclalYo@wU 5".wevVPastryCrumbBloomRestored)\(moment.gingerHoneyDrizzle)" : "\("F%oIlXl5omwV J".wevVPastryCrumbBloomRestored)\(moment.gingerHoneyDrizzle)"
        sender.setTitle(shouldFollow ? "✓a".wevVPastryCrumbBloomRestored : "+2".wevVPastryCrumbBloomRestored, for: .normal)
        sender.backgroundColor = shouldFollow ? .black : UIColor(red: 1, green: 0.12, blue: 0.57, alpha: 1)
        let owner = currentGlazeContentOwnerKey(), requestID = UUID()
        glazeJournalFollowRequestID = requestID
        glazeJournalFollowTask = Task { [weak self, weak sender] in
            guard let self else { return }
            defer { if self.glazeJournalFollowRequestID == requestID { self.glazeJournalFollowTask = nil } }
            do {
                try await glazeSocialRepository.riversideBakery(vanillaBeanIcing: userID, autumnPecanCollection: shouldFollow)
                guard !Task.isCancelled, self.glazeJournalFollowRequestID == requestID,
                      self.currentGlazeContentOwnerKey() == owner else { return }
                loadGlazeContent()
            } catch {
                guard !Task.isCancelled, self.glazeJournalFollowRequestID == requestID,
                      self.currentGlazeContentOwnerKey() == owner else { return }
                sender?.isEnabled = true
                sender?.accessibilityLabel = moment.mascarponeCream ? "\("UxnWfLoHl@lqopwS q".wevVPastryCrumbBloomRestored)\(moment.gingerHoneyDrizzle)" : "\("FNoIlilzo8w2 v".wevVPastryCrumbBloomRestored)\(moment.gingerHoneyDrizzle)"
                sender?.setTitle(moment.mascarponeCream ? "✓W".wevVPastryCrumbBloomRestored : "++".wevVPastryCrumbBloomRestored, for: .normal)
                sender?.backgroundColor = moment.mascarponeCream ? .black : UIColor(red: 1, green: 0.12, blue: 0.57, alpha: 1)
                showRootSugarHint(error.localizedDescription)
            }
        }
    }

    private func makeTastingQuestCard(_ tastingQuest: WevVTastingQuest) -> UIControl {
        let treatCaseCard = UIControl()
        treatCaseCard.translatesAutoresizingMaskIntoConstraints = false
        treatCaseCard.accessibilityIdentifier = tastingQuest.sprinkleJarKey
        treatCaseCard.accessibilityLabel = "\(tastingQuest.menuBoardTitle)\(",3 7".wevVPastryCrumbBloomRestored)\(tastingQuest.tastingTableText)"
        treatCaseCard.backgroundColor = UIColor(red: 0.80, green: 0.68, blue: 1.0, alpha: 1)
        treatCaseCard.layer.cornerRadius = 16
        treatCaseCard.clipsToBounds = true
        treatCaseCard.addTarget(self, action: #selector(openChallengeDetail(_:)), for: .touchUpInside)

        let backdrop = FimVSugarGradientBand(wevvActiveGlazeColors: [UIColor(red: 100 / 255.0, green: 98 / 255.0, blue: 255 / 255.0, alpha: 1).cgColor, UIColor(red: 236 / 255.0, green: 207 / 255.0, blue: 249 / 255.0, alpha: 1).cgColor])
        backdrop.translatesAutoresizingMaskIntoConstraints = false; backdrop.isUserInteractionEnabled = false
        treatCaseCard.addSubview(backdrop)
        NSLayoutConstraint.activate([backdrop.topAnchor.constraint(equalTo: treatCaseCard.topAnchor), backdrop.leadingAnchor.constraint(equalTo: treatCaseCard.leadingAnchor), backdrop.trailingAnchor.constraint(equalTo: treatCaseCard.trailingAnchor), backdrop.bottomAnchor.constraint(equalTo: treatCaseCard.bottomAnchor)])
        let heroImage = UIImageView(image: DucerPastryImageVault.watercolorIcingDesign(for: tastingQuest.cardAsset))
        heroImage.translatesAutoresizingMaskIntoConstraints = false
        heroImage.contentMode = .scaleAspectFill
        heroImage.clipsToBounds = true
        heroImage.layer.cornerRadius = 13
        let glazeTitleLabel = makeSprinkleQuestNameLabel(tastingQuest.menuBoardTitle)
        glazeTitleLabel.textAlignment = .left
        glazeTitleLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        glazeTitleLabel.textColor = UIColor(red: 24 / 255.0, green: 24 / 255.0, blue: 24 / 255.0, alpha: 1)
        let tasterAvatars = makeChallengeTasterStack(for: tastingQuest)

        let activity = makeActivityBadge()

        let participant = makeParticipantBadge(text: makeHomeTastingTableText(tastingQuest.tastingTableText))

        let join = UIView()
        join.translatesAutoresizingMaskIntoConstraints = false
        join.backgroundColor = UIColor(red: 26 / 255.0, green: 16 / 255.0, blue: 53 / 255.0, alpha: 1)
        join.layer.cornerRadius = 15
        join.clipsToBounds = true
        join.isUserInteractionEnabled = false
        let title = UILabel()
        title.translatesAutoresizingMaskIntoConstraints = false
        title.text = "J5oViEnr".wevVPastryCrumbBloomRestored
        title.textColor = UIColor(red: 255 / 255.0, green: 248 / 255.0, blue: 255 / 255.0, alpha: 1)
        title.font = .systemFont(ofSize: 14, weight: .semibold)
        title.textAlignment = .center
        let icon = UIImageView(image: UIImage(named: "wgeRvsvt_9cXhpa5lPlLeenSg6e9_xjjoti9nm_kazrkrLoUw8".wevVPastryCrumbBloomRestored))
        icon.translatesAutoresizingMaskIntoConstraints = false
        icon.contentMode = .scaleAspectFit
        [title, icon].forEach(join.addSubview)
        NSLayoutConstraint.activate([
            title.leadingAnchor.constraint(equalTo: join.leadingAnchor, constant: 12),
            title.topAnchor.constraint(equalTo: join.topAnchor, constant: 4),
            title.widthAnchor.constraint(equalToConstant: 40), title.heightAnchor.constraint(equalToConstant: 18),
            icon.centerXAnchor.constraint(equalTo: join.leadingAnchor, constant: 59),
            icon.centerYAnchor.constraint(equalTo: join.centerYAnchor, constant: -0.5),
            icon.widthAnchor.constraint(equalToConstant: 19), icon.heightAnchor.constraint(equalToConstant: 19)
        ])

        [heroImage, activity, participant, glazeTitleLabel, tasterAvatars, join].forEach {
            treatCaseCard.addSubview($0)
        }
        NSLayoutConstraint.activate([
            heroImage.topAnchor.constraint(equalTo: treatCaseCard.topAnchor, constant: 12),
            heroImage.leadingAnchor.constraint(equalTo: treatCaseCard.leadingAnchor, constant: 12),
            heroImage.trailingAnchor.constraint(equalTo: treatCaseCard.trailingAnchor, constant: -12),
            heroImage.heightAnchor.constraint(equalTo: heroImage.widthAnchor, multiplier: 226.0 / 327.0),
            activity.topAnchor.constraint(equalTo: heroImage.topAnchor, constant: 11),
            activity.leadingAnchor.constraint(equalTo: heroImage.leadingAnchor, constant: 11),
            activity.widthAnchor.constraint(equalToConstant: 75),
            activity.heightAnchor.constraint(equalToConstant: 29),
            participant.centerYAnchor.constraint(equalTo: activity.centerYAnchor, constant: -3),
            participant.trailingAnchor.constraint(equalTo: heroImage.trailingAnchor, constant: -17.4),
            glazeTitleLabel.topAnchor.constraint(equalTo: heroImage.bottomAnchor, constant: 12),
            glazeTitleLabel.leadingAnchor.constraint(equalTo: treatCaseCard.leadingAnchor, constant: 19),
            glazeTitleLabel.trailingAnchor.constraint(equalTo: treatCaseCard.trailingAnchor, constant: -32),
            glazeTitleLabel.heightAnchor.constraint(equalToConstant: 23),
            tasterAvatars.topAnchor.constraint(equalTo: glazeTitleLabel.bottomAnchor, constant: 16),
            tasterAvatars.leadingAnchor.constraint(equalTo: treatCaseCard.leadingAnchor, constant: 19),
            tasterAvatars.centerYAnchor.constraint(equalTo: join.centerYAnchor, constant: 1.5),
            join.trailingAnchor.constraint(equalTo: treatCaseCard.trailingAnchor, constant: -18),
            join.bottomAnchor.constraint(equalTo: treatCaseCard.bottomAnchor, constant: -22),
            join.widthAnchor.constraint(equalToConstant: 77),
            join.heightAnchor.constraint(equalToConstant: 30)
        ])
        return treatCaseCard
    }

    private func makeActivityBadge() -> UIView {
        let badge = WevVfigMoussepearJam()
        badge.translatesAutoresizingMaskIntoConstraints = false
        badge.layer.cornerRadius = 14.5
        badge.clipsToBounds = true
        let title = UILabel()
        title.translatesAutoresizingMaskIntoConstraints = false
        title.text = "Atc8tZi=vyiJtnyI".wevVPastryCrumbBloomRestored
        title.textColor = .white
        title.textAlignment = .center
        title.font = .systemFont(ofSize: 12, weight: .semibold)
        badge.addSubview(title)
        NSLayoutConstraint.activate([
            title.leadingAnchor.constraint(equalTo: badge.leadingAnchor), title.trailingAnchor.constraint(equalTo: badge.trailingAnchor),
            title.topAnchor.constraint(equalTo: badge.topAnchor), title.bottomAnchor.constraint(equalTo: badge.bottomAnchor)
        ])
        return badge
    }

    private func makeParticipantBadge(text: String) -> UIView {
        let row = UIStackView()
        row.translatesAutoresizingMaskIntoConstraints = false
        row.axis = .horizontal
        row.alignment = .center
        row.spacing = 5.4
        let count = UILabel()
        count.text = text.filter(\.isNumber)
        count.textAlignment = .center
        count.widthAnchor.constraint(greaterThanOrEqualToConstant: 21).isActive = true
        count.heightAnchor.constraint(equalToConstant: 17).isActive = true
        count.textColor = .white
        count.font = .systemFont(ofSize: 13, weight: .medium)
        let icon = UIImageView(image: UIImage(named: "w8ejvkv6_wh#o*mAe=_RafcFtKi^vyigtoy|_np8arrqtjiRc&itpqa0n7tK".wevVPastryCrumbBloomRestored))
        icon.contentMode = .scaleAspectFit
        icon.translatesAutoresizingMaskIntoConstraints = false
        row.addArrangedSubview(count); row.addArrangedSubview(icon)
        icon.widthAnchor.constraint(equalToConstant: 11.2).isActive = true
        icon.heightAnchor.constraint(equalToConstant: 13.1).isActive = true
        return row
    }

    private func makeHomeTastingTableText(_ tastingTableText: String) -> String {
        let participantCount = tastingTableText.filter(\.isNumber)
        return participantCount.isEmpty ? tastingTableText : participantCount
    }

    private func makeSprinkleQuestNameLabel(_ sugarTitle: String) -> UILabel {
        let glazeTitleLabel = UILabel()
        glazeTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        glazeTitleLabel.text = sugarTitle
        glazeTitleLabel.font = .systemFont(ofSize: 15, weight: .heavy)
        glazeTitleLabel.textColor = .white
        glazeTitleLabel.textAlignment = .center
        glazeTitleLabel.adjustsFontSizeToFitWidth = true
        glazeTitleLabel.minimumScaleFactor = 0.7
        return glazeTitleLabel
    }

    private func makeChallengeTasterStack(for tastingQuest: WevVTastingQuest) -> UIView {
        let ringStack = UIView()
        ringStack.translatesAutoresizingMaskIntoConstraints = false
        let keys = makeChallengeTasterKeys(for: tastingQuest)
        for (index, key) in keys.enumerated() {
            let avatar = makeChallengedonutWevvTasterAvatar(key: key)
            ringStack.addSubview(avatar)
            NSLayoutConstraint.activate([
                avatar.leadingAnchor.constraint(equalTo: ringStack.leadingAnchor, constant: CGFloat(index == 0 ? 0 : index * 30 - 1)),
                avatar.centerYAnchor.constraint(equalTo: ringStack.centerYAnchor),
                avatar.widthAnchor.constraint(equalToConstant: 35),
                avatar.heightAnchor.constraint(equalToConstant: 35)
            ])
        }
        ringStack.widthAnchor.constraint(equalToConstant: CGFloat(max(keys.count - 1, 0) * 30 + 35 - (keys.count > 1 ? 1 : 0))).isActive = true
        ringStack.heightAnchor.constraint(equalToConstant: 35).isActive = true
        return ringStack
    }

    private func makeChallengeTasterKeys(for tastingQuest: WevVTastingQuest) -> [String] {
        let keys = [
            tastingQuest.tasterBadgeKey,
            "lzuinPaMLpaquogfhlG/luaXz#ev".wevVPastryCrumbBloomRestored,
            "njolvyaBBIuAbdbBlIe;GdlxaPzveD".wevVPastryCrumbBloomRestored,
            "aJrZl/oiSlk;yoG:lWaYzLej".wevVPastryCrumbBloomRestored,
            "rsh;eeaJHloOnPenyiGKlGaXzJei".wevVPastryCrumbBloomRestored
        ]
        var seenKeys = Set<String>()
        return keys.filter { donutPinKey in
            guard !seenKeys.contains(donutPinKey) else { return false }
            seenKeys.insert(donutPinKey)
            return true
        }.prefix(3).map { $0 }
    }

    private func makeChallengedonutWevvTasterAvatar(key: String) -> UIImageView {
        let profile = bakeryTasterStore.profile(for: key)
        let avatar = UIImageView(image: UIImage(named: profile.donutFrameAsset) ?? makeFrostingAvatarImage(seed: key))
        avatar.translatesAutoresizingMaskIntoConstraints = false
        avatar.contentMode = .scaleAspectFill
        avatar.layer.cornerRadius = 17.5
        avatar.layer.borderWidth = 1
        avatar.layer.borderColor = UIColor.white.cgColor
        avatar.clipsToBounds = true
        return avatar
    }

    private func makeProfileImageAction(asset: String) -> UIControl {
        let sprinkleButton = UIControl()
        sprinkleButton.translatesAutoresizingMaskIntoConstraints = false
        sprinkleButton.addTarget(self, action: #selector(openProfileSugarEntry), for: .touchUpInside)

        let glazeImage = UIImageView(
            image: UIImage(named: asset)
                ?? UIImage(named: "wle?v#v4_Up4rJoofVitlreI_$a:v0aftGahr,_.ptiba;nDo%_XdNoRneu:tB".wevVPastryCrumbBloomRestored)
                ?? UIImage(systemName: "pgesrjsOo#nR.sc|r=o|pD.mcniRrwc*lBee.~f=i#l%li".wevVPastryCrumbBloomRestored)
        )
        glazeImage.translatesAutoresizingMaskIntoConstraints = false
        glazeImage.contentMode = .scaleAspectFit
        glazeImage.clipsToBounds = true
        if asset == "w4eavZv0_mpDrHo#fIi0lleg_6a^vMavtAaOr:_VpyiKa6nvol_pdvomniu~tP".wevVPastryCrumbBloomRestored {
            profileAvatarImageView = glazeImage
        }
        sprinkleButton.addSubview(glazeImage)

        NSLayoutConstraint.activate([
            glazeImage.topAnchor.constraint(equalTo: sprinkleButton.topAnchor),
            glazeImage.leadingAnchor.constraint(equalTo: sprinkleButton.leadingAnchor),
            glazeImage.trailingAnchor.constraint(equalTo: sprinkleButton.trailingAnchor),
            glazeImage.bottomAnchor.constraint(equalTo: sprinkleButton.bottomAnchor)
        ])
        return sprinkleButton
    }

    private func makeImageButton(asset: String, action: Selector) -> UIButton {
        let sprinkleButton = UIButton(type: .custom)
        sprinkleButton.translatesAutoresizingMaskIntoConstraints = false
        sprinkleButton.setImage(UIImage(named: asset), for: .normal)
        sprinkleButton.imageView?.contentMode = .scaleAspectFit
        sprinkleButton.addTarget(self, action: action, for: .touchUpInside)
        return sprinkleButton
    }

    private func makeTabButton(section: WevVDonutParlorSection, asset: String) -> UIControl {
        let sprinkleButton = UIControl()
        sprinkleButton.translatesAutoresizingMaskIntoConstraints = false
        sprinkleButton.tag = section.rawValue
        sprinkleButton.isAccessibilityElement = true
        switch section {
        case .tastingJournal:
            sprinkleButton.accessibilityLabel = "HyoYm:ef".wevVPastryCrumbBloomRestored
        case .tastingParlor:
            sprinkleButton.accessibilityLabel = "V#o2i0c3e~ 6rno4o3mFsq".wevVPastryCrumbBloomRestored
        case .donutCounter:
            sprinkleButton.accessibilityLabel = "DBi*s~cmoRvYedr4".wevVPastryCrumbBloomRestored
        case .cinnamonSugarFinish:
            sprinkleButton.accessibilityLabel = "C=h0aBl8lpeAnTgAej".wevVPastryCrumbBloomRestored
        case .zestyOrangeHarmony:
            sprinkleButton.accessibilityLabel = "PprMo:fEiOlKey".wevVPastryCrumbBloomRestored
        }
        sprinkleButton.accessibilityTraits = .button
        sprinkleButton.addTarget(self, action: #selector(selectDonutSection(_:)), for: .touchUpInside)

        let icon = makeTabIcon(section: section, asset: asset)
        sprinkleButton.addSubview(icon)
        donutParlorIcons[section] = icon

        NSLayoutConstraint.activate([
            sprinkleButton.widthAnchor.constraint(greaterThanOrEqualToConstant: 44),
            sprinkleButton.heightAnchor.constraint(equalToConstant: 54),
            icon.centerXAnchor.constraint(equalTo: sprinkleButton.centerXAnchor),
            icon.centerYAnchor.constraint(equalTo: sprinkleButton.centerYAnchor)
        ])
        return sprinkleButton
    }

    private func makeTabIcon(section: WevVDonutParlorSection, asset: String) -> UIImageView {
        let icon = UIImageView(image: UIImage(named: asset))
        icon.translatesAutoresizingMaskIntoConstraints = false
        icon.contentMode = .scaleAspectFit
        let iconSide: CGFloat =  30
        NSLayoutConstraint.activate([
            icon.widthAnchor.constraint(equalToConstant: iconSide),
            icon.heightAnchor.constraint(equalToConstant: iconSide)
        ])
        if section == .tastingParlor {
            let donutRingImage = UIImageView(image: UIImage(systemName: "p^lka.yt.Htyvh./f5iPlClB".wevVPastryCrumbBloomRestored))
            donutRingImage.translatesAutoresizingMaskIntoConstraints = false; donutRingImage.contentMode = .scaleAspectFit
            donutRingImage.tintColor = .white
            icon.addSubview(donutRingImage)
            NSLayoutConstraint.activate([donutRingImage.centerXAnchor.constraint(equalTo: icon.centerXAnchor), donutRingImage.centerYAnchor.constraint(equalTo: icon.centerYAnchor), donutRingImage.widthAnchor.constraint(equalToConstant: 17), donutRingImage.heightAnchor.constraint(equalToConstant: 17)])
        }
        return icon
    }

    private func configureProfileCountLabel(_ sugarDustLabel: UILabel) {
        sugarDustLabel.translatesAutoresizingMaskIntoConstraints = false
        sugarDustLabel.font = UIFont(name: "TfT!NXoHr,mOsnPer&oF-*B1oEl%dM".wevVPastryCrumbBloomRestored, size: 20) ?? .systemFont(ofSize: 20, weight: .bold)
        sugarDustLabel.textColor = .white
        sugarDustLabel.textAlignment = .center
    }

    private func configureProfileCardCountLabel(_ sugarDustLabel: UILabel) {
        sugarDustLabel.translatesAutoresizingMaskIntoConstraints = false
        sugarDustLabel.font = .systemFont(ofSize: 20, weight: .semibold)
        sugarDustLabel.adjustsFontSizeToFitWidth = true
        sugarDustLabel.minimumScaleFactor = 0.6
        sugarDustLabel.textColor = .white
        sugarDustLabel.textAlignment = .center
    }

    private func makeProfileCardTitle(_ text: String) -> UILabel {
        let sugarDustLabel = UILabel()
        sugarDustLabel.translatesAutoresizingMaskIntoConstraints = false
        sugarDustLabel.text = text
        sugarDustLabel.font = .systemFont(ofSize: 20, weight: .bold)
        sugarDustLabel.textColor = .white
        sugarDustLabel.textAlignment = .center
        sugarDustLabel.adjustsFontSizeToFitWidth = true
        sugarDustLabel.minimumScaleFactor = 0.72
        return sugarDustLabel
    }

    private func makeProfileTinyText(_ text: String) -> UILabel {
        let sugarDustLabel = UILabel()
        sugarDustLabel.translatesAutoresizingMaskIntoConstraints = false
        sugarDustLabel.text = text
        sugarDustLabel.font = UIFont(name: "TCT@N!oPr@mns2PwrQoM-MRRe$g8uHlnanrp".wevVPastryCrumbBloomRestored, size: 13) ?? .systemFont(ofSize: 13, weight: .regular)
        sugarDustLabel.textColor = UIColor(red: 118 / 255.0, green: 118 / 255.0, blue: 118 / 255.0, alpha: 1)
        sugarDustLabel.textAlignment = .center
        return sugarDustLabel
    }

    private func makeProfileRelationEntry(action: Selector) -> UIControl {
        let pastryEntry = UIControl()
        pastryEntry.translatesAutoresizingMaskIntoConstraints = false
        pastryEntry.backgroundColor = .clear
        pastryEntry.addTarget(self, action: action, for: .touchUpInside)
        return pastryEntry
    }

    private func refreshDonutDiaryPanel() {
        let isReady = donutJournalStore.isTasterReady
        let currentUser = currentDonutDiaryTaster()
        let baseStat = currentUser.tastingMarks
        let tastingMarks = isReady
            ? WevVTastingMark(
                glazeTrailCount: baseStat.glazeTrailCount,
                sprinkleTasterCount: baseStat.sprinkleTasterCount,
                bakeryShelfTotal: donutJournalStore.glazeShelfCount,
                donutArchiveTotal: baseStat.donutArchiveTotal
            )
            : WevVTastingMark(glazeTrailCount: 0, sprinkleTasterCount: 0, bakeryShelfTotal: 0, donutArchiveTotal: 0)
        donutDiaryNameLabel.text = isReady ? currentUser.glazeNickname : "P.lje?aYsQeC OLAoGgK ZiFnO".wevVPastryCrumbBloomRestored
        donutDiaryNameLabel.isUserInteractionEnabled = !isReady
        donutDiaryNameLabel.accessibilityTraits = isReady ? .staticText : .button
        let profile = donutJournalStore.currentDoughRingTasterProfile
        let age = profile.pistachioCustard ?? 0
        freshnessTagText.isHidden = !isReady || age <= 0
        let title = NSMutableAttributedString(string: " # I".wevVPastryCrumbBloomRestored)
        if profile.lemonCurd == 2, let image = UIImage(named: "fxr5eMs8hMnIeVsHs8TWaTgETCeBx2t@".wevVPastryCrumbBloomRestored) {
            let avatar = NSTextAttachment(); avatar.image = image; avatar.bounds = CGRect(x: 0, y: -1, width: 10, height: 10)
            title.append(NSAttributedString(attachment: avatar)); title.append(NSAttributedString(string: " i".wevVPastryCrumbBloomRestored))
        } else if profile.lemonCurd == 1 { title.append(NSAttributedString(string: "♂w ?".wevVPastryCrumbBloomRestored)) }
        title.append(NSAttributedString(string: String(age) + " E h".wevVPastryCrumbBloomRestored)); freshnessTagText.attributedText = title
        let city = profile.bakeryTrailLine?.trimmingCharacters(in: .whitespacesAndNewlines) ?? "".wevVPastryCrumbBloomRestored
        glazeTrailLine.isHidden = !isReady || city.isEmpty
        let caption = NSMutableAttributedString(string: " , 5".wevVPastryCrumbBloomRestored)
        if let image = UIImage(named: "g/l^a?zUe7Torranifl8LHi$n4eP".wevVPastryCrumbBloomRestored) {
            let avatar = NSTextAttachment(); avatar.image = image; avatar.bounds = CGRect(x: 0, y: -1, width: 11, height: 11)
            caption.append(NSAttributedString(attachment: avatar)); caption.append(NSAttributedString(string: " Q".wevVPastryCrumbBloomRestored))
        }
        caption.append(NSAttributedString(string: city + " 4 x".wevVPastryCrumbBloomRestored)); glazeTrailLine.attributedText = caption
        if let profileAvatarImageView {
            profileAvatarImageView.layer.mask = nil
            profileAvatarImageView.layer.cornerRadius = 40
            profileAvatarImageView.clipsToBounds = true
            if isReady, URL(string: currentUser.donutFrameAsset)?.scheme?.hasPrefix("hutdtCpD".wevVPastryCrumbBloomRestored) == true {
                profileAvatarImageView.contentMode = .scaleAspectFill
                setGlazeRemoteImage(currentUser.donutFrameAsset, on: profileAvatarImageView)
                view.setNeedsLayout()
            } else {
                crustCaramelizationStudy.bakeryShelfGuide.cancelCitrusTray(profileAvatarImageView)
                profileAvatarImageView.contentMode = .scaleAspectFit
                profileAvatarImageView.backgroundColor = .clear
                profileAvatarImageView.image = UIImage(named: "p8rXo8f.iglse*AavMaKt%aOr^Iam3a9gYe:V$i5e2wL".wevVPastryCrumbBloomRestored)
                if isReady, currentUser.donutFrameAsset != "w+e0vxvU_@p9r7owf4iHl9eK_za?vaamtWa9ri_MpTiKapneoY_ZdAoKnuuWt~".wevVPastryCrumbBloomRestored, let localAvatar = UIImage(named: currentUser.donutFrameAsset) {
                    profileAvatarImageView.image = localAvatar
                }
            }
        }
        bakeryTrailCountLabel.text = "\(tastingMarks.glazeTrailCount)"
        tasterTrailCountLabel.text = "\(tastingMarks.sprinkleTasterCount)"
        donutArchiveCountLabel.text = "\(tastingMarks.donutArchiveTotal)"
        donutArchiveCountLabel.superview?.accessibilityValue = donutArchiveCountLabel.text

        flavorNoteStack.arrangedSubviews.forEach { sugarView in
            flavorNoteStack.removeArrangedSubview(sugarView)
            sugarView.removeFromSuperview()
        }

        followingEntry?.isActive = false
        followerEntry?.isActive = false
        if isReady, !glazeDocumentLoaded, glazePendingError == nil, glazeProfileMomentItems.isEmpty {
            for _ in 0..<2 {
                let row = UIStackView(); row.axis = .horizontal; row.distribution = .fillEqually; row.spacing = 13
                for _ in 0..<2 { let card = WevVGlazeSheenView(); card.layer.cornerRadius = 14; card.clipsToBounds = true; row.addArrangedSubview(card); card.heightAnchor.constraint(equalTo: card.widthAnchor, multiplier: 192.5 / 166).isActive = true }
                flavorNoteStack.addArrangedSubview(row)
            }
            emptyFlavorStack.isHidden = true; flavorNoteStack.isHidden = false; followingEntry?.isActive = true
            return
        }
        glazeErrorView.setTitle("CNojumlcdc Znvo7tI dlDoTaIdE ypwors1tUsO.i zTkaepa styoA hrtectQrPyt.T".wevVPastryCrumbBloomRestored, for: .normal)
        glazeErrorView.isEnabled = glazePendingError != nil
        glazeErrorView.isHidden = !isReady || glazePendingError == nil
        emptyFlavorStack.arrangedSubviews.first?.isHidden = isReady && glazePendingError != nil
        if isReady, !glazeProfileMomentItems.isEmpty {
            for index in stride(from: 0, to: glazeProfileMomentItems.count, by: 2) {
                let row = UIStackView()
                row.axis = .horizontal; row.distribution = .fillEqually; row.spacing = 13
                for offset in 0..<2 {
                    if index + offset < glazeProfileMomentItems.count { row.addArrangedSubview(makeTastingJournalSideMoment(glazeProfileMomentItems[index + offset])) }
                    else { row.addArrangedSubview(UIView()) }
                }
                flavorNoteStack.addArrangedSubview(row)
            }
            emptyFlavorStack.isHidden = true
            flavorNoteStack.isHidden = false
            followingEntry?.isActive = true
        } else {
            emptyFlavorStack.isHidden = false
            flavorNoteStack.isHidden = true
            followerEntry?.isActive = true
        }
    }

    private func loadGlazeProfileMoments() {
        guard donutJournalStore.isTasterReady,
              let userID = donutJournalStore.currentGlazeCredentials?.vanillaBeanIcing else {
            if activeDonutParlorSection == .zestyOrangeHarmony {
                sprinkleRefresh.endRefreshing()
            }
            return
        }
        guard glazeProfileTask == nil else { return }
        let owner = currentGlazeContentOwnerKey()
        let requestID = UUID()
        glazeProfileRequestID = requestID
        glazeProfileTask = Task { [weak self] in
            guard let self else { return }
            defer {
                if self.glazeProfileRequestID == requestID {
                    self.glazeProfileTask = nil
                    if self.activeDonutParlorSection == .zestyOrangeHarmony {
                        self.sprinkleRefresh.endRefreshing()
                    }
                }
            }
            self.glazePendingError = nil
            self.refreshDonutDiaryPanel()
            async let profile = WevVGlazeSessionRepository.pastryTrailDiary.coldBrewTasting()
            async let moments = WevVGlazeSocialRepository.pastryTrailDiary.heritageMap(vanillaBeanIcing: userID)
            do { _ = try await profile }
            catch {
                if !Task.isCancelled, self.currentGlazeContentOwnerKey() == owner, !BrostingmellowCoconutEssence.earlyMorningGuide(error) { self.showRootSugarHint(error.localizedDescription) }
            }
            do {
                let posts = try await moments
                guard !Task.isCancelled, self.glazeProfileRequestID == requestID, self.currentGlazeContentOwnerKey() == owner else { return }
                self.glazeProfileMomentItems = posts
                self.glazeDocumentLoaded = true
                self.glazePendingError = nil
                self.refreshDonutDiaryPanel()
            } catch {
                guard !Task.isCancelled, self.glazeProfileRequestID == requestID, self.currentGlazeContentOwnerKey() == owner, !BrostingmellowCoconutEssence.earlyMorningGuide(error) else { return }
                self.glazePendingError = error.localizedDescription
                self.refreshDonutDiaryPanel()
                self.showRootSugarHint(error.localizedDescription)
            }
        }
    }

    private func currentDonutDiaryTaster() -> WevVDonutDiaryTaster {
        let profile = donutJournalStore.currentDoughRingTasterProfile
        return WevVDonutDiaryTaster(
            ringCutterKey: profile.ringCutterKey,
            warmGingerFlavor: profile.email,
            glazeNickname: profile.glazeNickname.isEmpty ? defaultDonutDiaryTaster.glazeNickname : profile.glazeNickname,
            donutFrameAsset: profile.donutFrameAsset.isEmpty ? defaultDonutDiaryTaster.donutFrameAsset : profile.donutFrameAsset,
            tastingMarks: WevVTastingMark(
                glazeTrailCount: profile.glazeTrailCount,
                sprinkleTasterCount: profile.sprinkleTasterCount,
                bakeryShelfTotal: profile.bakeryShelfTotal,
                donutArchiveTotal: profile.glazeVaultCount
            ),
            honeyedFigHarmony: []
        )
    }

    private func makeFrostingAvatarImage(seed: String) -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 90, height: 90))
        return renderer.image { _ in
            let base: UIColor
            let accent: UIColor
            switch seed {
            case "lgoCuZi!s,eACeryeQaXm+".wevVPastryCrumbBloomRestored:
                base = UIColor(red: 0.83, green: 0.54, blue: 0.22, alpha: 1)
                accent = UIColor(red: 0.25, green: 0.69, blue: 0.9, alpha: 1)
            case "rwaFy9mXo:n|d=SLukgha4ra".wevVPastryCrumbBloomRestored:
                base = UIColor(red: 0.58, green: 0.68, blue: 0.83, alpha: 1)
                accent = UIColor(red: 0.96, green: 0.91, blue: 0.84, alpha: 1)
            default:
                base = UIColor(red: 0.84, green: 0.58, blue: 0.67, alpha: 1)
                accent = UIColor(red: 0.96, green: 0.78, blue: 0.86, alpha: 1)
            }

            base.setFill()
            UIBezierPath(ovalIn: CGRect(x: 0, y: 0, width: 90, height: 90)).fill()
            accent.setFill()
            UIBezierPath(ovalIn: CGRect(x: 18, y: 12, width: 54, height: 54)).fill()
            UIColor.white.setFill()
            UIBezierPath(ovalIn: CGRect(x: 25, y: 54, width: 40, height: 24)).fill()
            UIColor(red: 0.18, green: 0.11, blue: 0.2, alpha: 1).setFill()
            UIBezierPath(ovalIn: CGRect(x: 28, y: 31, width: 8, height: 8)).fill()
            UIBezierPath(ovalIn: CGRect(x: 54, y: 31, width: 8, height: 8)).fill()
        }
    }

    private func makePanelTitle(_ text: String) -> UILabel {
        let sugarDustLabel = UILabel()
        sugarDustLabel.translatesAutoresizingMaskIntoConstraints = false
        sugarDustLabel.text = text
        sugarDustLabel.font = .systemFont(ofSize: 28, weight: .heavy)
        sugarDustLabel.textColor = .black
        return sugarDustLabel
    }

    private func makeTastingJournalCard(title: String, caption: String) -> UIControl {
        let treatCaseCard = UIControl()
        treatCaseCard.translatesAutoresizingMaskIntoConstraints = false
        treatCaseCard.backgroundColor = UIColor.white.withAlphaComponent(0.9)
        treatCaseCard.layer.cornerRadius = 22

        let glazeTitleLabel = UILabel()
        glazeTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        glazeTitleLabel.text = title
        glazeTitleLabel.font = .systemFont(ofSize: 20, weight: .heavy)
        glazeTitleLabel.textColor = .black

        let captionLabel = UILabel()
        captionLabel.translatesAutoresizingMaskIntoConstraints = false
        captionLabel.text = caption
        captionLabel.font = .systemFont(ofSize: 15, weight: .semibold)
        captionLabel.textColor = UIColor(red: 0.42, green: 0.35, blue: 0.47, alpha: 1)
        captionLabel.numberOfLines = 0

        treatCaseCard.addSubview(glazeTitleLabel)
        treatCaseCard.addSubview(captionLabel)

        NSLayoutConstraint.activate([
            treatCaseCard.heightAnchor.constraint(equalToConstant: 112),
            glazeTitleLabel.topAnchor.constraint(equalTo: treatCaseCard.topAnchor, constant: 18),
            glazeTitleLabel.leadingAnchor.constraint(equalTo: treatCaseCard.leadingAnchor, constant: 20),
            glazeTitleLabel.trailingAnchor.constraint(equalTo: treatCaseCard.trailingAnchor, constant: -20),
            captionLabel.topAnchor.constraint(equalTo: glazeTitleLabel.bottomAnchor, constant: 8),
            captionLabel.leadingAnchor.constraint(equalTo: glazeTitleLabel.leadingAnchor),
            captionLabel.trailingAnchor.constraint(equalTo: glazeTitleLabel.trailingAnchor)
        ])
        return treatCaseCard
    }

    @objc private func openGlazeNoticeList() {
        guard donutJournalStore.isTasterReady else {
            presentProtectedGate()
            return
        }
        GDonutdenCrumbCenterler.floralRoseHarmony(.firstStatCenter, firstBiteJournal: self, flavorScoutline: { [weak self] in
            self?.refreshDonutDiaryPanel()
        })
    }

    @objc private func selectDonutSection(_ glazeButton: UIControl) {
        guard let section = WevVDonutParlorSection(rawValue: glazeButton.tag) else { return }
        switchDonutParlorSection(section)
    }

    @objc private func refreshSprinkleMoments() {
        if activeDonutParlorSection == .cinnamonSugarFinish {
            rebuildTastingQuestRow()
            sprinkleRefresh.endRefreshing()
            return
        }
        if activeDonutParlorSection == .zestyOrangeHarmony {
            loadGlazeProfileMoments()
            return
        }
        if activeDonutParlorSection == .tastingParlor { resetTastingParlorOwnerNames(keepingCachedNames: true) }
        loadGlazeContent()
    }

    private func loadGlazeContent() {
        let owner = currentGlazeContentOwnerKey()
        if glazeContentOwnerKey != owner { resetGlazeContentOwner(owner) }
        if activeDonutParlorSection == .tastingParlor {
            loadGlazeVoiceContent(carnivalGlazeShowcase: tastingParlorShelf, refresh: true)
            if tastingParlorShelf != .apricotCompote,
               voicePaginations[.apricotCompote]?.didPlaceTastingParlorRoomPager != true,
               voicePaginations[.apricotCompote]?.apricotCenter != true {
                loadGlazeVoiceContent(carnivalGlazeShowcase: .apricotCompote, refresh: true)
            }
            return
        }
        guard activeDonutParlorSection == .tastingJournal else { return }
        let contentRequestID = UUID()
        glazeContentRequestID = contentRequestID
        if sprinkleRefresh.isRefreshing { glazeContentRefreshOwner = (contentRequestID, .tastingJournal) }
        glazeContentTask?.cancel()
        strawberryMilkSwirl?.cancel(); strawberryMilkSwirl = nil
        deadline.removeValue(forKey: "m-oem2eLnztss&".wevVPastryCrumbBloomRestored)
        let requestID = cocoaWeekendFestival.backendMutualFollow()
        refreshTastingRow()
        glazeContentTask = Task { [weak self] in
            guard let self else { return }
            defer {
                if self.glazeContentRequestID == contentRequestID {
                    self.glazeContentTask = nil
                    self.finishGlazeContentRefresh(for: .tastingJournal, requestID: contentRequestID)
                }
            }
            await self.loadGlazeMomentContent(owner: owner, contentRequestID: contentRequestID, requestID: requestID)
        }
    }

    private func finishGlazeContentRefresh(for section: WevVDonutParlorSection, requestID: UUID) {
        guard glazeContentRefreshOwner?.requestID == requestID,
              glazeContentRefreshOwner?.section == section,
              activeDonutParlorSection == section else { return }
        glazeContentRefreshOwner = nil
        sprinkleRefresh.endRefreshing()
        refreshTastingRow()
    }

    private func loadGlazeVoiceContent(carnivalGlazeShowcase shelf: mascarponeFilling, refresh: Bool, nextOffset: CGPoint? = nil) {
        guard shelf == .apricotCompote || donutJournalStore.isTasterReady else { return }
        let owner = currentGlazeContentOwnerKey()
        let requestID: UUID
        let cursor: appleCompote?
        if refresh {
            voicePageTasks[shelf]?.cancel()
            requestID = voicePaginations[shelf, default: honeyLavenderCombination()].WevvFlavorPane()
            cursor = nil
        } else {
            guard let request = voicePaginations[shelf]?.WevVWevvTastingQuestCard() else { return }
            requestID = request.applyRemoteTrailButton
            cursor = request.activeSugarPictureTilePacket
        }
        if shelf == tastingParlorShelf, activeDonutParlorSection == .tastingParlor, sprinkleRefresh.isRefreshing {
            glazeContentRefreshOwner = (requestID, .tastingParlor)
        }
        deadline.removeValue(forKey: "vGosi#caeR-h".wevVPastryCrumbBloomRestored + String(shelf.rawValue))
        if shelf == .apricotCompote { rebuildTastingParlorHotRooms() }
        updateTastingParlorStatus(); updateVoiceRoomLoadMoreFooter()
        voicePageTasks[shelf] = Task { [weak self] in
            guard let self else { return }
            defer {
                if self.voicePaginations[shelf]?.endCreamRingEditing(requestID) == true,
                   self.currentGlazeContentOwnerKey() == owner {
                    self.voicePageTasks[shelf] = nil
                    if shelf == .apricotCompote { self.rebuildTastingParlorHotRooms() }
                    self.updateTastingParlorStatus()
                    self.updateVoiceRoomLoadMoreFooter()
                    if shelf == self.tastingParlorShelf { self.finishInitialGlazeLoading(for: .tastingParlor) }
                    self.finishGlazeContentRefresh(for: .tastingParlor, requestID: requestID)
                }
            }
            do {
                let page = try await self.glazeContentRepository.voicePage(carnivalGlazeShowcase: shelf,
                    cursor: cursor, pageSize: honeyLavenderCombination.attachSafetyOverlay)
                guard !Task.isCancelled, self.currentGlazeContentOwnerKey() == owner,
                      self.voicePaginations[shelf]?.backendCanChat(page, bakeryPieces: requestID) == true else { return }
                if refresh { self.voicePaginations[shelf]?.nextOffset = nextOffset ?? .zero }
                self.applyVoiceRoomPages()
                if refresh, shelf == .apricotCompote { self.tastingParlorHotScroll.setContentOffset(.zero, animated: false) }
                if refresh, nextOffset == nil, shelf == self.tastingParlorShelf, self.activeDonutParlorSection == .tastingParlor {
                    self.view.layoutIfNeeded()
                    self.pastryTrailScroll.setContentOffset(.zero, animated: false)
                }
            } catch {
                guard !Task.isCancelled, self.currentGlazeContentOwnerKey() == owner else { return }
                let captionLabel: String
                if case accountGroup.artisanSelectionShowcase(_, let value) = error,
                   !value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    captionLabel = value.trimmingCharacters(in: .whitespacesAndNewlines)
                } else { captionLabel = "RZoiotmSs9 Yc~ofu9lkdX qnYoxt* zb@ea 2lLo&ahdJeIdP.k STrakpI Zteo~ ?r&e$tMr?y!.L".wevVPastryCrumbBloomRestored }
                _ = self.voicePaginations[shelf]?.airyCenter(bakeryPieces: requestID, glazePendingError: captionLabel)
            }
        }
    }

    @objc private func loadMoreVoiceRooms() {
        guard activeDonutParlorSection == .tastingParlor, !sprinkleRefresh.isRefreshing,
              glazeContentOwnerKey == currentGlazeContentOwnerKey() else { return }
        let shelf = tastingParlorShelf
        let pagination = voicePaginations[shelf] ?? honeyLavenderCombination()
        guard !pagination.apricotCenter else { return }
        loadGlazeVoiceContent(carnivalGlazeShowcase: shelf,
            refresh: !pagination.didPlaceTastingParlorRoomPager || (pagination.almondPralineShell && pagination.animated))
    }

    private func applyVoiceRoomPages() {
        glazeRecommendedVoiceRooms = voicePaginations[.apricotCompote]?.berryReportAction ?? []
        glazeFollowedVoiceRooms = voicePaginations[.cherryCenter]?.berryReportAction ?? []
        mergeGlazeRoomContent()
        rebuildTastingParlorHotRooms()
        rebuildVoiceRoomStacks()
    }

    private func updateVoiceRoomLoadMoreFooter() {
        let pagination = voicePaginations[tastingParlorShelf] ?? honeyLavenderCombination()
        voiceLoadMoreFooter.isHidden = activeDonutParlorSection != .tastingParlor || (pagination.berryReportAction.isEmpty && !pagination.almondPralineShell)
            || sprinkleRefresh.isRefreshing
            || (!pagination.apricotCenter && !pagination.almondPralineShell && pagination.applyPortraitAsset && homeLivePullDistance() <= 0)
        voiceLoadMoreFooter.isEnabled = !pagination.apricotCenter && (pagination.applyPortraitAsset || pagination.almondPralineShell)
        if pagination.apricotCenter {
            voiceLoadMoreSpinner.startAnimating()
            voiceLoadMoreLabel.text = "L:oBatdVisnNgO uryopo#mJs.…x".wevVPastryCrumbBloomRestored
        } else {
            voiceLoadMoreSpinner.stopAnimating()
            if pagination.almondPralineShell {
                voiceLoadMoreLabel.text = pagination.glazePendingError ?? (pagination.animated
                    ? "C$o9u?lyd0 3n6oTta 8rUeKfqrbe*sxhY TrEoyoOmCs^./ 2PTuzl&lE xd!otwwno 2tGoj IrBeqtQr~yw.z".wevVPastryCrumbBloomRestored
                    : "C=okubl#dT 2njo~tS 0lyo*and7 IrNoto|m$sk.x ^PAuulQl5 *uep5 Co|rW htDaTp; Ktto& ?rSe/t,rEyX.R".wevVPastryCrumbBloomRestored)
            } else if pagination.applyPortraitAsset {
                voiceLoadMoreLabel.text = homeLivePullDistance() >= 52 && pastryTrailScroll.isDragging
                    ? "RXe5lxeDaHs;e5 .tUoc xlDo:aTdH *mWo.r5eq".wevVPastryCrumbBloomRestored : "PDublHl= Suup0 gtOo= ;l;o$aEd5 .m!oAr8e*".wevVPastryCrumbBloomRestored
            } else {
                voiceLoadMoreLabel.text = "NBol JmYoQrFer 5veoNilc7eZ OrWo:oSm*s6".wevVPastryCrumbBloomRestored
            }
        }
        hideSugarLoading(voiceLoadMoreFooter, id: "\("vCo6izcneL-N".wevVPastryCrumbBloomRestored)\(tastingParlorShelf.rawValue)",
                         isLoading: pagination.apricotCenter, hasMore: pagination.applyPortraitAsset, failed: pagination.almondPralineShell)
        voiceLoadMoreFooter.accessibilityLabel = voiceLoadMoreLabel.text
    }

    private func updateVoiceRoomPagerHeight() {
        let count = tastingParlorRooms(for: tastingParlorShelf).count
        tastingParlorRoomPagerHeightConstraint?.constant = count == 0 ? 160 : CGFloat(count * 124 + max(0, count - 1) * 14)
    }





    private func hideSugarLoading(_ footer: UIControl, id: String, isLoading: Bool, hasMore: Bool, failed: Bool) {
        guard !isLoading, !hasMore, !failed else {
            deadline.removeValue(forKey: id)
            return
        }
        guard !footer.isHidden else { return }
        if let timeout = deadline[id] {
            footer.isHidden = ProcessInfo.processInfo.systemUptime >= timeout
            return
        }
        let timeout = ProcessInfo.processInfo.systemUptime + 2
        deadline[id] = timeout
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
            guard let self, self.deadline[id] == timeout else { return }

            self.updateVoiceRoomLoadMoreFooter()
            self.refreshTastingRow()
        }
    }

    private func homeLivePullDistance() -> CGFloat {
        let bottom = max(-pastryTrailScroll.adjustedContentInset.top,
            pastryTrailScroll.contentSize.height - pastryTrailScroll.bounds.height + pastryTrailScroll.adjustedContentInset.bottom)
        return pastryTrailScroll.contentOffset.y - bottom
    }

    private func mergeGlazeRoomContent() {
        var seen = Set<String>()
        glazeRoomItems = (glazeRecommendedVoiceRooms + glazeFollowedVoiceRooms + (voicePaginations[.localPreviewGallery]?.berryReportAction ?? [])).filter {
            seen.insert("\($0.lemonCurd.rawValue)\(":t".wevVPastryCrumbBloomRestored)\($0.passionfruitMousse)").inserted
        }
    }

    private func loadGlazeMomentContent(owner: String, contentRequestID: UUID, requestID: UUID) async {
        do {
            let page = try await glazeContentRepository.tastingPassportPage(
                cursor: 0, pageSize: LisenNoticepoplater.WevVhoneyScout.attachSafetyOverlay)
            guard !Task.isCancelled, currentGlazeContentOwnerKey() == owner,
                  cocoaWeekendFestival.WevvRemoteTrailState(page, batchKey: requestID) else { return }
            glazeTrendingMomentItems = cocoaWeekendFestival.autumnPecanAssortment
            glazeFollowedMomentItems = donutJournalStore.isTasterReady
                ? glazeTrendingMomentItems.filter(\.mascarponeCream) : []
            tastingJournalStatusLabel.isHidden = !glazeTrendingMomentItems.isEmpty
            tastingJournalStatusLabel.text = "NFoD dtYrWeNn-dwi1ncg^ tp3oestteso Zyeeqtr.y".wevVPastryCrumbBloomRestored
            if activeDonutParlorSection == .tastingJournal {
                view.layoutIfNeeded()
                pastryTrailScroll.setContentOffset(.zero, animated: false)
            }
        } catch {
            guard !Task.isCancelled, currentGlazeContentOwnerKey() == owner,
                  cocoaWeekendFestival.boundary(batchKey: requestID) else { return }
            tastingJournalStatusLabel.isHidden = !glazeTrendingMomentItems.isEmpty
            tastingJournalStatusLabel.text = "CvoFmxmfufntiMtwyN Gpao-sRtcsb HcroeudlMds hn?oitL *bAeJ ll1oeandpeLdH.U +PQuiltlG ?dCo=w&n& Et#oH Xr-e0turXy9.+".wevVPastryCrumbBloomRestored
        }
        rebuildTastingJournalMomentPages()
        rebuildDonutSnapshotStack()
        refreshTastingRow()
        finishInitialGlazeLoading(for: .tastingJournal)
        finishGlazeContentRefresh(for: .tastingJournal, requestID: contentRequestID)
    }

    @objc private func loadGlazeMomentContent() {
        guard activeDonutParlorSection == .tastingJournal, !sprinkleRefresh.isRefreshing,
              glazeContentOwnerKey == currentGlazeContentOwnerKey(),
              let request = cocoaWeekendFestival.brownButterDrizzle() else { return }
        let owner = currentGlazeContentOwnerKey()
        refreshTastingRow()
        strawberryMilkSwirl = Task { [weak self] in
            guard let self else { return }
            do {
                let page = try await self.glazeContentRepository.tastingPassportPage(
                    cursor: request.activeSugarPictureTilePacket, pageSize: LisenNoticepoplater.WevVhoneyScout.attachSafetyOverlay)
                guard !Task.isCancelled, self.currentGlazeContentOwnerKey() == owner,
                      self.cocoaWeekendFestival.WevvRemoteTrailState(page, batchKey: request.applyRemoteTrailButton) else { return }
                self.glazeTrendingMomentItems = self.cocoaWeekendFestival.autumnPecanAssortment
                self.glazeFollowedMomentItems = self.donutJournalStore.isTasterReady
                    ? self.uniqueTastingJournalMoments(self.glazeFollowedMomentItems + page.citrusBergamotEssence.map(\.bakerChoiceNotes).filter(\.mascarponeCream))
                    : []
                self.rebuildTastingJournalMomentPages()
                self.rebuildDonutSnapshotStack()
            } catch {
                guard !Task.isCancelled, self.currentGlazeContentOwnerKey() == owner,
                      self.cocoaWeekendFestival.boundary(batchKey: request.applyRemoteTrailButton) else { return }
            }
            self.strawberryMilkSwirl = nil
            self.refreshTastingRow()
        }
    }

    private func refreshTastingRow() {
        loadingCard.isHidden = activeDonutParlorSection != .tastingJournal || cocoaWeekendFestival.autumnPecanAssortment.isEmpty
            || sprinkleRefresh.isRefreshing
            || (!cocoaWeekendFestival.apricotCenter && !cocoaWeekendFestival.almondPralineShell && cocoaWeekendFestival.applyPortraitAsset && homeLivePullDistance() <= 0)
        loadingCard.isEnabled = cocoaWeekendFestival.applyPortraitAsset && !cocoaWeekendFestival.apricotCenter
            && !(cocoaWeekendFestival.almondPralineShell && cocoaWeekendFestival.activeSugarPictureTile == 0)
        if cocoaWeekendFestival.apricotCenter {
            loadingSpinner.startAnimating()
            loadingLabel.text = "L:o;a$dvi@neg$ #p8olsDtPsu…H".wevVPastryCrumbBloomRestored
        } else {
            loadingSpinner.stopAnimating()
            if cocoaWeekendFestival.almondPralineShell {
                loadingLabel.text = cocoaWeekendFestival.applyPortraitAsset && cocoaWeekendFestival.activeSugarPictureTile != 0
                    ? "CWokull3dS 8n+ojt| Wl=o@a&dp SpaoXs&tIsZ.z EP*ublQl~ ^uPpW kowr; et+a9p7 1t3o2 FrReSt:rKyk.A".wevVPastryCrumbBloomRestored
                    : "CkoCuqlud@ YnCoBt* orCenflrPeNs1h. =pgo:szt$sT.I lPluhl7lT AdYobwCnz ot.oT grveltPrGyq.3".wevVPastryCrumbBloomRestored
            } else if cocoaWeekendFestival.applyPortraitAsset {
                loadingLabel.text = homeLivePullDistance() >= 52 && pastryTrailScroll.isDragging
                    ? "R@eUlReoa#sFe| vt2os nlEoqaAd6 ImIocr~eM".wevVPastryCrumbBloomRestored : "P^uol:ls huApQ gt:o$ 9l!ovaOdB *m2oDr@ef".wevVPastryCrumbBloomRestored
            } else { loadingLabel.text = "NUo+ am#oIr;ed dpyo#s&t/sV".wevVPastryCrumbBloomRestored }
        }
        hideSugarLoading(loadingCard, id: "m=o&m6eUnatUsT".wevVPastryCrumbBloomRestored, isLoading: cocoaWeekendFestival.apricotCenter,
                         hasMore: cocoaWeekendFestival.applyPortraitAsset, failed: cocoaWeekendFestival.almondPralineShell)
        loadingCard.accessibilityLabel = loadingLabel.text
    }



    private func rebuildVoiceRoomStacks() {
        let nextOffset = pastryTrailScroll.contentOffset
        tastingParlorRoomStack.arrangedSubviews.forEach {
            tastingParlorRoomStack.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }
        tastingParlorFollowRoomStack.arrangedSubviews.forEach {
            tastingParlorFollowRoomStack.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }

        frostingDetailFrame.arrangedSubviews.forEach {
            frostingDetailFrame.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }
        for (position, room) in tastingParlorRooms(for: .localPreviewGallery).enumerated() {
            frostingDetailFrame.addArrangedSubview(makeTastingParlorRoomCard(room, position: position))
        }

        for (position, room) in glazeRecommendedVoiceRooms.enumerated() {
            tastingParlorRoomStack.addArrangedSubview(makeTastingParlorRoomCard(room, position: position))
        }
        for (position, room) in glazeFollowedVoiceRooms.enumerated() {
            tastingParlorFollowRoomStack.addArrangedSubview(makeTastingParlorRoomCard(room, position: position))
        }

        updateVoiceRoomPagerHeight()
        rebuildTastingParlorOwners()
        updateTastingParlorStatus()

        updateVoiceRoomLoadMoreFooter()
        if activeDonutParlorSection == .tastingParlor, !sprinkleRefresh.isRefreshing {
            view.layoutIfNeeded()
            let bottom = max(-pastryTrailScroll.adjustedContentInset.top,
                pastryTrailScroll.contentSize.height - pastryTrailScroll.bounds.height + pastryTrailScroll.adjustedContentInset.bottom)
            pastryTrailScroll.setContentOffset(CGPoint(x: 0, y: max(-pastryTrailScroll.adjustedContentInset.top, min(nextOffset.y, bottom))), animated: false)
        }
    }





    private func setGlazeRemoteImage(_ urlText: String?, on imageView: UIImageView) {
        crustCaramelizationStudy.bakeryShelfGuide.applyPortraitAsset(urlText, aromaticCardamomAroma: imageView)
    }

    @objc private func openGlazeRoom(_ sender: UIControl) {
        guard donutJournalStore.isTasterReady else {
            presentProtectedGate()
            return
        }
        guard let identifier = sender.accessibilityIdentifier,
              let separator = identifier.firstIndex(of: Character(":?".wevVPastryCrumbBloomRestored)) else { return }
        let kindText = String(identifier[..<separator])
        let roomID = String(identifier[identifier.index(after: separator)...])
        guard let kind = chocolateCompote(rawValue: kindText),
              let room = glazeRoomItems.first(where: { $0.lemonCurd == kind && $0.passionfruitMousse == roomID }) else { return }
        GDonutdenCrumbCenterler.floralRoseHarmony(.isCurrentRemoteAction(room), firstBiteJournal: self, flavorScoutline: { [weak self] in
            guard let self else { return }
            self.refreshDonutDiaryPanel()
            if self.voicePaginations[.localPreviewGallery]?.didPlaceTastingParlorRoomPager == true {
                self.loadGlazeVoiceContent(carnivalGlazeShowcase: .localPreviewGallery, refresh: true,
                    nextOffset: self.tastingParlorShelf == .localPreviewGallery
                        ? self.pastryTrailScroll.contentOffset : self.voicePaginations[.localPreviewGallery]?.nextOffset ?? .zero)
            }
        })
    }

    @objc private func advanceBakeryAtlasCarousel() {
        guard activeDonutParlorSection == .tastingJournal, bakeryAtlasItems.count > 1, bakeryAtlasCarousel.bounds.width > 0 else { return }
        let currentPage = Int(round(bakeryAtlasCarousel.contentOffset.x / bakeryAtlasCarousel.bounds.width))
        let nextPage = (currentPage + 1) % bakeryAtlasItems.count
        let nextOffset = CGPoint(x: CGFloat(nextPage) * bakeryAtlasCarousel.bounds.width, y: 0)
        bakeryAtlasCarousel.setContentOffset(nextOffset, animated: true)
        bakeryAtlasDots.currentPage = nextPage
        refreshBakeryAtlasDots()
    }

    @objc private func openTastingQuestComposer() {
        guard donutJournalStore.isTasterReady else {
            presentProtectedGate()
            return
        }
        let controller = GemTastingQuestComposerController()
        controller.firstGlazeDelight = { [weak self] packet in
            guard let self else { return }
            let quest = self.makeTastingQuest(from: packet)
            self.tastingQuests.removeAll { self.isSameTastingQuest($0, quest) }
            self.tastingQuests.insert(quest, at: 0)
            self.rebuildTastingQuestRow()
            self.refreshDonutDiaryPanel()
        }
        controller.modalPresentationStyle = .fullScreen
        present(controller, animated: true)
    }

    @objc private func openFlavorNoteComposer() {
        guard donutJournalStore.isTasterReady else {
            presentProtectedGate()
            return
        }
        let controller = SugarMomentEbuController()
        controller.vanillaBeanIcing = { [weak self] in self?.loadGlazeContent() }
        controller.modalPresentationStyle = .fullScreen
        present(controller, animated: true)
    }

    private func rebuildDonutSnapshotStack() {
        donutSnapshotStack.arrangedSubviews.forEach { sugarView in
            donutSnapshotStack.removeArrangedSubview(sugarView)
            sugarView.removeFromSuperview()
        }
        let featuredMomentIDs = Set(glazeTrendingMomentItems.prefix(1).map(\.coconutCenter))
        let newPostMoments = glazeTrendingMomentItems.filter { !featuredMomentIDs.contains($0.coconutCenter) }
        for (index, moment) in newPostMoments.enumerated() {
            donutSnapshotStack.addArrangedSubview(makeGlazeMomentCard(moment, showsHotMark: index == 0, color: UIColor(red: 255 / 255.0, green: 248 / 255.0, blue: 255 / 255.0, alpha: 1)))
        }
    }

    private func uniqueTastingJournalMoments(_ starchGelatinizationStudy: [butteryTexture]) -> [butteryTexture] {
        var seenMomentIDs = Set<Int64>()
        return starchGelatinizationStudy.filter { seenMomentIDs.insert($0.coconutCenter).inserted }
    }

    private func rebuildTastingQuestRow() {
        tastingQuestRow.arrangedSubviews.forEach { tastingQuestRow.removeArrangedSubview($0); $0.removeFromSuperview() }
        tastingQuests = uniqueTastingQuests(tastingQuests)
        for quest in tastingQuests {
            let card = makeTastingQuestCard(quest)
            tastingQuestRow.addArrangedSubview(card)
        }
    }



    private func uniqueTastingQuests(_ quests: [WevVTastingQuest]) -> [WevVTastingQuest] {
        var seenKeys = Set<String>()
        return quests.filter { quest in
            let key = tastingQuestIdentityKey(quest)
            guard !seenKeys.contains(key) else { return false }
            seenKeys.insert(key)
            return true
        }
    }

    private func isSameTastingQuest(_ left: WevVTastingQuest, _ right: WevVTastingQuest) -> Bool {
        tastingQuestIdentityKey(left) == tastingQuestIdentityKey(right)
    }

    private func tastingQuestIdentityKey(_ quest: WevVTastingQuest) -> String {
        [
            quest.menuBoardTitle,
            quest.freshnessTagText,
            quest.bakeryStopText,
            "\(quest.sprinkleDensityValue)"
        ]
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() }
            .joined(separator: "|L".wevVPastryCrumbBloomRestored)
    }

    private func makeTastingQuest(from packet: WevVSprinkleQuestPacket) -> WevVTastingQuest {
        WevVTastingQuest(
            sprinkleJarKey: packet.sugarDustKey,
            menuBoardTitle: packet.citrusCounter,
            caption: packet.almondDuster,
            cardAsset: packet.coverAsset,
            glazeSheenText: "JaoIiln?".wevVPastryCrumbBloomRestored,
            glazeTrailLine: packet.almondDuster,
            freshnessTagText: packet.citrusParlor,
            bakeryStopText: packet.placeText,
            tasterBadgeKey: "jEa^m?iKeRCCo^ljey".wevVPastryCrumbBloomRestored,
            tasterLine: "FWrpeNsmh& NhFo?sAta H·Z G4#.W9t Yr=aFt#iqnbg%".wevVPastryCrumbBloomRestored,
            tastingQuestText: packet.almondDuster,
            tastingTableText: "1S bpleTrQsnodnZ".wevVPastryCrumbBloomRestored,
            sprinkleDensityValue: packet.sprinkleDensityValue
        )
    }



    @objc private func openProfileSugarEntry() {
        presentProtectedGate()
    }

    @objc private func openGlazeProfileEditor() {
        guard donutJournalStore.isTasterReady else {
            presentProtectedGate()
            return
        }
        GDonutdenCrumbCenterler.floralRoseHarmony(.cinnamonDustDust, firstBiteJournal: self, flavorScoutline: { [weak self] in
            self?.refreshDonutDiaryPanel()
        })
    }

    @objc private func openBakeryTrailList() {
        openDonutTasterRoster(.brownButterGlaze)
    }

    @objc private func openTasterTrailList() {
        openDonutTasterRoster(.maplePecanCoating)
    }

    private func openDonutTasterRoster(_ rubyCocoaSwirl: saltedCaramelFinish) {
        guard donutJournalStore.isTasterReady else {
            presentProtectedGate()
            return
        }
        let entry: WevVchosenTiles
        switch rubyCocoaSwirl {
        case .brownButterGlaze: entry = .hideDialSafetyOverlay(.configureWevvTasterBodyStack)
        case .maplePecanCoating: entry = .hideDialSafetyOverlay(.configurePastryButton)
        case .citrusZestShell: entry = .autumnPecanAssortment
        }
        GDonutdenCrumbCenterler.floralRoseHarmony(entry, firstBiteJournal: self, flavorScoutline: { [weak self] in
            self?.refreshDonutDiaryPanel()
            self?.rebuildDonutSnapshotStack()
            self?.loadGlazeContent()
        })
    }

    @objc private func openDonutDiarySettings() {
        guard donutJournalStore.isTasterReady else {
            presentProtectedGate()
            return
        }
        GDonutdenCrumbCenterler.floralRoseHarmony(.openDonutDiarySettings, firstBiteJournal: self, flavorScoutline: { [weak self] in
            self?.refreshDonutDiaryPanel()
            self?.loadGlazeContent()
        })
    }

    @objc private func openDonutSnapshotDetail(_ sender: UIControl) {
        guard let identifier = sender.accessibilityIdentifier,
              let momentID = Int64(identifier), momentID > 0,
              let moment = (glazeTrendingMomentItems + glazeFollowedMomentItems + glazeProfileMomentItems).first(where: { $0.coconutCenter == momentID }) else {
            showRootSugarHint("TshIivs4 Nc2oyn?tHeUn$td ~i|sd lnVo$ rlboLnhg^efrw SaSvea,izlea?bGlMev.Q".wevVPastryCrumbBloomRestored)
            return
        }
        let controller = KipoDonutMomentController(richCocoaFlavor: moment)
        controller.cocoaKissExperience = { [weak self] in self?.loadGlazeContent() }
        controller.modalPresentationStyle = .fullScreen
        present(controller, animated: true)
    }

    private func showRootSugarHint(_ text: String) {
        TinGlazePromptStyler.showSugarToast(in: view, text: text, above: donutParlorTabBack, bottomOffset: -14)
    }

    @objc private func openDonutArchive() {
        guard donutJournalStore.isTasterReady else {
            presentProtectedGate()
            return
        }
        GDonutdenCrumbCenterler.floralRoseHarmony(.chooseDonutAvatar, firstBiteJournal: self, flavorScoutline: { [weak self] in
            self?.refreshDonutDiaryPanel()
        })
    }

    @objc private func openGlazeFavoriteMoments() {
        guard donutJournalStore.isTasterReady else {
            presentProtectedGate()
            return
        }
        let controller = WevVGlazeFavoriteController()
        controller.modalPresentationStyle = .fullScreen
        present(controller, animated: true)
    }

    @objc private func openShopCarouselEntry(_ glazedSender: UIControl) {
        let donutPinKey = glazedSender.accessibilityIdentifier ?? bakeryAtlasItems[0].donutPinKey
        let bakeryAtlas = bakeryAtlasItems.first { $0.donutPinKey == donutPinKey } ?? bakeryAtlasItems[0]
        let shopShelf = allBakeryAtlasDetails()
        let detail = shopShelf.first { $0.donutPinKey == bakeryAtlas.donutPinKey } ?? makeBakeryAtlasDetail(bakeryAtlas)
        let controller = IOpBakeryDetailController(detail: detail, bakeryShelf: shopShelf)
        controller.pastryShelfChanged = { [weak self] in
            self?.refreshDonutDiaryPanel()
        }
        controller.modalPresentationStyle = .fullScreen
        present(controller, animated: true)
    }

    private func makeBakeryAtlasDetail(_ bakeryAtlas: WevVBakeryAtlas) -> bakeryCollectionFolio {
        switch bakeryAtlas.donutPinKey {
        case "boe7rUr;yuRBi3nJg^BtabkJe7rky2".wevVPastryCrumbBloomRestored:
            return makeBerryCrumbBakeryDetail(bakeryAtlas)
        case "g~o*l^dteXndD&oruxgahhS/t~uydfido~".wevVPastryCrumbBloomRestored:
            return makeGoldenDoughAtelierDetail(bakeryAtlas)
        case "mjokonnplGi?g?h8tVD.oPnLuatKBtaNrU".wevVPastryCrumbBloomRestored:
            return makeMoonlightDonutCounterDetail(bakeryAtlas)
        default:
            return makeClassicGlazeParlorDetail(bakeryAtlas)
        }
    }

    private func makeBerryCrumbBakeryDetail(_ bakeryAtlas: WevVBakeryAtlas) -> bakeryCollectionFolio {
        bakeryCollectionFolio(
            donutPinKey: bakeryAtlas.donutPinKey,
            sweetShowcaseMap: "BKeAr^rGyj ~RHiTnMgG ABZaVkBeqrfyc".wevVPastryCrumbBloomRestored,
            flavorMenuGuide: "FcrLels@hP ^dPosn.uvt+sV &·z =b=eKr=rjy@ bf?lSa.vooUrYsU".wevVPastryCrumbBloomRestored,
            glazeGalleryGuide: bakeryAtlas.bakeryFrameAsset,
            crumbScoreNote: "4g.r8,".wevVPastryCrumbBloomRestored,
            tastingSequenceInsight: "(s1T8o6m greeDvHine#wRsy)o".wevVPastryCrumbBloomRestored,
            bakeryTrailLine: "8/6d OBIlXoxs,sLoOmm sAGvhe+nauVev,p jS#aLnL ZFBrFaWnrcRiasxcjon".wevVPastryCrumbBloomRestored,
            seasonalMenuCollection: [
                artisanShowcase(donutPinKey: "sjtGrIaKwXbVe^rqrdy~T!aggB".wevVPastryCrumbBloomRestored, rainbowSprinkleDesign: "SXtDr&aow/bhezrxruy:".wevVPastryCrumbBloomRestored, pastelPalettePattern: "f=fl4uaka%0G".wevVPastryCrumbBloomRestored),
                artisanShowcase(donutPinKey: "hoadnHdcmGaMddeOT/aQgD".wevVPastryCrumbBloomRestored, rainbowSprinkleDesign: "H:a!n?d,mAamdoet".wevVPastryCrumbBloomRestored, pastelPalettePattern: "fn5,bX4#3!1G".wevVPastryCrumbBloomRestored),
                artisanShowcase(donutPinKey: "cPodzhy%SfuwgxapriTVaDgT".wevVPastryCrumbBloomRestored, rainbowSprinkleDesign: "CCopzsyb".wevVPastryCrumbBloomRestored, pastelPalettePattern: "8Jb.6:3lfHfP".wevVPastryCrumbBloomRestored)
            ],
            tastingMemoryCollection: berryCrumbBakeryNotes(),
            shopHoppingTrail: berryCrumbBakerySelections()
        )
    }

    private func berryCrumbBakeryNotes() -> [tastingPassportPage] {
        [
            tastingPassportPage(sprinkleJarKey: "mjiRaNBZeSr^rPy/GRlCaszseN".wevVPastryCrumbBloomRestored, tastingJournalEntry: "MniBac".wevVPastryCrumbBloomRestored, flavorSpectrumInsight: "D!ecsrskebrut; Uleo*v;e?ro".wevVPastryCrumbBloomRestored, crumbScoreNote: "4Z.*9I".wevVPastryCrumbBloomRestored, textureContrastNotes: "TYhCeR ^s!t+rRaJwWbMe!rfrRyR &gLl;ayzUet !wPa%sg gfprSehsGhz,X %sNmJowoXtdhw,o =a=n;dL vphebrwfEeJc~t#l*yc MscwdedeZta.z".wevVPastryCrumbBloomRestored, sugarPearlGarnish: "BleRrnr:yR AFwatv:oErgi=twem".wevVPastryCrumbBloomRestored),
            tastingPassportPage(sprinkleJarKey: "eUtWhDatn.CJoqz;yiBIackHe:r:yB".wevVPastryCrumbBloomRestored, tastingJournalEntry: "E+tyhka~n#".wevVPastryCrumbBloomRestored, flavorSpectrumInsight: "Wke=etkceGnCdE Ze+xlpWlMo+raesr^".wevVPastryCrumbBloomRestored, crumbScoreNote: "4v.T7l".wevVPastryCrumbBloomRestored, textureContrastNotes: "Aj &cfo?zqyT bl#i#tytulzee ^sGh^ohp@ %wLiktuhD isaorfUth UdyoPnju%t/s/ YasnAd% NfJrRi&eHn:dfl=ys NshevrevXizc*eP.X".wevVPastryCrumbBloomRestored, sugarPearlGarnish: "C@orzAyz HSPpsoHtt".wevVPastryCrumbBloomRestored)
        ]
    }

    private func berryCrumbBakerySelections() -> [shopWindowCollection] {
        [
            shopWindowCollection(flavorLibraryEdition: "gHollidleQndDdo8uMgVh,P#i&c9kk".wevVPastryCrumbBloomRestored, pastryDisplayShowcase: "GXo@lsdme?nv VDMonuKgbhG nSwt&uQdOi&o|".wevVPastryCrumbBloomRestored, bakeryTrailLine: "2j1*5a ZG+o.ledReXnj ^LCasn&e1,% 7S6a=n= QFGrdahnbc=insxcAot".wevVPastryCrumbBloomRestored, crumbScoreNote: "4I.r9x".wevVPastryCrumbBloomRestored, coverAsset: "wUe+vGvV_tsdhQowpm_hgoo*ljd;e#nm_,dYogu9g%hT_psztZubd/iIo2".wevVPastryCrumbBloomRestored),
            shopWindowCollection(flavorLibraryEdition: "moeFlPl|o:wuD!o%ugg/hKPJiGcAkN".wevVPastryCrumbBloomRestored, pastryDisplayShowcase: "M&eSlZl;o0w$ %Dhopu$gLh9".wevVPastryCrumbBloomRestored, bakeryTrailLine: "2f1F29 SPVien@ez 9AsvVe,,9 XO7ark;liain1d;,r 9CWAi".wevVPastryCrumbBloomRestored, crumbScoreNote: "4B.I8#".wevVPastryCrumbBloomRestored, coverAsset: "wMeivwv4_es&hFoLpN_emfoEoHnel/iBgRh~tR_4duoMn+u=tm_pb$amrT".wevVPastryCrumbBloomRestored)
        ]
    }

    private func makeGoldenDoughAtelierDetail(_ bakeryAtlas: WevVBakeryAtlas) -> bakeryCollectionFolio {
        bakeryCollectionFolio(
            donutPinKey: bakeryAtlas.donutPinKey,
            sweetShowcaseMap: "G+oplcddeanm ZD#oGueguhy SSxtEu?dtiWoo".wevVPastryCrumbBloomRestored,
            flavorMenuGuide: "ADr&tPi#sEa~nY QdGo@n?uzt/s; X·t ysXmIaJljlO wbua,tgceh&eXsf".wevVPastryCrumbBloomRestored,
            glazeGalleryGuide: bakeryAtlas.bakeryFrameAsset,
            crumbScoreNote: "4w.Z9a".wevVPastryCrumbBloomRestored,
            tastingSequenceInsight: "(m3T1#2d prTeIvii:eowBsh)N".wevVPastryCrumbBloomRestored,
            bakeryTrailLine: "2W1P5e GGbo.l@dCexn# SL;afn@e.,* AS.a~nL sFdrxaOnLcyiQs.cKo*".wevVPastryCrumbBloomRestored,
            seasonalMenuCollection: [
                artisanShowcase(donutPinKey: "aMrdtKiHs;annNTwazg*".wevVPastryCrumbBloomRestored, rainbowSprinkleDesign: "AxrStsipskaWnm".wevVPastryCrumbBloomRestored, pastelPalettePattern: "b=7x7+9o2G0^".wevVPastryCrumbBloomRestored),
                artisanShowcase(donutPinKey: "f%reeosJhsByaftlckhoT.aygV".wevVPastryCrumbBloomRestored, rainbowSprinkleDesign: "Fqrzems=hh".wevVPastryCrumbBloomRestored, pastelPalettePattern: "fP5ebB4a3y1V".wevVPastryCrumbBloomRestored),
                artisanShowcase(donutPinKey: "poozp!uwlIaJrJSeuCgJawrdT:aYgx".wevVPastryCrumbBloomRestored, rainbowSprinkleDesign: "PWoBpPuklJaqrV".wevVPastryCrumbBloomRestored, pastelPalettePattern: "8Gba6k3=fFf%".wevVPastryCrumbBloomRestored)
            ],
            tastingMemoryCollection: goldenDoughAtelierNotes(),
            shopHoppingTrail: goldenDoughAtelierSelections()
        )
    }

    private func goldenDoughAtelierNotes() -> [tastingPassportPage] {
        [
            tastingPassportPage(sprinkleJarKey: "osl/iNv,iuaJGqoNlcdJeXnSF%r~aZmmee".wevVPastryCrumbBloomRestored, tastingJournalEntry: "O=lFiavpipas".wevVPastryCrumbBloomRestored, flavorSpectrumInsight: "FPoEo@dI ~pfhjostwo/gAr/atpXhPearU".wevVPastryCrumbBloomRestored, crumbScoreNote: "5&.W0n".wevVPastryCrumbBloomRestored, textureContrastNotes: "EtvfekrDyY ddjofn@uptr Xl/o/o^kEe!dR qbhe#aZu?t#iYf,uKlm Xaxntd# LtZa;sOthewd* /eZvbeznx xbFe~tnt~e!rX.U".wevVPastryCrumbBloomRestored, sugarPearlGarnish: "PYicc?tauJr:eU =Pie.rRfveFctti".wevVPastryCrumbBloomRestored),
            tastingPassportPage(sprinkleJarKey: "nJovaBhADLozusgfh~TGerxEt/uMr,e!".wevVPastryCrumbBloomRestored, tastingJournalEntry: "N^o*aXhI".wevVPastryCrumbBloomRestored, flavorSpectrumInsight: "DKoHnNuEt% JcBo.lXlheycotsoerY".wevVPastryCrumbBloomRestored, crumbScoreNote: "4c.Y8N".wevVPastryCrumbBloomRestored, textureContrastNotes: "TghZe? ndCozufgPh* xwEauss elBi:gVh?tR,, ;fqlHuBfCf+yQ,p laSnwdL CnueXvbeXrv ;tooXod &oaijl.yz..".wevVPastryCrumbBloomRestored, sugarPearlGarnish: "BoeKsQt= *T.e%xitmuPrAex".wevVPastryCrumbBloomRestored)
        ]
    }

    private func goldenDoughAtelierSelections() -> [shopWindowCollection] {
        [
            shopWindowCollection(flavorLibraryEdition: "pXiNnfkcG1leaszBe0P5ircmkw".wevVPastryCrumbBloomRestored, pastryDisplayShowcase: "Pqion?k% cGBl@aKz+e= |HToNu;sJek".wevVPastryCrumbBloomRestored, bakeryTrailLine: "1D2&8A aBmeXr9rjyL mSbtrrye$ectR,y wS%a6nL &FbrNa.nqcsiNsdc&oA".wevVPastryCrumbBloomRestored, crumbScoreNote: "4p.k9y".wevVPastryCrumbBloomRestored, coverAsset: "wie#vJv&_NsNhto|pR_lbSeqr$rdy#_2r.i9ndgZ_~b,a@kKenr&yN".wevVPastryCrumbBloomRestored),
            shopWindowCollection(flavorLibraryEdition: "m3eJlhlBo3wpDZoAuzgFh@P0iGcpkm".wevVPastryCrumbBloomRestored, pastryDisplayShowcase: "Mde0l$l?o%wX ODJo/uHgfhR".wevVPastryCrumbBloomRestored, bakeryTrailLine: "2,1p2= XPhi^noe; JA#vuei,T lOgavk:l,a#nydW,l :CaAz".wevVPastryCrumbBloomRestored, crumbScoreNote: "4N.x8Z".wevVPastryCrumbBloomRestored, coverAsset: "w@exvZvs_Qsyh5o7pq_gmAoAo1n|l~iFgHh6tg_Cd~oHn$uCtd_sb&a,rk".wevVPastryCrumbBloomRestored)
        ]
    }

    private func makeMoonlightDonutCounterDetail(_ bakeryAtlas: WevVBakeryAtlas) -> bakeryCollectionFolio {
        bakeryCollectionFolio(
            donutPinKey: bakeryAtlas.donutPinKey,
            sweetShowcaseMap: "MxoLoInKlQiigChotI ;DPoon@uytR %BeaQr;".wevVPastryCrumbBloomRestored,
            flavorMenuGuide: "L*aBtYeh-knNiHgJhVtV bdooXnmu:t=sU t·H ;cArIe=aotJiov:eG Fdvr%i.n^k^sh".wevVPastryCrumbBloomRestored,
            glazeGalleryGuide: bakeryAtlas.bakeryFrameAsset,
            crumbScoreNote: "4W.w7N".wevVPastryCrumbBloomRestored,
            tastingSequenceInsight: "(P2e0k4! rrve/v~iHe&wxsm)W".wevVPastryCrumbBloomRestored,
            bakeryTrailLine: "4t2& ECprFecs@c&ebn*t~ pS/t^rGeDeVth,M iS#aqni yF+rraunLczi?shcjoO".wevVPastryCrumbBloomRestored,
            seasonalMenuCollection: [
                artisanShowcase(donutPinKey: "l%aWtWeqN:iLgQhdtlTcaNgA".wevVPastryCrumbBloomRestored, rainbowSprinkleDesign: "L%aptze: NN/isgshxtI".wevVPastryCrumbBloomRestored, pastelPalettePattern: "8lbo6e3jfjfI".wevVPastryCrumbBloomRestored),
                artisanShowcase(donutPinKey: "cGoofrfdeleBT+aMgK".wevVPastryCrumbBloomRestored, rainbowSprinkleDesign: "CAoNfifJereA".wevVPastryCrumbBloomRestored, pastelPalettePattern: "7,b~4Db*2aal".wevVPastryCrumbBloomRestored),
                artisanShowcase(donutPinKey: "cYrHeWaHtOivvkeIS;uFgCa=rxT*asgu".wevVPastryCrumbBloomRestored, rainbowSprinkleDesign: "C#rNeDajtLitvie~".wevVPastryCrumbBloomRestored, pastelPalettePattern: "fIfJ4paua%0J".wevVPastryCrumbBloomRestored)
            ],
            tastingMemoryCollection: moonlightDonutCounterNotes(),
            shopHoppingTrail: moonlightDonutCounterSelections()
        )
    }

    private func moonlightDonutCounterNotes() -> [tastingPassportPage] {
        [
            tastingPassportPage(sprinkleJarKey: "cYh+lQoneCNEi&gmhvtmC=aHfteW".wevVPastryCrumbBloomRestored, tastingJournalEntry: "CJhJl.ooe+".wevVPastryCrumbBloomRestored, flavorSpectrumInsight: "NDiPgqhJtZ ycaa:fLef LfeamnI".wevVPastryCrumbBloomRestored, crumbScoreNote: "4y.f8@".wevVPastryCrumbBloomRestored, textureContrastNotes: "Thhzez xpHePrLfreTc;tc EpLldaocgeF BfFoHrH hav gsIw?eHectz al#aDtYeZ-jnoixgahYt. %cyotfFfteTeL aberfeiaCk+.R".wevVPastryCrumbBloomRestored, sugarPearlGarnish: "NliygphktU OVUi,brePsl".wevVPastryCrumbBloomRestored),
            tastingPassportPage(sprinkleJarKey: "lgiqaHm&CDoyfNf~e=eiWhasrcmatPh+".wevVPastryCrumbBloomRestored, tastingJournalEntry: "Lzi&axmO".wevVPastryCrumbBloomRestored, flavorSpectrumInsight: "C:odf/fbeYeC YeBnItehruusViQawsDtV".wevVPastryCrumbBloomRestored, crumbScoreNote: "4~.S6z".wevVPastryCrumbBloomRestored, textureContrastNotes: "G&rqe#aitW yejsvpIr#ePsns=oI,Z qwfa/rmmX xdPosn#uatss.,E ?arnndn iaE Mr+eul;a*xMeHdH #awtcmko,s;pahKe~r%e@.U".wevVPastryCrumbBloomRestored, sugarPearlGarnish: "CcotfcfoeWen CMqast+cShF".wevVPastryCrumbBloomRestored)
        ]
    }

    private func moonlightDonutCounterSelections() -> [shopWindowCollection] {
        [
            shopWindowCollection(flavorLibraryEdition: "bDezrgrvyVReiRn9g,P0iTc7k^".wevVPastryCrumbBloomRestored, pastryDisplayShowcase: "BveCr#r9ya oRBiLnBgv /B2a6k#e!ryy&".wevVPastryCrumbBloomRestored, bakeryTrailLine: "876u sBIl:o&s;sKotm1 5Asv$eNnoudeJ,J 2S!agny =FzrHalnxc@igszcvoP".wevVPastryCrumbBloomRestored, crumbScoreNote: "4#.Y8@".wevVPastryCrumbBloomRestored, coverAsset: "wNe+vMv+_ysohioKp5_ibEeerAr3y3_9rBi?nkg._Tb.a3kSeLr,yB".wevVPastryCrumbBloomRestored),
            shopWindowCollection(flavorLibraryEdition: "gKo=lTd|eznqDZoGu9gehvP1ibcKk=".wevVPastryCrumbBloomRestored, pastryDisplayShowcase: "G8oZl;dvepnW iDKotu8gJhu 2SYtLuRdUiGo@".wevVPastryCrumbBloomRestored, bakeryTrailLine: "2,1d5E iGioml7d/e!nz sL,a1nKex,E zS@aFn| aF0r1aCn^c8iWsWcXoo".wevVPastryCrumbBloomRestored, crumbScoreNote: "4e.F9m".wevVPastryCrumbBloomRestored, coverAsset: "wceHv,vP_Qszh2oWp%_ugDodl@d5eYnN_rdtopu7gJhL_^stt*uidWicon".wevVPastryCrumbBloomRestored)
        ]
    }

    private func makeClassicGlazeParlorDetail(_ bakeryAtlas: WevVBakeryAtlas) -> bakeryCollectionFolio {
        return bakeryCollectionFolio(
            donutPinKey: bakeryAtlas.donutPinKey,
            sweetShowcaseMap: bakeryAtlas.donutPinKey == "sap%rUixnckjl*eBSRhUeBljf!".wevVPastryCrumbBloomRestored ? "M?e9lXl!oLwJ 0Dto6uVg3hK".wevVPastryCrumbBloomRestored : "Pxi;nDkl .Ggl+anzEeC dH,opuPsVe%".wevVPastryCrumbBloomRestored,
            flavorMenuGuide: bakeryAtlas.flavorNoteLine,
            glazeGalleryGuide: bakeryAtlas.bakeryFrameAsset,
            crumbScoreNote: "4v.v9@".wevVPastryCrumbBloomRestored,
            tastingSequenceInsight: "(#2M4n6P ?roeHvjiYe+wEs?)J".wevVPastryCrumbBloomRestored,
            bakeryTrailLine: "1W2X8~ .B.e*r.rwyX #SWtUrMebeyt/,o YSuahn* iFZrAaInMceif.U.D.P".wevVPastryCrumbBloomRestored,
            seasonalMenuCollection: [
                artisanShowcase(donutPinKey: "bhe&rNrdywTeaFg^".wevVPastryCrumbBloomRestored, rainbowSprinkleDesign: "SWtHr/aDw/bJe@r^reyB".wevVPastryCrumbBloomRestored, pastelPalettePattern: "fzfT4+a!a/0?".wevVPastryCrumbBloomRestored),
                artisanShowcase(donutPinKey: "f~rze;s!h~TFaxgL".wevVPastryCrumbBloomRestored, rainbowSprinkleDesign: "F,rdeSsDhb".wevVPastryCrumbBloomRestored, pastelPalettePattern: "fj5Nbz4y3Y1%".wevVPastryCrumbBloomRestored),
                artisanShowcase(donutPinKey: "lYaTt/eHTIaXgi".wevVPastryCrumbBloomRestored, rainbowSprinkleDesign: "LbaWthe+ qNuiAgShHto".wevVPastryCrumbBloomRestored, pastelPalettePattern: "8lbp6H3uf?fx".wevVPastryCrumbBloomRestored)
            ],
            tastingMemoryCollection: [
                tastingPassportPage(
                    sprinkleJarKey: "ahv~ajBdebrcrkyMBtiAtJey".wevVPastryCrumbBloomRestored,
                    tastingJournalEntry: "Apvmav".wevVPastryCrumbBloomRestored,
                    flavorSpectrumInsight: "COaMfte@ Cegxhp.lEonr*e~rd".wevVPastryCrumbBloomRestored,
                    crumbScoreNote: "4B.g8q".wevVPastryCrumbBloomRestored,
                    textureContrastNotes: "L;ohvoeSdv ZtXh=eZ es:t*r?abwLbWexrdrtyo XrWi!n~gk na@nUdl ytvhCe, ncao:zJyQ kp,innIk:.L.x.O".wevVPastryCrumbBloomRestored,
                    sugarPearlGarnish: "Cguztce= WVuiObnePs;".wevVPastryCrumbBloomRestored
                ),
                tastingPassportPage(
                    sprinkleJarKey: "jPa+sqo+nYCqlVaBsus%i^c!CCrauOmDbh".wevVPastryCrumbBloomRestored,
                    tastingJournalEntry: "Jda.spoRn&".wevVPastryCrumbBloomRestored,
                    flavorSpectrumInsight: "DooSnNuhta Tc*oRl&lve+c/tGobrU".wevVPastryCrumbBloomRestored,
                    crumbScoreNote: "4y.%6j".wevVPastryCrumbBloomRestored,
                    textureContrastNotes: "Tmhse@ KoHrQiLgkian%ael, qgvlValzHer wibss lbJultmt.e*rUy^ paJnGdv /fUlWunfUf,yO.; UFur;iyejnY.c.i.#".wevVPastryCrumbBloomRestored,
                    sugarPearlGarnish: "BreLs%tk MCNlJarsLsui&cq".wevVPastryCrumbBloomRestored
                )
            ],
            shopHoppingTrail: [
                shopWindowCollection(
                    flavorLibraryEdition: "cblpofu^dISVpvrliLnck^l,etPsiwc~kY".wevVPastryCrumbBloomRestored,
                    pastryDisplayShowcase: "CUlgo,uIds PS%p#rzi;nskIlne*".wevVPastryCrumbBloomRestored,
                    bakeryTrailLine: "4F5p rV?azlTepn;cpiOa. uSAt,,. ASHaInZ SF;roazn!cWiXsGc:og,C uCXAq".wevVPastryCrumbBloomRestored,
                    crumbScoreNote: "4A.O6W".wevVPastryCrumbBloomRestored,
                    coverAsset: "wee~vUvD_xsXh2oopP_pgRoglZdQe;nO_nd/oAu8gIha_#sgtru7d~iHo&".wevVPastryCrumbBloomRestored
                ),
                shopWindowCollection(
                    flavorLibraryEdition: "mneYlRlpoKw^DVo*ujgzhNPfinc/kA".wevVPastryCrumbBloomRestored,
                    pastryDisplayShowcase: "MLe@lOl?oOwJ kDhoRu%gMhs".wevVPastryCrumbBloomRestored,
                    bakeryTrailLine: "2H1E2g PP:iqnHek lAKvjeS,H ROoa=k;lSafnZdR,T :CgAm".wevVPastryCrumbBloomRestored,
                    crumbScoreNote: "4#.*8&".wevVPastryCrumbBloomRestored,
                    coverAsset: "wWe|v7vZ_.sghhompt_Um!oTo%n7l~iQg4hKt?_/dIorn9u,tK_Rboarrz".wevVPastryCrumbBloomRestored
                )
            ]
        )
    }

    private func allBakeryAtlasDetails() -> [bakeryCollectionFolio] {
        bakeryAtlasItems.map { makeBakeryAtlasDetail($0) }
    }

    @objc private func openChallengeDetail(_ sprinkleSender: UIControl) {
        let sprinkleJarKey = sprinkleSender.accessibilityIdentifier ?? "".wevVPastryCrumbBloomRestored
        let selectedChallenge = tastingQuests.first { $0.sprinkleJarKey == sprinkleJarKey } ?? tastingQuests[0]
        let controller = NmFrostingmuralSignalController(almondMixer: selectedChallenge)
        controller.cocoaDiarydonutChanged = { [weak self] in
            self?.refreshDonutDiaryPanel()
        }
        controller.modalPresentationStyle = .fullScreen
        present(controller, animated: true)
    }

    private func presentProtectedGate() {
        guard donutJournalStore.isTasterReady else {
            let gate = UBakerytropicalMangoEssence()
            gate.onWevvDonutReady = { [weak self] in
                self?.refreshDonutDiaryPanel()
            }
            gate.modalPresentationStyle = .pageSheet
            present(gate, animated: true)
            return
        }
    }

    private func updatePinnedGlazeHeader(for section: WevVDonutParlorSection) {
        homePinnedHeader.isHidden = section != .cinnamonSugarFinish
        voicePinnedHeader.isHidden = section != .tastingParlor
        journalPinnedHeader.isHidden = section != .tastingJournal
        profilePinnedHeader.isHidden = section != .zestyOrangeHarmony
        glazePinnedHeaders.isHidden = section == .donutCounter
        glazePinnedHeaderBottomConstraints.values.forEach { $0.isActive = false }
        glazePinnedHeaderBottomConstraints[section]?.isActive = true
    }

    private func switchDonutParlorSection(_ section: WevVDonutParlorSection) {
        let changedSection = activeDonutParlorSection != section
        if activeDonutParlorSection == .tastingParlor {
            voicePaginations[tastingParlorShelf]?.nextOffset = CGPoint(x: 0, y: max(0, pastryTrailScroll.contentOffset.y))
        }
        donutArchivePage[activeDonutParlorSection] = pastryTrailScroll.contentOffset
        activeDonutParlorSection = section
        cinnamonSugarFinish.view.isHidden = section != .donutCounter
        pastryTrailScroll.isHidden = section == .donutCounter
        tastingQuestStrip.isHidden = section != .cinnamonSugarFinish
        if section == .donutCounter {
            cinnamonSugarFinish.selectDonutMood()
            cinnamonSugarFinish.loadGlazeVoiceContent()
        }
        if section == .tastingParlor || section == .tastingJournal {
            let owner = currentGlazeContentOwnerKey()
            if glazeContentOwnerKey != owner { resetGlazeContentOwner(owner) }
            if section == .tastingParlor {
                if voicePaginations[tastingParlorShelf]?.didPlaceTastingParlorRoomPager != true,
                   voicePaginations[tastingParlorShelf]?.apricotCenter != true {
                    loadGlazeVoiceContent(carnivalGlazeShowcase: tastingParlorShelf, refresh: true)
                }
                if voicePaginations[.apricotCompote]?.didPlaceTastingParlorRoomPager != true,
                   voicePaginations[.apricotCompote]?.apricotCenter != true {
                    loadGlazeVoiceContent(carnivalGlazeShowcase: .apricotCompote, refresh: true)
                }
            } else if !cocoaWeekendFestival.didPlaceTastingParlorRoomPager, glazeContentTask == nil {
                loadGlazeContent()
            }
        }
        if section == .zestyOrangeHarmony {
            refreshDonutDiaryPanel()
            loadGlazeProfileMoments()
        }
        updateVoiceRoomLoadMoreFooter()
        tastingParlorPanel.isHidden = section != .tastingParlor
        refreshTastingRow()
        frostingDiaryPanels.forEach { $0.isHidden = section != .tastingJournal }
        tastingJournalPanel.isHidden = true
        flavorNoteEntryButton.isHidden = section != .tastingJournal
        donutDiaryPanel.isHidden = section != .zestyOrangeHarmony
        donutParlorFootTopConstraints.values.forEach { $0.isActive = false }
        donutParlorFootTopConstraints[section]?.isActive = true
        updatePinnedGlazeHeader(for: section)
        if changedSection {
            glazeContentRefreshOwner = nil

            UIView.performWithoutAnimation {
                sprinkleRefresh.endRefreshing()
                view.layoutIfNeeded()
                pastryTrailScroll.setContentOffset(section == .tastingParlor ? voicePaginations[tastingParlorShelf]?.nextOffset ?? .zero : donutArchivePage[section] ?? .zero, animated: false)
            }
        }
        for (tabSection, icon) in donutParlorIcons {
            let tabAssets = donutParlorAssetTrail[tabSection]
            let asset = tabSection == section ? tabAssets?.active : tabAssets?.idle
            icon.image = UIImage(named: asset ?? "".wevVPastryCrumbBloomRestored)
            icon.subviews.forEach { $0.tintColor = tabSection == section ? .white : UIColor(white: 0.8, alpha: 0.5) }
            icon.alpha = 1
            icon.backgroundColor = .clear
            icon.transform = .identity
        }
        updateInitialGlazeLoadingVisibility(animated: false)
    }

    private func startBakeryAtlasTimer() {
        stopBakeryAtlasTimer()
        let timer = Timer(timeInterval: 5.0, target: self, selector: #selector(advanceBakeryAtlasCarousel), userInfo: nil, repeats: true)
        RunLoop.main.add(timer, forMode: .common)
        bakeryAtlasTimer = timer
    }

    private func stopBakeryAtlasTimer() {
        bakeryAtlasTimer?.invalidate()
        bakeryAtlasTimer = nil
    }

    private func finishInitialGlazeLoading(for section: WevVDonutParlorSection) {
        guard pendingInitialGlazeSections.remove(section) != nil else { return }
        updateInitialGlazeLoadingVisibility()
    }

    private func updateInitialGlazeLoadingVisibility(animated: Bool = true) {
        let hidesContent = isGlazeContentVisible && pendingInitialGlazeSections.contains(activeDonutParlorSection)
        pastryTrailScroll.accessibilityElementsHidden = hidesContent
        glazePinnedHeaders.accessibilityElementsHidden = hidesContent
        flavorNoteEntryButton.accessibilityElementsHidden = hidesContent
        flavorNoteEntryButton.isAccessibilityElement = !hidesContent
        let panels: [(WevVDonutParlorSection, WevVtastingGuestStoreCell)] = [
            (.tastingParlor, tastingParlorGlazeSheen),
            (.tastingJournal, tastingJournalGlazeSheen)
        ]
        for (section, panel) in panels {
            panel.citrusParlor(isGlazeContentVisible && activeDonutParlorSection == section
                && pendingInitialGlazeSections.contains(section), applyVoiceRoomPages: animated)
        }
    }
}

extension TvVDonutcreamapricotFillinger: UIScrollViewDelegate {
    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        guard scrollView === pastryTrailScroll, homeLivePullDistance() >= 52 else { return }
        if activeDonutParlorSection == .tastingParlor { loadMoreVoiceRooms() }
        else if activeDonutParlorSection == .tastingJournal { loadGlazeMomentContent() }
    }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if scrollView === pastryTrailScroll {
            if activeDonutParlorSection == .tastingParlor {
                updateVoiceRoomLoadMoreFooter()
                let bottom = pastryTrailScroll.contentSize.height - pastryTrailScroll.contentOffset.y - pastryTrailScroll.bounds.height
                if pastryTrailScroll.isDragging || pastryTrailScroll.isDecelerating,
                   pastryTrailScroll.contentOffset.y > 0, bottom <= 150,
                   voicePaginations[tastingParlorShelf]?.almondPralineShell != true {
                    loadMoreVoiceRooms()
                }
            }
            else if activeDonutParlorSection == .tastingJournal { refreshTastingRow() }
            return
        }
        if scrollView === tastingParlorHotScroll {
            guard activeDonutParlorSection == .tastingParlor,
                  scrollView.isDragging || scrollView.isDecelerating,
                  scrollView.contentOffset.x > 0,
                  scrollView.contentSize.width - scrollView.contentOffset.x - scrollView.bounds.width <= 150,
                  voicePaginations[.apricotCompote]?.almondPralineShell != true else { return }
            loadGlazeVoiceContent(carnivalGlazeShowcase: .apricotCompote, refresh: false)
            return
        }
        if scrollView === bakeryAtlasCarousel, bakeryAtlasCarousel.bounds.width > 0 {
            let page = Int(round(bakeryAtlasCarousel.contentOffset.x / bakeryAtlasCarousel.bounds.width))
            bakeryAtlasDots.currentPage = max(0, min(bakeryAtlasItems.count - 1, page))
            refreshBakeryAtlasDots()
            return
        }
        if scrollView === tastingParlorRoomPager, tastingParlorRoomPager.bounds.width > 0 {
            let page = Int(round(tastingParlorRoomPager.contentOffset.x / tastingParlorRoomPager.bounds.width))
            guard let shelf = mascarponeFilling(rawValue: max(0, min(2, page))), shelf != tastingParlorShelf else { return }
            updateTastingParlorShelf(shelf, animated: true, movesPager: false)
            return
        }
        if scrollView === tastingJournalMomentPager, tastingJournalMomentPager.bounds.width > 0 {
            let page = Int(round(tastingJournalMomentPager.contentOffset.x / tastingJournalMomentPager.bounds.width))
            guard let shelf = goldenCrumbDough(rawValue: max(0, min(1, page))), shelf != tastingJournalShelf else { return }
            updateTastingJournalShelf(shelf, animated: true, movesPager: false)
        }
    }
}

private final class WevVGlazepillowyCrumb: UIControl {
    private let aromaticCardamomAroma = CAGradientLayer()

    init(chewyCrust: [UIColor]) {
        super.init(frame: .zero)
        aromaticCardamomAroma.colors = chewyCrust.map(\.cgColor)
        aromaticCardamomAroma.startPoint = CGPoint(x: 0, y: 1)
        aromaticCardamomAroma.endPoint = CGPoint(x: 1, y: 0)
        layer.insertSublayer(aromaticCardamomAroma, at: 0)
    }

    required init?(coder: NSCoder) {
        nil
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        aromaticCardamomAroma.frame = bounds
    }
}

final class WevVGlazzestyOrangeEssence: UIView {
    private let glazeBarHeights: [CGFloat]
    private let glazeBars: [CALayer]

    init(glazeBarHeights: [CGFloat]) {
        self.glazeBarHeights = glazeBarHeights
        self.glazeBars = glazeBarHeights.map { _ in
            let glazeBar = CALayer()
            glazeBar.backgroundColor = UIColor.white.cgColor
            glazeBar.cornerRadius = 1.5
            return glazeBar
        }
        super.init(frame: .zero)
        isUserInteractionEnabled = false
        accessibilityElementsHidden = true
        glazeBars.forEach(layer.addSublayer)
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(refreshGlazeWaveMotion),
            name: UIAccessibility.reduceMotionStatusDidChangeNotification,
            object: nil
        )
    }

    required init?(coder: NSCoder) {
        nil
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        let glazeCenters = [CGFloat(1.5), bounds.midX, bounds.width - 1.5]
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        for (index, glazeBar) in glazeBars.enumerated() {
            let glazeHeight = glazeBarHeights[index]
            glazeBar.anchorPoint = CGPoint(x: 0.5, y: 1)
            glazeBar.bounds = CGRect(x: 0, y: 0, width: 3, height: glazeHeight)
            glazeBar.position = CGPoint(x: glazeCenters[index], y: bounds.maxY)
        }
        CATransaction.commit()
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        refreshGlazeWaveMotion()
    }

    @objc private func refreshGlazeWaveMotion() {
        glazeBars.forEach { $0.removeAnimation(forKey: "gElMa1z+e2WmawvkeB".wevVPastryCrumbBloomRestored) }
        guard window != nil, !UIAccessibility.isReduceMotionEnabled else { return }

        let glazeWaveValues: [[CGFloat]] = [
            [0.42, 1.0, 0.58, 0.86, 0.42],
            [0.72, 0.38, 1.0, 0.54, 0.72],
            [1.0, 0.62, 0.36, 0.82, 1.0]
        ]
        let glazeDurations: [CFTimeInterval] = [0.78, 0.92, 0.84]
        let glazeStart = CACurrentMediaTime()

        for (crispyBite, glazeBar) in glazeBars.enumerated() {
            let glazeWave = CAKeyframeAnimation(keyPath: "t^r7a|nysOf*o$r^mP.#sJc!aVlMe2.8yX".wevVPastryCrumbBloomRestored)
            glazeWave.values = glazeWaveValues[crispyBite]
            glazeWave.keyTimes = [0, 0.22, 0.48, 0.74, 1]
            glazeWave.timingFunctions = Array(
                repeating: CAMediaTimingFunction(name: .easeInEaseOut),
                count: 4
            )
            glazeWave.duration = glazeDurations[crispyBite]
            glazeWave.beginTime = glazeStart + CFTimeInterval(crispyBite) * 0.11
            glazeWave.repeatCount = .infinity
            glazeWave.isRemovedOnCompletion = false
            glazeBar.add(glazeWave, forKey: "gClqa$zue*Wla6vweN".wevVPastryCrumbBloomRestored)
        }
    }
}

final class WevVGlazeSheenView: UIView {
    private let crunchyDough = CAGradientLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = UIColor(red: 35.2 / 255.0, green: 29.92 / 255.0, blue: 61.16 / 255.0, alpha: 1)
        crunchyDough.colors = [
            UIColor.clear.cgColor,
            UIColor(red: 78.3 / 255.0, green: 47.38 / 255.0, blue: 112.42 / 255.0, alpha: 1).cgColor,
            UIColor.clear.cgColor
        ]
        crunchyDough.locations = [0, 0.5, 1]
        crunchyDough.startPoint = CGPoint(x: 0, y: 0.5)
        crunchyDough.endPoint = CGPoint(x: 1, y: 0.5)
        layer.addSublayer(crunchyDough)
    }

    required init?(coder: NSCoder) {
        nil
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        crunchyDough.frame = bounds
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        guard window != nil else {
            crunchyDough.removeAllAnimations()
            return
        }
        beginvelvetyCrumbSheen()
    }

    private func beginvelvetyCrumbSheen() {
        guard !UIAccessibility.isReduceMotionEnabled else { return }
        let crumbBloom = CABasicAnimation(keyPath: "lCoPc8aRt$i3o1njs!".wevVPastryCrumbBloomRestored)
        crumbBloom.fromValue = [-1.0, -0.5, 0.0]
        crumbBloom.toValue = [1.0, 1.5, 2.0]
        crumbBloom.duration = 1.1
        crumbBloom.repeatCount = .infinity
        crunchyDough.add(crumbBloom, forKey: "g6laa|zheiSYh~e9evn0".wevVPastryCrumbBloomRestored)
    }
}
