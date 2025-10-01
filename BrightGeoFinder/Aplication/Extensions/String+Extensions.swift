import Foundation

// MARK: - Localized
extension String {
	var localized: String {
		NSLocalizedString(self, comment: "\(self)_comment")
	}
}

// MARK: - Сщву
extension String {
	static func code() -> String {
		let symbols = "0123456789"
		var code = ""
		(0..<6).forEach { _ in
			if let random = symbols.randomElement() {
				code.append(random)
			}
		}
		return code
	}
}
