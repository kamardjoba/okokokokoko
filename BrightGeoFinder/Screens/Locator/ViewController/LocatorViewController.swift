import UIKit
import MapKit
import IQKeyboardManagerSwift

final class LocatorViewController: UIViewController {
	// - UI
	private lazy var map = {
		let view = MKMapView()
		view.mapType = .hybrid
		return view
	}()
	
	// - Search
	private lazy var bottomView = {
		let view = UIImageView(image: .init(named: "locator_bottom"))
		view.contentMode = .scaleAspectFill
		view.isUserInteractionEnabled = true
		return view
	}()
	private lazy var codeEnterBottomView = {
		let view = UIImageView(image: .init(named: "code_enter_bottom"))
		view.contentMode = .scaleAspectFill
		view.isUserInteractionEnabled = true
		view.isHidden = true
		return view
	}()
	private lazy var numberLabel = {
		let view = UILabel()
		view.font = .bold(size: 26)
		view.textColor = .white
		return view
	}()
	private lazy var loadLabel = {
		let view = UILabel()
		view.font = .bold(size: 32)
		view.textColor = .white
		view.text = "13%"
		return view
	}()
	private lazy var loadImageView = {
		let view = UIImageView(image: .init(named: "search_0"))
		view.contentMode = .scaleAspectFill
		return view
	}()
	private lazy var loadTitleImageView = {
		let view = UIImageView(image: .init(named: "search_title_0"))
		view.contentMode = .scaleAspectFit
		return view
	}()
	private lazy var codeEnterDoneImageView = {
		let view = UIImageView(image: .init(named: "done"))
		view.contentMode = .scaleAspectFill
		return view
	}()
	private lazy var codeEnterBgView = {
		let view = UIView()
		view.layer.cornerRadius = 14
		view.backgroundColor = .mainBG
		view.layer.borderColor = UIColor.mainSub.withAlphaComponent(0.25).cgColor
		view.layer.borderWidth = 1
		return view
	}()
	private lazy var codeEnterTextField = {
		let view = UITextField()
		view.keyboardType = .phonePad
		view.textColor = .white
		view.font = .medium(size: 18)
		let attributes: [NSAttributedString.Key: Any] = [.foregroundColor: UIColor.mainSub.withAlphaComponent(0.4)]
		view.attributedPlaceholder = NSAttributedString(string: "write_code_ph".localized, attributes: attributes)
		view.delegate = self
		return view
	}()
	private lazy var skipButton = {
		let view = UIButton()
		let img = UIImage(named: "back")
		view.setBackgroundImage(img, for: .normal)
		view.setBackgroundImage(img, for: .highlighted)
		view.addTarget(self, action: #selector(skipAction), for: .touchUpInside)
		return view
	}()
	private lazy var numberDoneLabel = {
		let view = UILabel()
		view.font = .bold(size: 26)
		view.textColor = .white
		return view
	}()
	private lazy var doneLabel = {
		let view = UILabel()
		view.textAlignment = .center
		view.font = .bold(size: 18)
		view.textColor = .white
		view.text = "done_subtitle".localized
		view.adjustsFontSizeToFitWidth = true
		return view
	}()
	private lazy var findBgView = {
		let view = UIImageView(image: .init(named: "button"))
		view.contentMode = .scaleAspectFill
		view.layer.cornerRadius = 27
		view.clipsToBounds = true
		view.layer.masksToBounds = true
		view.isUserInteractionEnabled = true
		return view
	}()
	private lazy var findButton = {
		let view = UIButton()
		view.titleLabel?.font = .bold(size: 20)
		let title = "done_find".localized
		view.setTitle(title, for: .normal)
		view.setTitle(title, for: .highlighted)
		view.setTitleColor(.white, for: .normal)
		view.setTitleColor(.white, for: .highlighted)
		view.backgroundColor = .mainBG
		view.layer.cornerRadius = 27
		view.clipsToBounds = true
		view.layer.masksToBounds = true
		view.addTarget(self, action: #selector(findAction), for: .touchUpInside)
		return view
	}()
	
	// - Data
	private var number: String = ""
	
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

// MARK: - Set
extension LocatorViewController {
	func set(number: String) {
		self.number = number
		
		numberLabel.text = number
		numberDoneLabel.text = number
	}
}

// MARK: - UITextFieldDelegate
extension LocatorViewController: UITextFieldDelegate {
	func textFieldShouldReturn(_ textField: UITextField) -> Bool {
		textField.resignFirstResponder()
		return true
	}
}

// MARK: - Action
private extension LocatorViewController {
	@objc func findAction() {
		FirebaseManager.shared.get(number: number, code: codeEnterTextField.text ?? "") { [weak self] name, geo in
			guard let self, let geo, let name else {
				let attributes: [NSAttributedString.Key: Any] = [.foregroundColor: UIColor.red.withAlphaComponent(0.7)]
				self?.codeEnterTextField.attributedPlaceholder = NSAttributedString(string: "Error", attributes: attributes)
				self?.codeEnterTextField.text = ""
				return
			}
			
			let annotation = BrightAnnotation(coordinate: geo)
			self.codeEnterTextField.isUserInteractionEnabled = true
			self.findButton.isEnabled = false
			self.map.addAnnotation(annotation)
			UIView.animate(withDuration: 2.15) {
				self.map.setRegion(MKCoordinateRegion(center: geo, latitudinalMeters: 700, longitudinalMeters: 700), animated: true)
			}
		}
	}
	
	@objc func skipAction() {
		skip()
	}
}

// MARK: - MKMapViewDelegate
extension LocatorViewController: MKMapViewDelegate {
	func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
		guard let annotation = annotation as? BrightAnnotation else { return nil }
		let id = "BrightAnnotationView"
		var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: id) as? BrightAnnotationView
		if annotationView == nil {
			annotationView = BrightAnnotationView(annotation: annotation, reuseIdentifier: id)
			annotationView?.canShowCallout = true
		} else {
			annotationView?.annotation = annotation
		}
		return annotationView
	}
}

// MARK: - Load
private extension LocatorViewController {
	func load() {
		DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
			guard let self else { return }
			
			self.loadImageView.image = UIImage(named: "search_1")
			self.loadTitleImageView.image = UIImage(named: "search_title_1")
			self.loadLabel.text = "46%"
			DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
				self.loadImageView.image = UIImage(named: "search_2")
				self.loadTitleImageView.image = UIImage(named: "search_title_2")
				self.loadLabel.text = "64%"
				DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
					self.loadImageView.image = UIImage(named: "search_3")
					self.loadTitleImageView.image = UIImage(named: "search_title_3")
					self.loadLabel.text = "98%"
					DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
						self.bottomView.isHidden = true
						self.codeEnterBottomView.isHidden = false
					}
				}
			}
		}
	}
}

