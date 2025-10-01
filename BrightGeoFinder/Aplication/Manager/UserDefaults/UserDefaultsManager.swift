import Foundation

enum Key: String {
	// - Onboarding
	case noNeedOnboarding = "noNeedOnboarding"

	// - UserData
	case name = "name"
	case number = "number"
	case country = "country"
	case longitude = "longitude"
	case latitude = "latitude"
	case code = "code"

	// - Premium
	case isPremium = "isPremium"
}

final class UserDefaultsManager: NSObject {
	// - Static
	static let shared = UserDefaultsManager()
	
	// - Standard
	private let standard = UserDefaults.standard
	
	// - Lifecycle
	private override init() {
		super.init()
	}
}

// MARK: - Public
extension UserDefaultsManager {
	// - Onboarding
	var noNeedOnboarding: Bool {
		set { save(value: newValue, key: .noNeedOnboarding) }
		get { getBool(key: .noNeedOnboarding) }
	}
	
	// - Data
	var name: String {
		set { save(value: newValue, key: .name) }
		get { get(key: .name) }
	}
	
	var number: String {
		set { save(value: newValue, key: .number) }
		get { get(key: .number) }
	}
	
	var country: String {
		set { save(value: newValue, key: .country) }
		get { get(key: .country) }
	}
	
	var longitude: Double {
		set { save(value: newValue, key: .longitude) }
		get { getDouble(key: .longitude) }
	}
	
	var latitude: Double {
		set { save(value: newValue, key: .latitude) }
		get { getDouble(key: .latitude) }
	}
	
	var code: String {
		set { save(value: newValue, key: .code) }
		get { get(key: .code) }
	}
	
	// - Premium
	var isPremium: Bool {
		set { save(value: newValue, key: .isPremium) }
		get { getBool(key: .isPremium) }
	}
}

// MARK: - Save
private extension UserDefaultsManager {
	func save(value: Bool, key: Key) {
		standard.set(value, forKey: key.rawValue)
	}
	
	func save(value: String, key: Key) {
		standard.set(value, forKey: key.rawValue)
	}
	
	func save(value: Double, key: Key) {
		standard.set(value, forKey: key.rawValue)
	}
}

// MARK: - Get
private extension UserDefaultsManager {
	func getBool(key: Key) -> Bool {
		standard.bool(forKey: key.rawValue)
	}
	
	func get(key: Key) -> String {
		standard.string(forKey: key.rawValue) ?? ""
	}
	
	func getDouble(key: Key) -> Double {
		standard.double(forKey: key.rawValue)
	}
}
