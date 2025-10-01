import UIKit

enum ActionsItem: String, CaseIterable {
	case terms
	case restore
	case privacy
	case skip
}

extension ActionsItem {
	var title: String {
		switch self {
		case .terms: return "terms_of_use".localized
		case .restore: return "restore".localized
		case .privacy: return "privacy_policy".localized
		case .skip: return "skip".localized
		}
	}
}
