import UIKit
import Alamofire
import RevenueCat

// MARK: - Model
final class RevenueCatModel {
	// - Data
	let id: String
	let price: String
	let period: String
	let trial: Int
	let trialPeriod: String
	
	// - Lifecycle
	init(
		id: String,
		period: SubscriptionPeriod.Unit,
		price: String,
		trial: Int,
		trialPeriod: String
	) {
		self.id = id
		self.period = "\(period)"
		self.price = price
		self.trial = trial
		self.trialPeriod = trialPeriod
	}
}

final class RevenueCatManager {
	// - Static
	static let shared = RevenueCatManager()
	
	// - Purchases
	private lazy var purchases = Purchases.shared

	// - Package
	private var packages: [Package] = []
	
	// - Data
	private var models: [RevenueCatModel] = []
	private let id = "default"
	
	// - Actions
	var update: (() -> Void)?
	
	// - Lifecycle
	private init() {}
}

// MARK: - Setup
extension RevenueCatManager {
	func getCustomerInfo() {
		update(false)
		if !(NetworkReachabilityManager.default?.isReachable ?? false) {
			DispatchQueue.main.asyncAfter(deadline: .now() + 13.5) { [weak self] in
				self?.getCustomerInfo()
			}
			return
		}
		
		purchases.getCustomerInfo { [weak self] info, _ in
			guard let self else { return }
			
			self.update(info?.entitlements.active.isEmpty == false)
		}
	}
}

// MARK: - Public
extension RevenueCatManager {
	func getOfferings(_ completion: (([RevenueCatModel]) -> Void)?) {
		if !(NetworkReachabilityManager.default?.isReachable ?? false) {
			DispatchQueue.main.asyncAfter(deadline: .now() + 13.5) { [weak self] in
				self?.getOfferings(completion)
			}
			return
		}
		
		self.packages = []
		purchases.getOfferings { [weak self] offerings, error in
			guard let self else { return }
			
			self.packages = offerings?[id]?.availablePackages ?? []
			self.models = self.packages.map { package in
				RevenueCatModel(
					id: package.storeProduct.productIdentifier,
					period: package.storeProduct.subscriptionPeriod?.unit ?? .week,
					price: package.storeProduct.localizedPriceString,
					trial: package.storeProduct.introductoryDiscount?.subscriptionPeriod.value ?? 0,
					trialPeriod: "\(package.storeProduct.introductoryDiscount?.subscriptionPeriod.unit ?? .day)"
				)
			}
			completion?(self.models)
		}
	}
	
	func purchase(model: RevenueCatModel, _ completion: ((Bool) -> Void)?) {
		if !(NetworkReachabilityManager.default?.isReachable ?? false) {
			DispatchQueue.main.asyncAfter(deadline: .now() + 13.5) { [weak self] in
				self?.purchase(model: model, completion)
			}
			return
		}
		
		guard let package = packages.first(where: { $0.storeProduct.productIdentifier == model.id }) else {
			completion?(false)
			return
		}

		purchases.purchase(package: package) { [weak self] _, info, error, _ in
			guard let self else { return }
			
			let isPremium = info?.entitlements.all.contains(where: { $0.value.isActive }) ?? false
			self.update(isPremium)
			completion?(isPremium)
		}
	}
	
	func restore(_ completion: ((Bool) -> Void)?) {
		if !(NetworkReachabilityManager.default?.isReachable ?? false) {
			DispatchQueue.main.asyncAfter(deadline: .now() + 13.5) { [weak self] in
				self?.restore(completion)
			}
			return
		}
		
		purchases.restorePurchases { [weak self] info, error in
			guard let self else { return }
			
			let isPremium = info?.entitlements.all.contains(where: { $0.value.isActive }) ?? false
			self.update(isPremium)
			completion?(isPremium)
		}
	}
}

// MARK: - Update
private extension RevenueCatManager {
	func update(_ isPremium: Bool) {
		UserDefaultsManager.shared.isPremium = isPremium
		update?()
	}
}

// MARK: - Configure
extension RevenueCatManager {
	func configure() {
		Purchases.configure(withAPIKey: ConstantsManager.revenueCat)
	}
}
