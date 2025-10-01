import UIKit

final class CountriesViewController: UITableViewController {
	// - ID
	private let id = "CountryCell"
	
	// - Actions
	var completion: ((CountryModel) -> Void)?
	
	// - Lifecycle
	override func viewDidLoad() {
		super.viewDidLoad()
		view.backgroundColor = UIColor.mainBG
		register()
	}
}

// MARK: - Lifecycle
extension CountriesViewController {
	override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
		CountryModel.allCases.count
	}
	
	override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
		let cell = tableView.dequeueReusableCell(withIdentifier: id, for: indexPath)
		let country = CountryModel.allCases[indexPath.row]
		cell.textLabel?.textColor = .white
		cell.imageView?.image = country.image?.sized(targetSize: CGSize(width: 24, height: 24))
		cell.imageView?.contentMode = .scaleAspectFit
		cell.contentView.backgroundColor = .mainBG
		cell.selectionStyle = .none
		cell.backgroundColor = .mainBG
		cell.textLabel?.font = .medium(size: 15)
		cell.textLabel?.text = "\(country.code)"
		return cell
	}

	override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
		completion?(CountryModel.allCases[indexPath.row])
		navigationController?.popViewController(animated: false)
	}
}

// MARK: - Register
private extension CountriesViewController {
	func register() {
		tableView.register(UITableViewCell.self, forCellReuseIdentifier: id)
	}
}
