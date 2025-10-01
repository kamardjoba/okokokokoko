import UIKit

final class OnboardingDataSource: NSObject {
	// - CollectionView
	private unowned var collectionView: UICollectionView
	
	// - Data
	private let types = OnboardingType.allCases
	
	// - Lifecycle
	init(collectionView: UICollectionView) {
		self.collectionView = collectionView
		super.init()
		configure()
	}
}

// MARK: - Scroll
extension OnboardingDataSource {
	func scroll(_ completion: (() -> Void)?) {
		let indexPath = collectionView.indexPathsForVisibleItems.first
		guard var indexPath, indexPath.item < (types.count - 1) else {
			completion?()
			return
		}
		indexPath.item += 1
		collectionView.scrollToItem(at: indexPath, at: .right, animated: false)
	}
}

// MARK: - UICollectionViewDataSource
extension OnboardingDataSource: UICollectionViewDataSource {
	func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
		types.count
	}
	
	func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
		let cell = collectionView.dequeueReusableCell(withReuseIdentifier: OnboardingCell.reuseID, for: indexPath) as? OnboardingCell ?? OnboardingCell()
		cell.set(type: types[indexPath.row])
		return cell
	}
}

// MARK: - Layout
private extension OnboardingDataSource {
	func configureLayout() {
		let layout = UICollectionViewFlowLayout()
		layout.scrollDirection = .horizontal
		layout.sectionInset = .zero
		layout.minimumInteritemSpacing = 0
		layout.minimumLineSpacing = 0
		layout.invalidateLayout()
		layout.itemSize = .init(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
		collectionView.collectionViewLayout = layout
	}
}

// MARK: - Reload
extension OnboardingDataSource {
	func reloadData() {
		collectionView.reloadData()
	}
}

// MARK: - Register
private extension OnboardingDataSource {
	func registerCells() {
		collectionView.register(OnboardingCell.self, forCellWithReuseIdentifier: OnboardingCell.reuseID)
	}
}

// MARK: - Configure
private extension OnboardingDataSource {
	func configure() {
		collectionView.dataSource = self
		registerCells()
		configureLayout()
	}
}
