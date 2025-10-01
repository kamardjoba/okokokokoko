import UIKit
import AppTrackingTransparency

final class OnboardingViewController: UIViewController {
	// - UI
	private lazy var collectionView = {
		let view = UICollectionView(frame: .zero, collectionViewLayout: .init())
		view.contentInset = .zero
		view.contentMode = .center
		view.backgroundColor = .clear
		view.showsVerticalScrollIndicator = false
		view.showsHorizontalScrollIndicator = false
		view.clipsToBounds = false
		view.isScrollEnabled = false
		view.allowsSelection = false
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
	
	// - DataSource
	private var dataSource: OnboardingDataSource?

	// - Lifecycle
	override func viewDidLoad() {
		super.viewDidLoad()
		configure()
	}
}

// MARK: - Actions
private extension OnboardingViewController {
	@objc func continueAction() {
		dataSource?.scroll() { [weak self] in
			guard let self else { return }
			
			UserDefaultsManager.shared.noNeedOnboarding = true
			self.showMain()
		}
	}
}

// MARK: - DataSource
extension OnboardingViewController {
	func configureDataSource() {
		dataSource = OnboardingDataSource(collectionView: collectionView)
		reloadData()
	}
	
	func reloadData() {
		dataSource?.reloadData()
	}
}

// MARK: - Configure
private extension OnboardingViewController {
	func configure() {
		configureUI()
		addSubviews()
		makeConstraints()
		configureDataSource()
	}
	
	func configureUI() {
		view.backgroundColor = .mainBG
	}

	func addSubviews() {
		view.addSubview(collectionView)
		view.addSubview(continueButton)
	}
	
	func makeConstraints() {
		collectionView.snp.makeConstraints {
			$0.height.equalTo(UIScreen.main.bounds.height)
			$0.width.equalTo(UIScreen.main.bounds.width)
			$0.top.leading.trailing.bottom.equalToSuperview()
		}
		
		continueButton.snp.makeConstraints {
			$0.height.equalTo(54)
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
			$0.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).offset(-45)
		}
	}
}
