import UIKit

final class Size {
	static var isSmall: Bool {
		let size = UIScreen.main.bounds.size
		let height = Int(size.height)
		let width = Int(size.width)
		return height <= 667 || (height == 736 && width == 414)
	}
}
