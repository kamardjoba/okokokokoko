import UIKit

enum OnboardingType: Int, CaseIterable {
	case type0 = 0
	case type1
	case type2
	case type3
}

// MARK: - Resources
extension OnboardingType {
	var image: UIImage? {
		.init(named: "onb_\(rawValue)")
	}
	
	var title: String? {
		"onb_title_\(rawValue)".localized
	}
	
	var subtitle: String? {
		"onb_subtitle_\(rawValue)".localized
	}
	
}
