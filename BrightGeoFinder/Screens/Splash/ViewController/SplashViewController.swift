import UIKit
import Lottie
import RevenueCatUI
import AppTrackingTransparency
import SnapKit

final class SplashViewController: UIViewController {
	// - UI
	private lazy var paywallView = {
		PaywallViewController().view ?? UIView()
	}()
	private lazy var backgroundView = {
		let view = UIImageView(image: .init(named: "splash"))
		view.contentMode = .scaleAspectFill
		return view
	}()
	private lazy var lottieView = {
		let view = LottieAnimationView(name: "splash")
		view.loopMode = .loop
		view.play()
		return view
	}()

	// - Lifecycle
	override func viewDidLoad() {
		super.viewDidLoad()
		configure()
	}
}

// MARK: - Load
extension SplashViewController {
	func load() {
		RevenueCatManager.shared.getCustomerInfo()
		
		DispatchQueue.main.asyncAfter(deadline: .now() + 3.05) { [weak self] in
			guard let self else { return }

			self.showMain()
			ATTrackingManager.requestTrackingAuthorization(completionHandler: { _ in })
		}
	}
}

// MARK: - Configure
private extension SplashViewController {
	func configure() {
		addSubviews()
		makeConstraints()
		load()
	}
		
	func addSubviews() {
		view.addSubview(paywallView)
		view.addSubview(backgroundView)
		view.addSubview(lottieView)
	}
	
	func makeConstraints() {
		paywallView.snp.makeConstraints {
			$0.top.leading.trailing.bottom.equalToSuperview()
		}
		
		backgroundView.snp.makeConstraints {
			$0.top.bottom.leading.trailing.equalToSuperview()
		}
		
		lottieView.snp.makeConstraints {
			$0.center.equalToSuperview()
		}
	}
}
