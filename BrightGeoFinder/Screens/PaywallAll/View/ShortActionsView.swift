import UIKit

final class ShortActionsView: UIView {
	private lazy var stackView = {
		let view = UIStackView()
		view.spacing = 30
		view.axis = .horizontal
		view.alignment = .center
		view.distribution = .fill
		return view
	}()
	
	var terms: (() -> Void)?
	var restore: (() -> Void)?
	var privacy: (() -> Void)?

	init() {
		super.init(frame: .zero)
		configure()
	}
	
	override init(frame: CGRect) {
		super.init(frame: frame)
		configure()
	}
	
	required init?(coder: NSCoder) {
		super.init(coder: coder)
		configure()
	}
}
	
private extension ShortActionsView {
	func configure() {
		addSubviews()
		makeConstraints()
	}
	
	func addSubviews() {
		ActionsItem.allCases.filter { $0 != .skip }.forEach { type in
			let button = UIButton()
			button.setTitle(type.title, for: .normal)
			button.setTitle(type.title, for: .highlighted)
			button.setTitleColor(.mainSub.withAlphaComponent(0.75), for: .normal)
			button.setTitleColor(.mainSub.withAlphaComponent(0.75), for: .highlighted)
			button.titleLabel?.font = .medium(size: 14)
			let action = UIAction(handler: { [weak self] _ in
				guard let self else { return }
				switch type {
				case .terms: self.terms?()
				case .restore: self.restore?()
				case .privacy: self.privacy?()
				case .skip: break
				}
			})
			button.addAction(action, for: .touchUpInside)
			stackView.addArrangedSubview(button)
		}
		
		stackView.sizeToFit()
		addSubview(stackView)
	}
	
	func makeConstraints() {
		stackView.snp.makeConstraints {
			$0.top.bottom.equalToSuperview()
			$0.leading.greaterThanOrEqualTo(20).priority(999)
			$0.trailing.lessThanOrEqualTo(-20).priority(999)
		}
	}
}
