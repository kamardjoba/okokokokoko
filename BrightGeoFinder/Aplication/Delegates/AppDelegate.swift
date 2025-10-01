import UIKit
import IQKeyboardManagerSwift

@main
final class AppDelegate: UIResponder, UIApplicationDelegate {
	func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
		setup(application, didFinishLaunchingWithOptions: launchOptions)
		return true
	}
}

// MARK: - Setup
private extension AppDelegate {
	func setup(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) {
		RevenueCatManager.shared.configure()
		FirebaseManager.shared.configure()
		AnalyticsManager.shared.configure()
		
		IQKeyboardManager.shared.resignOnTouchOutside = true
		IQKeyboardManager.shared.keyboardDistance = 19
		
		if UserDefaultsManager.shared.country.isEmpty {
			UserDefaultsManager.shared.country = CountryModel.US.rawValue
		}
		
		if UserDefaultsManager.shared.code.isEmpty {
			var code: [Int] = []
			let ints = [0,1,2,3,4,5,6,7,8,9]
			[0,1,2,3,4,5].forEach { num in
				code.append(ints.randomElement() ?? 0)
			}
			UserDefaultsManager.shared.code = String.code()
		}
	}
}
