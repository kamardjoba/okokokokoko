import UIKit

final class BrightPaywallViewController: UIViewController {
	private lazy var imageIconView = {
		let view = UIImageView(image: .init(named: "paywall"))
		view.contentMode = .scaleAspectFill
		return view
	}()
	private lazy var titleLabel = {
		let view = UILabel()
		view.numberOfLines = 0
		view.textAlignment = .center
		view.textColor = .white
		view.font = .bold(size: 26)
		view.text = "paywall_title".localized
		return view
	}()
	private lazy var subtitleLabel = {
		let view = UILabel()
		view.numberOfLines = 0
		view.textAlignment = .center
		view.textColor = .mainSub
		view.font = .medium(size: 16)
		view.text = "paywall_subtitle".localized
		return view
	}()
	private lazy var bottomView = {
		let view = UIImageView(image: .init(named: "onb_bottom"))
		view.contentMode = .scaleAspectFill
		return view
	}()
	private lazy var loader = {
		let view = UIActivityIndicatorView(style: .medium)
		view.hidesWhenStopped = true
		view.color = .white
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
		let view = ActionsView()
		view.terms = { [weak self] in
			self?.terms()
		}
		view.restore = { [weak self] in
			self?.restore()
		}
		view.skip = { [weak self] in
			self?.skip()
		}
		view.privacy = { [weak self] in
			self?.privacy()
		}
		return view
	}()

	private var model: RevenueCatModel?
	
	override func viewDidLoad() {
		super.viewDidLoad()
		configure()
	}
}

// MARK: - Actions
private extension BrightPaywallViewController {
	@objc func continueAction() {
		start()
		guard let model else {
			DispatchQueue.main.asyncAfter(deadline: .now() + 0.38) { [weak self] in
				self?.stop()
			}
			return
		}
		
		RevenueCatManager.shared.purchase(model: model) { [weak self] result in
			guard let self else { return }
			
			self.stop()
			if result { self.skip() }
		}
	}
}
// MARK: - Update
private extension BrightPaywallViewController {
	func update() {
		if let model {
			if model.trial == 0 {
				subtitleLabel.text = String(format: "paywall_subtitle".localized, model.price, "\(model.period)")
			} else {
				subtitleLabel.text = String(format: "paywall_subtitle_trial".localized, "\(model.trial)" , model.trialPeriod, model.price, "\(model.period)")

			}
		}
	}
}

// MARK: - Load
private extension BrightPaywallViewController {
	func start() {
		continueButton.isHidden = true
		loader.startAnimating()
		view.isUserInteractionEnabled = false
	}
	
	func stop() {
		continueButton.isHidden = false
		loader.stopAnimating()
		view.isUserInteractionEnabled = true
	}
}

// MARK: - ActionsStack
private extension BrightPaywallViewController {
	func getOfferings() {
		RevenueCatManager.shared.getOfferings { [weak self] products in
			guard let self else { return }
			
			self.model = products.first(where: { $0.id.contains(FirebaseManager.shared.id) })
			DispatchQueue.main.async {
				self.update()
			}
		}
	}
	
	func restore() {
		start()
		RevenueCatManager.shared.restore { [weak self] result in
			DispatchQueue.main.async {
				guard let self else { return }
				
				self.stop()
				if result {
					self.skip()
				}
			}
		}
	}
}
	

// MARK: - Configure
private extension BrightPaywallViewController {
	func configure() {
		configureUI()
		addSubviews()
		makeConstraints()
		getOfferings()
	}
	
	func configureUI() {
		view.backgroundColor = .mainBG
	}
	
	func addSubviews() {
		view.addSubview(imageIconView)
		view.addSubview(bottomView)
		view.addSubview(titleLabel)
		view.addSubview(subtitleLabel)
		view.addSubview(loader)
		view.addSubview(continueButton)
		view.addSubview(actionsView)
	}
	
	func makeConstraints() {
		let width = UIScreen.main.bounds.width - (Size.isSmall ? 100 : 0)
		imageIconView.snp.makeConstraints {
			$0.centerX.equalToSuperview()
			$0.height.width.equalTo(width)
			$0.bottom.equalTo(bottomView.snp.top).offset(-54)
		}
		
		titleLabel.snp.makeConstraints {
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
			$0.height.equalTo(62)
		}
		
		subtitleLabel.snp.makeConstraints {
			$0.top.equalTo(titleLabel.snp.bottom).offset(8)
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
			$0.height.equalTo(38)
			$0.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).offset(-135)
		}
		
		bottomView.snp.makeConstraints {
			$0.top.equalTo(titleLabel.snp.top).offset(-32)
			$0.leading.trailing.bottom.equalToSuperview()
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
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
		}
	}
}


