import UIKit

final class PaywallAllViewController: UIViewController {
	// - UI
	private lazy var backgroundView = {
		let view = UIImageView(image: .init(named: "all"))
		view.contentMode = .scaleAspectFill
		return view
	}()
	private lazy var closeButton = {
		let view = UIButton()
		let img = UIImage(named: "close")
		view.setBackgroundImage(img, for: .normal)
		view.setBackgroundImage(img, for: .highlighted)
		view.addTarget(self, action: #selector(closeAction), for: .touchUpInside)
		return view
	}()
	private lazy var iconImageView = {
		let view = UIImageView(image: .init(named: "features"))
		view.contentMode = .scaleAspectFill
		return view
	}()
	private lazy var trialLabel = {
		let view = UILabel()
		view.textColor = .white
		view.font = .bold(size: 14)
		view.text = "trial".localized
		return view
	}()
	private lazy var switcher = {
		let view = UISwitch()
		view.onTintColor = .mainLight
		view.isOn = true
		view.addTarget(self, action: #selector(switcherAction), for: .valueChanged)
		return view
	}()
	private lazy var loader = {
		let view = UIActivityIndicatorView(style: .large)
		view.color = .white
		view.hidesWhenStopped = true
		return view
	}()
	private lazy var continueButton = {
		let view = UIButton()
		view.titleLabel?.font = .bold(size: 20)
		let title = "continue".localized
		view.setTitle(title, for: .normal)
		view.setTitle(title, for: .highlighted)
		view.setTitleColor(.white, for: .normal)
		view.setTitleColor(.white, for: .highlighted)
		let image = UIImage(named: "button")
		view.setBackgroundImage(image, for: .normal)
		view.setBackgroundImage(image, for: .highlighted)
		view.layer.cornerRadius = 27
		view.clipsToBounds = true
		view.layer.masksToBounds = true
		view.addTarget(self, action: #selector(continueAction), for: .touchUpInside)
		return view
	}()
	private lazy var actionsView = {
		let view = ShortActionsView()
		view.terms = { [weak self] in
			self?.terms()
		}
		view.restore = { [weak self] in
			self?.restore()
		}
		view.privacy = { [weak self] in
			self?.privacy()
		}
		return view
	}()
	private lazy var productsStackView = {
		let view = UIStackView()
		view.axis = .vertical
		view.alignment = .center
		view.spacing = 8
		view.distribution = .fillEqually
		return view
	}()
	private lazy var weekLabel = {
		let view = UILabel()
		view.textColor = .white
		view.font = .bold(size: 16)
		view.text = "weekly".localized
		return view
	}()
	private lazy var weekPriceLabel = {
		let view = UILabel()
		view.textColor = .white
		view.font = .regular(size: 14)
		return view
	}()
	private lazy var weekView = {
		let view = UIView()
		view.backgroundColor = .mainBG
		view.layer.cornerRadius = 14
		view.layer.borderWidth = 2
		view.layer.borderColor = UIColor.mainLight.cgColor
		return view
	}()
	private lazy var monthView = {
		let view = UIView()
		view.backgroundColor = .mainBG
		view.layer.cornerRadius = 14
		view.layer.borderWidth = 2
		view.layer.borderColor = UIColor.mainLight.cgColor
		return view
	}()
	private lazy var yearView = {
		let view = UIView()
		view.backgroundColor = .mainBG
		view.layer.cornerRadius = 14
		view.layer.borderWidth = 2
		view.layer.borderColor = UIColor.mainLight.cgColor
		return view
	}()
	private lazy var weekButton = {
		let view = UIButton()
		view.addTarget(self, action: #selector(weekAction), for: .touchUpInside)
		return view
	}()
	private lazy var monthLabel = {
		let view = UILabel()
		view.textColor = .white
		view.font = .bold(size: 16)
		view.text = "monthly".localized
		return view
	}()
	private lazy var monthPriceLabel = {
		let view = UILabel()
		view.textColor = .white
		view.font = .regular(size: 14)
		return view
	}()
	private lazy var monthButton = {
		let view = UIButton()
		view.addTarget(self, action: #selector(monthAction), for: .touchUpInside)
		return view
	}()
	private lazy var yearLabel = {
		let view = UILabel()
		view.textColor = .white
		view.font = .bold(size: 16)
		view.text = "yearly".localized
		return view
	}()
	private lazy var yearPriceLabel = {
		let view = UILabel()
		view.textColor = .white
		view.font = .regular(size: 14)
		return view
	}()
	private lazy var yearButton = {
		let view = UIButton()
		view.addTarget(self, action: #selector(yearAction), for: .touchUpInside)
		return view
	}()
	private lazy var weekTrialView = {
		let view = UIImageView(image: .init(named: "trial"))
		view.contentMode = .scaleAspectFill
		return view
	}()
	private lazy var monthTrialView = {
		let view = UIImageView(image: .init(named: "trial"))
		view.contentMode = .scaleAspectFill
		return view
	}()
	private lazy var yearTrialView = {
		let view = UIImageView(image: .init(named: "trial"))
		view.contentMode = .scaleAspectFill
		return view
	}()
	
	// - Data
	private var isTrial = true
	private var period = "year"
	private var model: RevenueCatModel?
	private var models = [RevenueCatModel]()
	
	// - Manager
	private var manager = RevenueCatManager.shared
	
	// - Actions
	var completion: (() -> Void)?

	// - Lifecycle
	override func viewDidLoad() {
		super.viewDidLoad()
		configure()
	}
}

// MARK: - Load
extension PaywallAllViewController {
	func load() {
		start()
		RevenueCatManager.shared.getOfferings { [weak self] products in
			guard let self else { return }
			self.models = products
			DispatchQueue.main.async {
				self.update()
			}
		}
	}
}

// MARK: - Update
private extension PaywallAllViewController {
	func update() {
		stop()
		model = models.first(where: { (isTrial ? $0.trial > 0 : $0.trial == 0) && $0.period == period })
		
		weekTrialView.isHidden = !isTrial
		monthTrialView.isHidden = !isTrial
		yearTrialView.isHidden = !isTrial
		
		weekView.layer.borderColor = model?.period != "week" ? UIColor.mainBG.cgColor : UIColor.mainLight.cgColor
		monthView.layer.borderColor = model?.period != "month" ? UIColor.mainBG.cgColor : UIColor.mainLight.cgColor
		yearView.layer.borderColor = model?.period != "year" ? UIColor.mainBG.cgColor : UIColor.mainLight.cgColor
		
		weekPriceLabel.text = models.first(where: { (isTrial ? $0.trial > 0 : $0.trial == 0) && $0.period == "week" })?.price
		monthPriceLabel.text = models.first(where: { (isTrial ? $0.trial > 0 : $0.trial == 0) && $0.period == "month" })?.price
		yearPriceLabel.text = models.first(where: { (isTrial ? $0.trial > 0 : $0.trial == 0) && $0.period == "year" })?.price

	}
}
	
// MARK: - Loading
private extension PaywallAllViewController {
	func start() {
		view.isUserInteractionEnabled = false
		loader.startAnimating()
		continueButton.isHidden = true
	}
	
	func stop() {
		view.isUserInteractionEnabled = true
		loader.stopAnimating()
		continueButton.isHidden = false
	}
}

// MARK: - Actions
private extension PaywallAllViewController {
	@objc func weekAction() {
		UIImpactFeedbackGenerator(style: .light).impactOccurred()
		period = "week"
		update()
	}
	
	@objc func monthAction() {
		UIImpactFeedbackGenerator(style: .light).impactOccurred()
		period = "month"
		update()
	}
	
	@objc func yearAction() {
		UIImpactFeedbackGenerator(style: .light).impactOccurred()
		period = "year"
		update()
	}
	
	@objc func switcherAction() {
		isTrial = switcher.isOn
		update()
	}
	
	@objc func closeAction() {
		skip()
	}
	
	@objc func continueAction() {
		UIImpactFeedbackGenerator(style: .soft).impactOccurred()
		start()
		guard let model else {
			DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { [weak self] in
				self?.stop()
			}
			return
		}
		
		manager.purchase(model: model) { [weak self] result in
			guard let self else { return }
			self.stop()
			if result { self.skip() }
		}
	}
	
	func restore() {
		UIImpactFeedbackGenerator(style: .soft).impactOccurred()
		start()
		manager.restore { [weak self] result in
			guard let self else { return }
			DispatchQueue.main.async {
				if result { self.skip() }
				self.stop()
		   }
	   }
	}
}

// MARK: - Configure
private extension PaywallAllViewController {
	func configure() {
		addSubviews()
		makeConstraints()
		update()
		load()
	}
		
	func addSubviews() {
		view.addSubview(backgroundView)
		view.addSubview(iconImageView)
		view.addSubview(productsStackView)
		view.addSubview(trialLabel)
		view.addSubview(switcher)
		view.addSubview(loader)
		view.addSubview(continueButton)
		productsStackView.addArrangedSubview(weekView)
		productsStackView.addArrangedSubview(monthView)
		productsStackView.addArrangedSubview(yearView)
		view.addSubview(productsStackView)
		view.addSubview(actionsView)
		weekView.addSubview(weekLabel)
		monthView.addSubview(monthLabel)
		yearView.addSubview(yearLabel)
		weekView.addSubview(weekPriceLabel)
		monthView.addSubview(monthPriceLabel)
		yearView.addSubview(yearPriceLabel)
		weekView.addSubview(weekTrialView)
		monthView.addSubview(monthTrialView)
		yearView.addSubview(yearTrialView)
		weekView.addSubview(weekButton)
		monthView.addSubview(monthButton)
		yearView.addSubview(yearButton)
		view.addSubview(closeButton)
		weekLabel.sizeToFit()
		monthLabel.sizeToFit()
		yearLabel.sizeToFit()
	}
	
	func makeConstraints() {
		backgroundView.snp.makeConstraints {
			$0.top.bottom.leading.trailing.equalToSuperview()
		}
		
		weekButton.snp.makeConstraints {
			$0.top.bottom.leading.trailing.equalToSuperview()
		}
		
		monthButton.snp.makeConstraints {
			$0.top.bottom.leading.trailing.equalToSuperview()
		}
		
		yearButton.snp.makeConstraints {
			$0.top.bottom.leading.trailing.equalToSuperview()
		}
		
		closeButton.snp.makeConstraints {
			$0.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(8)
			$0.height.width.equalTo(28)
			$0.trailing.equalTo(-16)
		}
		
		weekTrialView.snp.makeConstraints {
			$0.centerY.equalTo(weekLabel.snp.centerY)
			$0.leading.equalTo(weekLabel.snp.trailing).offset(6)
			$0.height.equalTo(19)
			$0.width.equalTo(128)
		}
		
		monthTrialView.snp.makeConstraints {
			$0.centerY.equalTo(monthLabel.snp.centerY)
			$0.leading.equalTo(monthLabel.snp.trailing).offset(6)
			$0.height.equalTo(19)
			$0.width.equalTo(128)
		}
		
		yearTrialView.snp.makeConstraints {
			$0.centerY.equalTo(yearLabel.snp.centerY)
			$0.leading.equalTo(yearLabel.snp.trailing).offset(6)
			$0.height.equalTo(19)
			$0.width.equalTo(128)
		}
		
		weekLabel.snp.makeConstraints {
			$0.top.equalTo(16)
			$0.leading.equalTo(20)
		}
		
		monthLabel.snp.makeConstraints {
			$0.top.equalTo(16)
			$0.leading.equalTo(20)
		}
		
		yearLabel.snp.makeConstraints {
			$0.top.equalTo(16)
			$0.leading.equalTo(20)
		}
		
		weekPriceLabel.snp.makeConstraints {
			$0.bottom.equalTo(-16)
			$0.leading.equalTo(20)
		}
		
		monthPriceLabel.snp.makeConstraints {
			$0.bottom.equalTo(-16)
			$0.leading.equalTo(20)
		}
		
		yearPriceLabel.snp.makeConstraints {
			$0.bottom.equalTo(-16)
			$0.leading.equalTo(20)
		}
		
		let width = UIScreen.main.bounds.width - (Size.isSmall ? 140 : 40)
		let height = width / 353 * 324
		iconImageView.snp.makeConstraints {
			$0.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(16)
			$0.width.equalTo(width)
			$0.height.equalTo(height)
			$0.centerX.equalToSuperview()
		}
		
		weekView.snp.makeConstraints {
			$0.height.equalTo(68)
			$0.width.equalTo(UIScreen.main.bounds.width - 40)
		}
		
		monthView.snp.makeConstraints {
			$0.height.equalTo(68)
			$0.width.equalTo(UIScreen.main.bounds.width - 40)
		}
		
		yearView.snp.makeConstraints {
			$0.height.equalTo(68)
			$0.width.equalTo(UIScreen.main.bounds.width - 40)
		}
		
		productsStackView.snp.makeConstraints {
			$0.top.greaterThanOrEqualTo(iconImageView.snp.bottom).offset(36).priority(999)
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
			$0.height.equalTo(220)
			$0.bottom.equalTo(switcher.snp.top).offset(-20)
		}
		
		trialLabel.snp.makeConstraints {
			$0.leading.equalTo(20)
			$0.centerY.equalTo(switcher.snp.centerY)
		}
		
		switcher.snp.makeConstraints {
			$0.height.equalTo(28)
			$0.width.equalTo(48)
			$0.trailing.equalTo(-20)
			$0.bottom.equalTo(continueButton.snp.top).offset(-28)
		}
		
		loader.snp.makeConstraints {
			$0.center.equalTo(continueButton.snp.center)
		}
		
		continueButton.snp.makeConstraints {
			$0.height.equalTo(54)
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
			$0.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).offset(-45)
		}
		
		actionsView.snp.makeConstraints {
			$0.top.equalTo(continueButton.snp.bottom).offset(Size.isSmall ? 10 : 20)
			$0.leading.greaterThanOrEqualTo(20).priority(999)
			$0.trailing.lessThanOrEqualTo(-20).priority(999)
			$0.centerX.equalToSuperview()
		}
	}
}

