import UIKit

extension UIImage {
	func sized(targetSize: CGSize) -> UIImage? {
		let widthRatio = targetSize.width / size.width
		let heightRatio = targetSize.height / size.height
		let new = CGSize(width: size.width * (widthRatio > heightRatio ? heightRatio : widthRatio),
						 height: size.height * (widthRatio > heightRatio ? heightRatio : widthRatio))
		UIGraphicsBeginImageContextWithOptions(new, false, 0.0)
		draw(in: CGRect(origin: .zero, size: new))
		let content = UIGraphicsGetImageFromCurrentImageContext()
		return content
	}
}
