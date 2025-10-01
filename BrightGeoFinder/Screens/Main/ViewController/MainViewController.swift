import UIKit
import IQKeyboardManagerSwift
import ContactsUI
import RevenueCatUI

final class MainViewController: UIViewController {
	// - UI
	private lazy var imageView = {
		let view = UIImageView(image: .init(named: "main_bg"))
		view.contentMode = .scaleAspectFill
		return view
	}()
	private lazy var imageIconView = {
		let view = UIImageView(image: .init(named: "main"))
		view.contentMode = .scaleAspectFill
		return view
	}()
	private lazy var settingsButton = {
		let view = UIButton()
		let img = UIImage(named: "settings")
		view.setBackgroundImage(img, for: .normal)
		view.setBackgroundImage(img, for: .highlighted)
		view.addTarget(self, action: #selector(settingsAction), for: .touchUpInside)
		return view
	}()
	private lazy var bottomView = {
		let view = UIImageView(image: .init(named: "main_bottom"))
		view.contentMode = .scaleAspectFill
		view.isUserInteractionEnabled = true
		return view
	}()
	private lazy var titleImageView = {
		let view = UIImageView(image: .init(named: "main_title"))
		view.contentMode = .scaleAspectFit
		return view
	}()
	private lazy var contactsBgView = {
		let view = UIImageView(image: .init(named: "button"))
		view.contentMode = .scaleAspectFill
		view.layer.cornerRadius = 27
		view.clipsToBounds = true
		view.layer.masksToBounds = true
		view.isUserInteractionEnabled = true
		return view
	}()
	private lazy var contactsButton = {
		let view = UIButton()
		view.titleLabel?.font = .bold(size: 20)
		let title = "main_contacts".localized
		view.setTitle(title, for: .normal)
		view.setTitle(title, for: .highlighted)
		view.setTitleColor(.white, for: .normal)
		view.setTitleColor(.white, for: .highlighted)
		view.backgroundColor = .mainBG
		view.layer.cornerRadius = 27
		view.clipsToBounds = true
		view.layer.masksToBounds = true
		view.addTarget(self, action: #selector(contactsAction), for: .touchUpInside)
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
	private lazy var countryLabel = {
		let view = UILabel()
		view.font = .bold(size: 18)
		view.textColor = .white
		view.adjustsFontSizeToFitWidth = true
		return view
	}()
	private lazy var orLabel = {
		let view = UILabel()
		view.font = .regular(size: 14)
		view.textColor = .mainSub
		view.text = "or".localized
		return view
	}()
	private lazy var draftLabel = {
		let view = UILabel()
		view.font = .medium(size: 8)
		view.textColor = .mainDone
		view.text = "main_draft".localized
		return view
	}()
	private lazy var countryImageView = {
		let view = UIImageView(image: self.country.image)
		view.contentMode = .scaleAspectFit
		return view
	}()
	private lazy var countryButton = {
		let view = UIButton()
		view.addTarget(self, action: #selector(countryAction), for: .touchUpInside)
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
		view.attributedPlaceholder = NSAttributedString(string: "main_phone_number_ph".localized, attributes: attributes)
		view.delegate = self
		return view
	}()
	
	// - Data
	private var number: String = ""
	private var country: CountryModel = .US
	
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

// MARK: - Update
extension MainViewController {
	func update() {
		countryImageView.image = country.image
		countryLabel.text = country.code
		view.layoutIfNeeded()
	}
}

// MARK: - CNContactPickerDelegate
extension MainViewController: CNContactPickerDelegate {
	func contactPicker(_ picker: CNContactPickerViewController, didSelect contact: CNContact) {
		if let phoneNumber = contact.phoneNumbers.first?.value.stringValue {
			let num = phoneNumber.split(separator: " ")
			if let code = num.first, phoneNumber.hasPrefix("+") {
				country = CountryModel.allCases.first { $0.code == code } ?? .US
			} else {
				country = .US
			}
			
			number = phoneNumber.replacingOccurrences(of: "\(country.rawValue) ", with: "").filter { $0.isNumber }
			update()
		}
		
		dismiss(animated: true, completion: nil)
	}
	
	func contactPickerDidCancel(_ picker: CNContactPickerViewController) {
		dismiss(animated: true, completion: nil)
	}
}

// MARK: - Actions
private extension MainViewController {
	@objc func continueAction() {
		showLocator(number: country.code + number)
	}
	
	@objc func countryAction() {
		showCountry { [weak self] country in
			guard let self else { return }
			self.country = country
			self.update()
		}
	}
	
	@objc func settingsAction() {
		showSettings()
	}
	
	@objc func contactsAction() {
		let store = CNContactStore()
		store.requestAccess(for: .contacts) { granted, _ in
			if !granted { return }
			
			DispatchQueue.main.async { [weak self] in
				guard let self else { return }
				let contactPicker = CNContactPickerViewController()
				contactPicker.delegate = self
				contactPicker.predicateForEnablingContact = NSPredicate(format: "phoneNumbers.@count > 0")
				self.present(contactPicker,
							 animated: true,
							 completion: nil)
			}
		}
	}
}

// MARK: - UITextFieldDelegate
extension MainViewController: UITextFieldDelegate {
	func textFieldDidEndEditing(_ textField: UITextField) {
		if let text = textField.text {
			number = text
		}
	}
	
	func textFieldShouldReturn(_ textField: UITextField) -> Bool {
		textField.resignFirstResponder()
		return true
	}
}

// MARK: - Configure
private extension MainViewController {
	func configure() {
		addSubviews()
		makeConstraints()
		update()
	}
	
	func addSubviews() {
		view.addSubview(imageView)
		view.addSubview(imageIconView)
		view.addSubview(settingsButton)
		view.addSubview(bottomView)
		bottomView.addSubview(titleImageView)
		bottomView.addSubview(numberBgView)
		bottomView.addSubview(orLabel)
		numberBgView.addSubview(countryImageView)
		numberBgView.addSubview(countryLabel)
		numberBgView.addSubview(numberSeparator)
		numberBgView.addSubview(numberTextField)
		numberBgView.addSubview(countryButton)
		bottomView.addSubview(contactsBgView)
		bottomView.addSubview(draftLabel)
		contactsBgView.addSubview(contactsButton)
		bottomView.addSubview(continueButton)
	}
	
	func makeConstraints() {
		imageView.snp.makeConstraints {
			$0.top.bottom.leading.trailing.equalToSuperview()
		}
		
		let imageWidth = UIScreen.main.bounds.width - (Size.isSmall ? 180 : 100)
		imageIconView.snp.makeConstraints {
			$0.centerX.equalToSuperview()
			$0.width.equalTo(imageWidth)
			$0.height.equalTo(imageWidth / 300 * 258)
			$0.bottom.equalTo(bottomView.snp.top).offset(Size.isSmall ? -30 : -60)
		}
		
		settingsButton.snp.makeConstraints {
			$0.top.equalTo(view.safeAreaLayoutGuide.snp.top)
			$0.height.width.equalTo(44)
			$0.trailing.equalTo(-20)
		}

		bottomView.snp.makeConstraints {
			$0.top.equalTo(titleImageView.snp.top).offset(-32)
			$0.leading.trailing.bottom.equalToSuperview()
			$0.height.equalTo(423).priority(999)
		}
		
		let titleWidth = UIScreen.main.bounds.width - 40
		titleImageView.snp.makeConstraints {
			$0.height.equalTo(titleWidth / 363 * 62)
			$0.width.equalTo(titleWidth)
			$0.trailing.equalTo(-20)
			$0.leading.equalTo(20)
			$0.bottom.equalTo(numberBgView.snp.top).offset(-20)
		}
		
		numberBgView.snp.makeConstraints {
			$0.height.equalTo(62)
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
			$0.bottom.equalTo(contactsBgView.snp.top).offset(-37)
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
		
		contactsBgView.snp.makeConstraints {
			$0.height.equalTo(54)
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
			$0.bottom.equalTo(continueButton.snp.top).offset(-36)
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
		
		orLabel.snp.makeConstraints {
			$0.centerX.equalToSuperview()
			$0.top.equalTo(numberBgView.snp.bottom).offset(10)
		}
		
		contactsButton.snp.makeConstraints {
			$0.leading.top.equalTo(2)
			$0.trailing.bottom.equalTo(-2)
		}
		
		draftLabel.snp.makeConstraints {
			$0.centerX.equalToSuperview()
			$0.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).offset(-19)
		}
		
		continueButton.snp.makeConstraints {
			$0.height.equalTo(54)
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
			$0.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).offset(-45)
		}
	}
}

