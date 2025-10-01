import MapKit

final class BrightAnnotationView: MKAnnotationView {
	// - UI
	private var label: UILabel?
	private var imageView = UIImageView(image: .init(named: "pin"))
	
	// - Lifecycle
	override init(annotation: MKAnnotation?, reuseIdentifier: String?) {
		super.init(annotation: annotation, reuseIdentifier: reuseIdentifier)
		configure()
	}

	required init?(coder aDecoder: NSCoder) {
		super.init(coder: aDecoder)
		configure()
	}
}

// MARK: - Configure
private extension BrightAnnotationView {
	func configure() {
		frame = CGRect(x: 0, y: 0, width: 48, height: 48)
		centerOffset = CGPoint(x: 0, y: -(frame.size.height / 2))
		imageView = UIImageView(frame: CGRect(x: 0, y: 0, width: 48, height: 48))
		imageView.image = .init(named: "pin")
		imageView.contentMode = .scaleAspectFit
		addSubview(imageView)
	}
}

final class BrightAnnotation: NSObject, MKAnnotation {
	// - Data
	var title: String?
	var image = UIImage(named: "pin")
	var coordinate: CLLocationCoordinate2D

	// - Lifecycle
	init(name: String? = "", coordinate: CLLocationCoordinate2D) {
		self.title = name
		self.coordinate = coordinate
	}
}