// MARK: - Configure
private extension LocatorViewController {
	func configure() {
		configureUI()
		addSubviews()
		makeConstraints()
		configureMap()
		load()
	}
	
	func configureUI() {
		view.backgroundColor = .white
	}
	
	func configureMap() {
		map.setRegion(MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 0.0, longitude: -50.0),
										 latitudinalMeters: 10000000,
										 longitudinalMeters: 10000000), animated: false)
	}
	
	func addSubviews() {
		view.addSubview(map)
		
		// - Search
		view.addSubview(bottomView)
		view.addSubview(codeEnterBottomView)
		codeEnterBottomView.addSubview(codeEnterDoneImageView)
		codeEnterBottomView.addSubview(skipButton)
		codeEnterBottomView.addSubview(numberDoneLabel)
		codeEnterBottomView.addSubview(doneLabel)
		codeEnterBottomView.addSubview(codeEnterBgView)
		codeEnterBgView.addSubview(codeEnterTextField)
		codeEnterBottomView.addSubview(findBgView)
		findBgView.addSubview(findButton)
		bottomView.addSubview(loadImageView)
		loadImageView.addSubview(loadLabel)
		bottomView.addSubview(loadTitleImageView)
		bottomView.addSubview(numberLabel)
	}
	
	func makeConstraints() {
		map.snp.makeConstraints {
			$0.top.equalTo(-80)
			$0.trailing.leading.equalToSuperview()
			$0.bottom.equalTo(bottomView.snp.top).offset(30)
		}
		
		// - Search
		bottomView.snp.makeConstraints {
			$0.leading.trailing.bottom.equalToSuperview()
			$0.height.equalTo(293).priority(999)
		}
		
		loadImageView.snp.makeConstraints {
			$0.centerX.equalToSuperview()
			$0.centerY.equalTo(bottomView.snp.top)
			$0.height.width.equalTo(150)
		}
		
		loadTitleImageView.snp.makeConstraints {
			$0.centerX.equalToSuperview()
			$0.bottom.equalTo(numberLabel.snp.top).offset(-16)
			$0.height.equalTo(Size.isSmall ? 25 : 31)
		}
		
		numberLabel.snp.makeConstraints {
			$0.centerX.equalToSuperview()
			$0.top.equalTo(164)
		}
		
		loadLabel.snp.makeConstraints {
			$0.center.equalToSuperview()
		}
		
		codeEnterBottomView.snp.makeConstraints {
			$0.leading.trailing.bottom.equalToSuperview()
			$0.height.equalTo(394).priority(999)
		}
		
		codeEnterDoneImageView.snp.makeConstraints {
			$0.centerX.equalToSuperview()
			$0.centerY.equalTo(codeEnterBottomView.snp.top)
			$0.height.width.equalTo(135)
		}
		
		skipButton.snp.makeConstraints {
			$0.leading.equalTo(16)
			$0.top.equalTo(20)
			$0.height.width.equalTo(40)
		}
		
		numberDoneLabel.snp.makeConstraints {
			$0.centerX.equalToSuperview()
			$0.top.equalTo(107)
		}
		
		doneLabel.snp.makeConstraints {
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
			$0.top.equalTo(numberDoneLabel.snp.bottom).offset(16)
		}
		
		codeEnterBgView.snp.makeConstraints {
			$0.top.equalTo(doneLabel.snp.bottom).offset(12)
			$0.height.equalTo(62)
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
		}
		
		codeEnterTextField.snp.makeConstraints {
			$0.top.equalTo(20)
			$0.leading.equalTo(12)
			$0.trailing.equalTo(-12)
			$0.bottom.equalTo(-20)
		}
		
		findBgView.snp.makeConstraints {
			$0.top.equalTo(codeEnterBgView.snp.bottom).offset(24)
			$0.height.equalTo(54)
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
		}
		
		findButton.snp.makeConstraints {
			$0.leading.top.equalTo(2)
			$0.trailing.bottom.equalTo(-2)
		}
	}
}


