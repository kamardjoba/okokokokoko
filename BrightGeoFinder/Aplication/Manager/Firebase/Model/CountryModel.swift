import UIKit
import CoreLocation

enum CountryModel: String, CaseIterable {
	case AT
	case AU
	case BE
	case BG
	case BR
	case BY
	case CA
	case CH
	case CN
	case DE
	case DK
	case ES
	case FR
	case GB
	case HR
	case HU
	case IL
	case IT
	case JP
	case KR
	case LT
	case LV
	case NL
	case PH
	case PL
	case PT
	case RO
	case RS
	case RU
	case SE
	case SG
	case SI
	case SK
	case TJ
	case TR
	case UA
	case US
	case VN
}

// MARK: - Public
extension CountryModel {
	var image: UIImage? {
		UIImage(named: rawValue)
	}
	
	var code: String {
		switch self {
		case .AT: return "+43"
		case .AU: return "+61"
		case .BE: return "+32"
		case .BG: return "+359"
		case .BR: return "+55"
		case .BY: return "+375"
		case .CA: return "+1"
		case .CH: return "+41"
		case .CN: return "+86"
		case .DE: return "+49"
		case .DK: return "+45"
		case .ES: return "+34"
		case .FR: return "+33"
		case .GB: return "+44"
		case .HR: return "+385"
		case .HU: return "+36"
		case .IL: return "+972"
		case .IT: return "+39"
		case .JP: return "+81"
		case .KR: return "+82"
		case .LT: return "+370"
		case .LV: return "+371"
		case .NL: return "+31"
		case .PH: return "+63"
		case .PL: return "+48"
		case .PT: return "+351"
		case .RO: return "+40"
		case .RS: return "+381"
		case .RU: return "+7"
		case .SE: return "+46"
		case .SG: return "+65"
		case .SI: return "+386"
		case .SK: return "+421"
		case .TJ: return "+992"
		case .TR: return "+90"
		case .UA: return "+380"
		case .US: return "+1"
		case .VN: return "+84"
		}
	}
	
	var name: String {
		switch self {
		case .AT: return "Austria"
		case .AU: return "Australia"
		case .BE: return "Belgium"
		case .BG: return "Bulgaria"
		case .BR: return "Brazil"
		case .BY: return "Belarus"
		case .CA: return "Canada"
		case .CH: return "Switzerland"
		case .CN: return "China"
		case .DE: return "Germany"
		case .DK: return "Denmark"
		case .ES: return "Spain"
		case .FR: return "France"
		case .GB: return "United Kingdom"
		case .HR: return "Croatia"
		case .HU: return "Hungary"
		case .IL: return "Israel"
		case .IT: return "Italy"
		case .JP: return "Japan"
		case .KR: return "South Korea"
		case .LT: return "Lithuania"
		case .LV: return "Latvia"
		case .NL: return "Netherlands"
		case .PH: return "Philippines"
		case .PL: return "Poland"
		case .PT: return "Portugal"
		case .RO: return "Romania"
		case .RS: return "Serbia"
		case .RU: return "Russia"
		case .SE: return "Sweden"
		case .SG: return "Singapore"
		case .SI: return "Slovenia"
		case .SK: return "Slovakia"
		case .TJ: return "Tajikistan"
		case .TR: return "Turkey"
		case .UA: return "Ukraine"
		case .US: return "United States"
		case .VN: return "Vietnam"
		}
	}
}
