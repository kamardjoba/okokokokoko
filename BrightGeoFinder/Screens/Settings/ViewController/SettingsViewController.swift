import UIKit
import IQKeyboardManagerSwift

final class SettingsViewController: UIViewController {
	// - UI
	private lazy var titleLabel = {
		let view = UILabel()
		view.font = .bold(size: 20)
		view.textColor = .white
		view.text = "settings".localized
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
	private lazy var premiumButton = {
		let view = UIButton()
		view.isHidden = UserDefaultsManager.shared.isPremium
		view.addTarget(self, action: #selector(premiumAction), for: .touchUpInside)
		return view
	}()
	private lazy var premiumView: UIImageView = {
		let view = UIImageView(image: .init(named: "premium"))
		view.isHidden = UserDefaultsManager.shared.isPremium
		view.contentMode = .scaleAspectFit
		return view
	}()
	private lazy var premiumPinView: UIImageView = {
		let view = UIImageView(image: .init(named: "premium_pin"))
		view.isHidden = UserDefaultsManager.shared.isPremium
		view.contentMode = .scaleAspectFit
		return view
	}()
	private lazy var nameBgView = {
		let view = UIView()
		view.layer.cornerRadius = 14
		view.backgroundColor = .mainBG
		view.layer.borderColor = UIColor.mainSub.withAlphaComponent(0.25).cgColor
		view.layer.borderWidth = 1
		return view
	}()
	private lazy var nameTitleLabel = {
		let view = UILabel()
		view.font = .bold(size: 8)
		view.textColor = .white
		view.text = "name".localized
		return view
	}()
	private lazy var nameTextField = {
		let view = UITextField()
		view.textColor = .white
		view.font = .medium(size: 18)
		let attributes: [NSAttributedString.Key: Any] = [.foregroundColor: UIColor.mainSub.withAlphaComponent(0.4)]
		view.attributedPlaceholder = NSAttributedString(string: "settings_name_ph".localized, attributes: attributes)
		view.delegate = self
		view.text = UserDefaultsManager.shared.name
		return view
	}()
	private lazy var numberBgView = {
		let view = UIView()
		view.layer.cornerRadius = 14
		view.backgroundColor = .mainBG
		view.layer.borderColor = UIColor.mainSub.withAlphaComponent(0.25).cgColor
		view.layer.borderWidth = 1
		return view
	}()
	private lazy var numberTitleLabel = {
		let view = UILabel()
		view.font = .bold(size: 8)
		view.textColor = .white
		view.text = "number".localized
		return view
	}()
	private lazy var numberSeparator = {
		let view = UIView()
		view.backgroundColor = .mainSub.withAlphaComponent(0.25)
		return view
	}()
	private lazy var numberTextField = {
		let view = UITextField()
		view.keyboardType = .phonePad
		view.textColor = .white
		view.font = .medium(size: 18)
		let attributes: [NSAttributedString.Key: Any] = [.foregroundColor: UIColor.mainSub.withAlphaComponent(0.4)]
		view.attributedPlaceholder = NSAttributedString(string: "settings_phone_number_ph".localized, attributes: attributes)
		view.delegate = self
		view.text = UserDefaultsManager.shared.number
		return view
	}()
	private lazy var countryImageView = {
		let view = UIImageView(image: CountryModel(rawValue: UserDefaultsManager.shared.country)?.image)
		view.contentMode = .scaleAspectFit
		return view
	}()
	private lazy var countryButton = {
		let view = UIButton()
		view.addTarget(self, action: #selector(countryAction), for: .touchUpInside)
		return view
	}()
	private lazy var countryLabel = {
		let view = UILabel()
		view.font = .bold(size: 18)
		view.textColor = .white
		view.adjustsFontSizeToFitWidth = true
		view.text = CountryModel(rawValue: UserDefaultsManager.shared.country)?.code
		return view
	}()
	private lazy var getView = {
		let view = UIImageView(image: .init(named: "settings_bottom"))
		view.contentMode = .scaleAspectFill
		view.isUserInteractionEnabled = true
		view.isHidden = true
		return view
	}()
	private lazy var getButton = {
		let view = UIButton()
		view.titleLabel?.font = .bold(size: 20)
		let title = "settings_get".localized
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
		view.addTarget(self, action: #selector(getAction), for: .touchUpInside)
		return view
	}()
	private lazy var shareButton = {
		let view = UIButton()
		view.titleLabel?.font = .bold(size: 20)
		let title = "share_data".localized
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
		view.addTarget(self, action: #selector(shareAction), for: .touchUpInside)
		return view
	}()
	private lazy var closeGetButton = {
		let view = UIButton()
		let img = UIImage(named: "close")
		view.setBackgroundImage(img, for: .normal)
		view.setBackgroundImage(img, for: .highlighted)
		view.addTarget(self, action: #selector(closeGetAction), for: .touchUpInside)
		return view
	}()
	private lazy var loader = {
		let view = UIActivityIndicatorView(style: .medium)
		view.hidesWhenStopped = true
		view.color = .white
		return view
	}()
	private lazy var andLabel = {
		let view = UILabel()
		view.font = .regular(size: 14)
		view.textColor = .mainSub
		view.text = "and".localized
		return view
	}()
	private lazy var getBottomLabel = {
		let view = UILabel()
		view.numberOfLines = 2
		view.font = .medium(size: 8)
		view.textColor = .white
		view.textAlignment = .center
		view.text = "settings_draft".localized
		view.adjustsFontSizeToFitWidth = true
		view.textColor = .mainDone
		return view
	}()
	private lazy var codeValueLabel = {
		let view = UILabel()
		view.font = .black(size: 48)
		view.textColor = .white
		view.textAlignment = .center
		view.adjustsFontSizeToFitWidth = true
		view.textColor = .white
		view.text = UserDefaultsManager.shared.code
		return view
	}()
	private lazy var codeBgView = {
		let view = UIImageView(image: .init(named: "button"))
		view.contentMode = .scaleAspectFill
		view.layer.cornerRadius = 27
		view.clipsToBounds = true
		view.layer.masksToBounds = true
		view.isUserInteractionEnabled = true
		return view
	}()
	private lazy var codeButton = {
		let view = UIButton()
		view.titleLabel?.font = .bold(size: 20)
		let title = "copy".localized
		view.setTitle(title, for: .normal)
		view.setTitle(title, for: .highlighted)
		view.setTitleColor(.white, for: .normal)
		view.setTitleColor(.white, for: .highlighted)
		view.backgroundColor = .mainBG
		view.layer.cornerRadius = 27
		view.clipsToBounds = true
		view.layer.masksToBounds = true
		view.addTarget(self, action: #selector(codeAction), for: .touchUpInside)
		return view
	}()
	private lazy var codeValueBgView = {
		let view = UIImageView(image: .init(named: "code"))
		view.contentMode = .scaleAspectFill
		view.isUserInteractionEnabled = true
		return view
	}()
	
	// - Lifecycle
	override func viewDidLoad() {
		super.viewDidLoad()
		configure()
	}
	
	override func viewDidAppear(_ animated: Bool) {
		super.viewDidAppear(animated)
		IQKeyboardManager.shared.isEnabled = true
	}
	
	override func viewWillDisappear(_ animated: Bool) {
		super.viewWillDisappear(animated)
		IQKeyboardManager.shared.isEnabled = false
	}
}

// MARK: - Actions
private extension SettingsViewController {
	@objc func getAction() {
		getView.isHidden = false
	}
	
	@objc func countryAction() {
		showCountry { [weak self] country in
			guard let self else { return }
			UserDefaultsManager.shared.country = country.rawValue
			self.update()
		}
	}
	
	@objc func closeAction() {
		skip()
	}
	
	@objc func shareAction() {
		loader.startAnimating()
		shareButton.isHidden = true
		FirebaseManager.shared.set { [weak self] in
			guard let self else { return }
			
			self.loader.stopAnimating()
			self.shareButton.isHidden = false
		}
	}
	
	@objc func closeGetAction() {
		getView.isHidden = true
	}
	
	@objc func codeAction() {
		UIImpactFeedbackGenerator(style: .medium).impactOccurred()
		UIPasteboard.general.string = UserDefaultsManager.shared.code
	}
	
	@objc func premiumAction() {
		showPaywallAll { [weak self] in
			guard let self else { return }
			
			self.premiumView.isHidden = UserDefaultsManager.shared.isPremium
			self.premiumPinView.isHidden = UserDefaultsManager.shared.isPremium
			self.premiumButton.isHidden = UserDefaultsManager.shared.isPremium
			update()
		}
	}
	
	func update() {
		let country = CountryModel(rawValue: UserDefaultsManager.shared.country)
		countryLabel.text = country?.code
		countryImageView.image = country?.image
		let width = UIScreen.main.bounds.width - 40
		let height = width / 353 * 103
		premiumView.snp.updateConstraints {
			$0.height.equalTo(UserDefaultsManager.shared.isPremium ? 1 : height)
		}
		
		premiumPinView.snp.updateConstraints {
			$0.height.equalTo(UserDefaultsManager.shared.isPremium ? 1 : height)
		}
	}
}

// MARK: - UITextFieldDelegate
extension SettingsViewController: UITextFieldDelegate {
	func textFieldDidEndEditing(_ textField: UITextField) {
		if let text = nameTextField.text {
			UserDefaultsManager.shared.name = text
		}
		
		if let text = numberTextField.text {
			UserDefaultsManager.shared.number = text
		}
	}
	
	func textFieldShouldReturn(_ textField: UITextField) -> Bool {
		textField.resignFirstResponder()
		return true
	}
}

// MARK: - Configure
private extension SettingsViewController {
	func configure() {
		configureUI()
		addSubviews()
		makeConstraints()
		LocationManager.shared.configure()
	}
	
	func configureUI() {
		view.backgroundColor = .mainBG
	}
	
	func addSubviews() {
		view.addSubview(titleLabel)
		view.addSubview(closeButton)
		view.addSubview(premiumView)
		premiumView.addSubview(premiumPinView)
		view.addSubview(premiumButton)
		view.addSubview(nameBgView)
		nameBgView.addSubview(nameTitleLabel)
		nameBgView.addSubview(nameTextField)
		view.addSubview(numberBgView)
		numberBgView.addSubview(numberTitleLabel)
		numberBgView.addSubview(numberSeparator)
		numberBgView.addSubview(numberTextField)
		numberBgView.addSubview(countryImageView)
		numberBgView.addSubview(countryLabel)
		numberBgView.addSubview(countryButton)
		view.addSubview(getButton)
		view.addSubview(getView)
		getView.addSubview(closeGetButton)
		getView.addSubview(shareButton)
		getView.addSubview(loader)
		getView.addSubview(getBottomLabel)
		getView.addSubview(andLabel)
		getView.addSubview(codeBgView)
		codeBgView.addSubview(codeButton)
		getView.addSubview(codeValueBgView)
		codeValueBgView.addSubview(codeValueLabel)
	}
	
	func makeConstraints() {
		codeValueLabel.snp.makeConstraints {
			$0.top.leading.equalTo(16)
			$0.bottom.trailing.equalTo(-16)
		}
		
		codeValueBgView.snp.makeConstraints {
			$0.height.equalTo(90)
			$0.width.equalTo(210)
			$0.centerX.equalToSuperview()
			$0.bottom.equalTo(codeBgView.snp.top).offset(-12)
			$0.top.equalTo(36)
		}
		
		codeBgView.snp.makeConstraints {
			$0.height.equalTo(54)
			$0.width.equalTo(210)
			$0.centerX.equalToSuperview()
			$0.bottom.equalTo(andLabel.snp.top).offset(-20)
		}
		
		codeButton.snp.makeConstraints {
			$0.leading.top.equalTo(2)
			$0.trailing.bottom.equalTo(-2)
		}
		
		closeGetButton.snp.makeConstraints {
			$0.top.equalTo(16)
			$0.height.width.equalTo(28)
			$0.trailing.equalTo(-16)
		}
		
		andLabel.snp.makeConstraints {
			$0.height.equalTo(17)
			$0.centerX.equalToSuperview()
			$0.bottom.equalTo(shareButton.snp.top).offset(-20)
		}
		
		getBottomLabel.snp.makeConstraints {
			$0.top.equalTo(shareButton.snp.bottom).offset(10)
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
			$0.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).offset(-15)
		}
		
		loader.snp.makeConstraints {
			$0.center.equalTo(shareButton.snp.center)
		}
		
		getButton.snp.makeConstraints {
			$0.height.equalTo(54)
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
			$0.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).offset(-45)
		}
		
		shareButton.snp.makeConstraints {
			$0.height.equalTo(54)
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
			$0.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).offset(-45)
		}
		
		getView.snp.makeConstraints {
			$0.leading.trailing.bottom.equalToSuperview()
			$0.height.equalTo(369).priority(999)
		}
		
		titleLabel.snp.makeConstraints {
			$0.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(10)
			$0.centerX.equalToSuperview()
		}
		
		closeButton.snp.makeConstraints {
			$0.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(8)
			$0.height.width.equalTo(28)
			$0.trailing.equalTo(-16)
		}
		
		let width = UIScreen.main.bounds.width - 40
		let height = width / 353 * 103
		premiumView.snp.makeConstraints {
			$0.top.equalTo(titleLabel.snp.bottom).offset(34)
			$0.height.equalTo(UserDefaultsManager.shared.isPremium ? 1 : height)
			$0.width.equalTo(width)
			$0.centerX.equalToSuperview()
		}
		
		premiumPinView.snp.makeConstraints {
			$0.height.equalTo(UserDefaultsManager.shared.isPremium ? 1 : height)
			$0.width.height.equalTo(height)
			$0.trailing.equalTo(-16)
			$0.bottom.equalTo(-17)
		}
		
		premiumButton.snp.makeConstraints {
			$0.top.equalTo(premiumPinView.snp.top)
			$0.leading.equalTo(premiumView.snp.leading)
			$0.trailing.equalTo(premiumView.snp.trailing)
			$0.bottom.equalTo(premiumView.snp.bottom)
		}
		
		nameBgView.snp.makeConstraints {
			$0.top.equalTo(premiumView.snp.bottom).offset(28)
			$0.height.equalTo(62)
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
			$0.bottom.equalTo(numberBgView.snp.top).offset(-37)
		}
		
		nameTitleLabel.snp.makeConstraints {
			$0.top.equalTo(4)
			$0.leading.equalTo(16)
		}
		
		nameTextField.snp.makeConstraints {
			$0.top.equalTo(20)
			$0.leading.equalTo(12)
			$0.trailing.equalTo(-12)
			$0.bottom.equalTo(-20)
		}
		
		numberBgView.snp.makeConstraints {
			$0.top.equalTo(nameBgView.snp.bottom).offset(16)
			$0.height.equalTo(62)
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
		}
		
		numberTitleLabel.snp.makeConstraints {
			$0.top.equalTo(4)
			$0.leading.equalTo(16)
		}
		
		numberSeparator.snp.makeConstraints {
			$0.top.equalTo(12)
			$0.leading.equalTo(105)
			$0.width.equalTo(1)
			$0.bottom.equalTo(-12)
		}
		
		numberTextField.snp.makeConstraints {
			$0.top.equalTo(20)
			$0.leading.equalTo(numberSeparator.snp.trailing).offset(12)
			$0.trailing.equalTo(-12)
			$0.bottom.equalTo(-20)
		}
		
		countryImageView.snp.makeConstraints {
			$0.height.width.equalTo(24)
			$0.leading.equalTo(16)
			$0.centerY.equalToSuperview()
		}
		
		countryLabel.snp.makeConstraints {
			$0.leading.equalTo(countryImageView.snp.trailing).offset(10)
			$0.centerY.equalToSuperview()
			$0.trailing.equalTo(numberSeparator.snp.leading).offset(-10)
		}
		
		countryButton.snp.makeConstraints {
			$0.top.bottom.leading.equalToSuperview()
			$0.trailing.equalTo(numberSeparator.snp.leading)
		}
	}
}
