import UIKit

extension UIFont {
	static func regular(size: CGFloat) -> UIFont {
		UIFont(name: "SofiaSans-Regular", size: size) ?? .systemFont(ofSize: size)
	}
	
	static func thin(size: CGFloat) -> UIFont {
		UIFont(name: "SofiaSans-Regular_Thin", size: size) ?? .systemFont(ofSize: size)
	}
	
	static func extraLight(size: CGFloat) -> UIFont {
		UIFont(name: "SofiaSans-Regular_ExtraLight", size: size) ?? .systemFont(ofSize: size)
	}
	
	static func light(size: CGFloat) -> UIFont {
		UIFont(name: "SofiaSans-Regular_Light", size: size) ?? .systemFont(ofSize: size)
	}
	
	static func medium(size: CGFloat) -> UIFont {
		UIFont(name: "SofiaSans-Regular_Medium", size: size) ?? .systemFont(ofSize: size)
	}
	
	static func semiBold(size: CGFloat) -> UIFont {
		UIFont(name: "SofiaSans-Regular_SemiBold", size: size) ?? .systemFont(ofSize: size)
	}
	
	static func bold(size: CGFloat) -> UIFont {
		UIFont(name: "SofiaSans-Regular_Bold", size: size) ?? .systemFont(ofSize: size)
	}
	
	static func extraBold(size: CGFloat) -> UIFont {
		UIFont(name: "SofiaSans-Regular_ExtraBold", size: size) ?? .systemFont(ofSize: size)
	}
	
	static func black(size: CGFloat) -> UIFont {
		UIFont(name: "SofiaSans-Regular_Black", size: size) ?? .systemFont(ofSize: size)
	}
}
