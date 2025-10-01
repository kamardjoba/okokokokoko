import UIKit

final class OnboardingCell: UICollectionViewCell {
	// - ID
	static let reuseID = "OnboardingCell"
	
	// - UI
	private lazy var imageIconView = {
		let view = UIImageView()
		view.contentMode = .scaleAspectFill
		return view
	}()
	private lazy var titleLabel = {
		let view = UILabel()
		view.numberOfLines = 0
		view.textAlignment = .center
		view.textColor = .white
		view.font = .bold(size: 26)
		return view
	}()
	private lazy var subtitleLabel = {
		let view = UILabel()
		view.numberOfLines = 0
		view.textAlignment = .center
		view.textColor = .mainSub
		view.font = .medium(size: 16)
		return view
	}()
	private lazy var bottomView = {
		let view = UIImageView(image: .init(named: "onb_bottom"))
		view.contentMode = .scaleAspectFill
		return view
	}()
	
	// - Data
	private var type: OnboardingType = .type0
	
	// - LifeCycle
	override init(frame: CGRect) {
		super.init(frame: frame)
		configure()
	}

	required init?(coder aDecoder: NSCoder) {
		super.init(coder: aDecoder)
		configure()
	}

	override func awakeFromNib() {
		super.awakeFromNib()
		configure()
	}
}

// MARK: - Set
extension OnboardingCell {
	func set(type: OnboardingType) {
		self.type = type
		imageIconView.image = type.image
		titleLabel.text = type.title
		subtitleLabel.text = type.subtitle
	}
}

// MARK: - Configure
private extension OnboardingCell {
	func configure() {
		addSubviews()
		makeConstraints()
	}
		
	func addSubviews() {
		contentView.addSubview(imageIconView)
		contentView.addSubview(bottomView)
		contentView.addSubview(titleLabel)
		contentView.addSubview(subtitleLabel)
	}
	
	func makeConstraints() {
		let width = UIScreen.main.bounds.width - (Size.isSmall ? 100 : 0)
		imageIconView.snp.makeConstraints {
			$0.centerX.equalToSuperview()
			$0.height.width.equalTo(width)
			$0.bottom.equalTo(bottomView.snp.top).offset(-54)
		}
		
		titleLabel.snp.makeConstraints {
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
			$0.height.equalTo(62)
		}
		
		subtitleLabel.snp.makeConstraints {
			$0.top.equalTo(titleLabel.snp.bottom).offset(8)
			$0.leading.equalTo(20)
			$0.trailing.equalTo(-20)
			$0.height.equalTo(38)
			$0.bottom.equalTo(safeAreaLayoutGuide.snp.bottom).offset(-135)
		}
		
		bottomView.snp.makeConstraints {
			$0.top.equalTo(titleLabel.snp.top).offset(-32)
			$0.leading.trailing.bottom.equalToSuperview()
		}
	}
}
