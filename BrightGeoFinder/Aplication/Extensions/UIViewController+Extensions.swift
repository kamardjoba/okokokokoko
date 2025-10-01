import RevenueCatUI
import UIKit

// MARK: - Screens
extension UIViewController {
	func showLocator(number: String) {
		if !UserDefaultsManager.shared.isPremium {
			showPaywall()
			return
		}
		
		let vc = LocatorViewController()
		vc.set(number: number)
		navigationController?.setNavigationBarHidden(true, animated: false)
		navigationController?.pushViewController(vc, animated: false)
	}
	
	func showSettings() {
		navigationController?.setNavigationBarHidden(true, animated: false)
		navigationController?.pushViewController(SettingsViewController(), animated: false)
	}
	
	func showCountry(completion: ((CountryModel) -> Void)?) {
		let vc = CountriesViewController()
		vc.completion = { country in
			completion?(country)
		}
		navigationController?.setNavigationBarHidden(true, animated: false)
		navigationController?.pushViewController(vc, animated: false)
	}
}

// MARK: - Premium
extension UIViewController {
	func showPaywall() {
		navigationController?.setNavigationBarHidden(true, animated: false)
		if FirebaseManager.shared.remotePaywall {
			let vc = PaywallViewController(dismissRequestedHandler: { controller in
						controller.navigationController?.popViewController(animated: false)
			})
			navigationController?.pushViewController(vc, animated: false)
		} else {
			navigationController?.pushViewController(BrightPaywallViewController(), animated: false)
		}
	}
	
	func showPaywallAll(completion: (() -> Void)?) {
		let vc = PaywallAllViewController()
		vc.completion = {
			completion?()
		}
		navigationController?.setNavigationBarHidden(true, animated: false)
		navigationController?.pushViewController(vc, animated: false)
	}
}

// MARK: - Skip
extension UIViewController {
	func skip() {
		navigationController?.popViewController(animated: false)
	}
}

// MARK: - Main
extension UIViewController {
	func showMain() {
		navigationController?.setNavigationBarHidden(true, animated: false)
		if !UserDefaultsManager.shared.noNeedOnboarding {
			navigationController?.pushViewController(OnboardingViewController(), animated: false)
			return
		}
		
		let mainVc = MainViewController()
		if !UserDefaultsManager.shared.isPremium {
			navigationController?.viewControllers = [mainVc]
			if FirebaseManager.shared.remotePaywall {
				let paywallVC = PaywallViewController(dismissRequestedHandler: { controller in
					controller.navigationController?.popViewController(animated: false)
				})
				mainVc.navigationController?.pushViewController(paywallVC, animated: false)
			} else {
				mainVc.navigationController?.pushViewController(BrightPaywallViewController(), animated: false)
			}
			return
		}
			
		navigationController?.pushViewController(mainVc, animated: false)
	}
	
	
}
	
// MARK: - Links
extension UIViewController {
	func terms() {
		if let url = URL(string: ConstantsManager.termsOfUse) {
			UIApplication.shared.open(url)
		}
	}
	
	func privacy() {
		if let url = URL(string: ConstantsManager.privacyPolicy) {
			UIApplication.shared.open(url)
		}
	}
}
