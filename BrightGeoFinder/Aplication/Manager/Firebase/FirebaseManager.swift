import FirebaseCore
import Firebase
import FirebaseRemoteConfig
import CoreLocation

private enum FirebaseKeys: String {
	// - DB
	case base = "data_base"
	case number = "number"
	case name = "name"
	case geo = "geo"
	case code = "code"

	// - Config
	case id = "product_id"
	case remotePaywall = "paywall_remote"
}

final class FirebaseManager {
	// - Static
	static let shared = FirebaseManager()
		
	// - Config
	private(set) var config: RemoteConfig?
	
	// - Data
	private(set) var id = "weekly.trial"
	private(set) var remotePaywall: Bool = false
	
	// - Action
	var update: (() -> Void)?

	// - Lifecycle
	private init() {}
}

// MARK: - Configure
extension FirebaseManager {
	func configure() {
		FirebaseApp.configure()
		
		config = RemoteConfig.remoteConfig()
		let settings = RemoteConfigSettings()
		settings.minimumFetchInterval = 0
		config?.configSettings = settings
		fetch()
	}
}
	
// MARK: - Set
extension FirebaseManager {
	func set(completion: (() -> Void)?) {
		let geo = GeoPoint(latitude: UserDefaultsManager.shared.latitude,
						   longitude: UserDefaultsManager.shared.longitude)
		let number = (CountryModel(rawValue: UserDefaultsManager.shared.country)?.code ?? "+1") + UserDefaultsManager.shared.number

		let data: [String: Any] = [FirebaseKeys.code.rawValue: UserDefaultsManager.shared.code,
								   FirebaseKeys.name.rawValue: UserDefaultsManager.shared.name,
								   FirebaseKeys.number.rawValue: number,
								   FirebaseKeys.geo.rawValue: geo]
		
		Firestore.firestore()
			.collection(FirebaseKeys.base.rawValue)
			.document(number)
			.setData(data) { _ in completion?() }
	}
}

// MARK: - Get
extension FirebaseManager {
	func get(number: String, code: String, completion: ((_ name: String?, _ geo: CLLocationCoordinate2D?) -> Void)?) {
		Firestore.firestore()
			.collection(FirebaseKeys.base.rawValue)
			.document(number)
			.getDocument { [weak self] document, _ in
				guard let self, let document, document.exists else {
				completion?(nil, nil)
				return
			}
			
			let data = document.data()
			if code != data?[FirebaseKeys.code.rawValue] as? String {
				completion?(nil, nil)
				return
			}
			
				let geo = data?[FirebaseKeys.geo.rawValue] as? GeoPoint
				completion?(data?[FirebaseKeys.name.rawValue] as? String, CLLocationCoordinate2D(latitude: geo?.latitude ?? .zero,
																		  longitude: geo?.longitude ?? .zero))
		}
	}
}

// MARK: - Fetch
private extension FirebaseManager {
	func fetch() {
		config?.fetch() { [weak self] _, _  in
			guard let self, let config else { return }
			
			config.activate { _, error in
				self.id = config[FirebaseKeys.id.rawValue].stringValue
				self.remotePaywall = config[FirebaseKeys.remotePaywall.rawValue].boolValue
			}
		}
	}
}
