import SwiftUI
import UIKit

struct StatusBarScrollDemo: View {
    var body: some View { AtlasStatusBarTables().navigationTitle("Status bar scrolling").navigationBarTitleDisplayMode(.inline) }
}
private struct AtlasStatusBarTables: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> AtlasStatusBarController { AtlasStatusBarController() }
    func updateUIViewController(_ controller: AtlasStatusBarController, context: Context) {}
}
private final class AtlasStatusBarController: UIViewController, UITableViewDataSource {
    private let left = UITableView(frame: .zero, style: .plain)
    private let right = UITableView(frame: .zero, style: .plain)
    private let target = UISegmentedControl(items: ["Left", "Right", "Both"])
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        let text = UILabel()
        text.text = "Tap the system status bar to scroll the enabled list to the top. On iPhone, if both lists opt in, neither receives the gesture."
        text.font = .preferredFont(forTextStyle: .subheadline)
        text.textColor = .secondaryLabel
        text.numberOfLines = 0
        text.adjustsFontForContentSizeCategory = true
        target.selectedSegmentIndex = 0
        target.accessibilityLabel = "List that responds to status bar taps"
        target.addAction(UIAction { [weak self] _ in self?.updateTarget() }, for: .valueChanged)
        let position = UIButton(configuration: .bordered(), primaryAction: UIAction(title: "Start halfway down") { [weak self] _ in self?.moveHalfway() })
        for table in [left, right] {
            table.dataSource = self
            table.rowHeight = 54
            table.register(UITableViewCell.self, forCellReuseIdentifier: "row")
        }
        left.accessibilityLabel = "Left list"; right.accessibilityLabel = "Right list"
        updateTarget()
        let tables = UIStackView(arrangedSubviews: [left, right])
        tables.distribution = .fillEqually; tables.spacing = 12
        let stack = UIStackView(arrangedSubviews: [text, target, position, tables])
        stack.axis = .vertical; stack.spacing = 16; stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
            stack.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
    private func updateTarget() {
        left.scrollsToTop = target.selectedSegmentIndex != 1
        right.scrollsToTop = target.selectedSegmentIndex != 0
    }
    private func moveHalfway() {
        for table in [left, right] { table.scrollToRow(at: IndexPath(row: 39, section: 0), at: .top, animated: false) }
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 80 }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "row", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = "\(tableView === left ? "Left" : "Right") · \(indexPath.row + 1)"
        content.textProperties.font = .preferredFont(forTextStyle: .body)
        cell.contentConfiguration = content
        cell.selectionStyle = .none
        return cell
    }
}
#Preview { NavigationStack { StatusBarScrollDemo() } }
