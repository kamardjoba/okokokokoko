import AppsFlyerLib

final class AnalyticsManager {
	// - Shared
	static let shared = AnalyticsManager()
}

// MARK: - Event
extension AnalyticsManager {
	func log(event: String) {
		AppsFlyerLib.shared().logEvent(event, withValues: [:])
	}
}

// MARK: - Start
extension AnalyticsManager {
	func start() {
		AppsFlyerLib.shared().start()
	}
}

// MARK: - Configure
extension AnalyticsManager {
	func configure() {
		AppsFlyerLib.shared().appsFlyerDevKey = ConstantsManager.appsflyer
		AppsFlyerLib.shared().appleAppID = ConstantsManager.appleID
	}
}
