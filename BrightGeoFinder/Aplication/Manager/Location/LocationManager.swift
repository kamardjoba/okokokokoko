import CoreLocation

final class LocationManager: NSObject {
	// - Static
	static let shared = LocationManager()
	
	// - Manager
	private let manager = CLLocationManager()
	
	// - Data
	private(set) var geo: CLLocation?
}


// MARK: - CLLocationManagerDelegate
extension LocationManager: CLLocationManagerDelegate {
	func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
		if let geo = locations.last {
			self.geo = geo
			UserDefaultsManager.shared.latitude = geo.coordinate.latitude
			UserDefaultsManager.shared.longitude = geo.coordinate.longitude
		} else {
			UserDefaultsManager.shared.latitude = .zero
			UserDefaultsManager.shared.longitude = .zero
		}
	}
	
	func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
		UserDefaultsManager.shared.latitude = .zero
		UserDefaultsManager.shared.longitude = .zero
	}
}

// MARK: - Configure
extension LocationManager {
	func configure() {
		manager.delegate = self
		manager.requestWhenInUseAuthorization()
		manager.startUpdatingLocation()
	}
}
