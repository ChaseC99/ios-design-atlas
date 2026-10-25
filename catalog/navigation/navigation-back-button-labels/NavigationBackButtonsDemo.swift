import SwiftUI
import UIKit

struct NavigationBackButtonsDemo: View {
    var body: some View { AtlasBackButtonNavigation().ignoresSafeArea() }
}
private struct AtlasBackButtonNavigation: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        UINavigationController(rootViewController: AtlasBackButtonRoot())
    }
    func updateUIViewController(_ controller: UINavigationController, context: Context) {}
}
private final class AtlasBackButtonRoot: UIViewController {
    private let mode = UISegmentedControl(items: ["Default", "Generic", "Minimal"])
    private let customTitle = UISwitch()
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Library"
        view.backgroundColor = .systemGroupedBackground
        navigationItem.largeTitleDisplayMode = .always
        navigationController?.navigationBar.prefersLargeTitles = true
        let heading = UILabel()
        heading.text = "A label for the way back"
        heading.font = .preferredFont(forTextStyle: .title2)
        heading.adjustsFontForContentSizeCategory = true
        heading.numberOfLines = 0
        let explanation = UILabel()
        explanation.text = "Choose how the next screen labels its back button. The system may shorten the title when space is limited."
        explanation.font = .preferredFont(forTextStyle: .body)
        explanation.textColor = .secondaryLabel
        explanation.adjustsFontForContentSizeCategory = true
        explanation.numberOfLines = 0
        mode.selectedSegmentIndex = 0
        mode.accessibilityLabel = "Back button display mode"
        let label = UILabel()
        label.text = "Custom back title: Reading"
        label.font = .preferredFont(forTextStyle: .body)
        label.adjustsFontForContentSizeCategory = true
        label.numberOfLines = 0
        customTitle.accessibilityLabel = "Use custom back title"
        let row = UIStackView(arrangedSubviews: [label, customTitle])
        row.spacing = 12
        let open = UIButton(configuration: .filled(), primaryAction: UIAction(title: "Open a book") { [weak self] _ in self?.openBook() })
        open.accessibilityIdentifier = "capture-open"
        let stack = UIStackView(arrangedSubviews: [heading, explanation, mode, row, open])
        stack.axis = .vertical
        stack.spacing = 24
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 28),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor)
        ])
    }
    private func openBook() {
        navigationItem.backButtonDisplayMode = [.default, .generic, .minimal][mode.selectedSegmentIndex]
        navigationItem.backButtonTitle = customTitle.isOn ? "Reading" : nil
        let detail = UIHostingController(rootView: BackButtonBookDetail())
        detail.title = "A quieter day"
        detail.navigationItem.largeTitleDisplayMode = .never
        navigationController?.pushViewController(detail, animated: true)
    }
}
private struct BackButtonBookDetail: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Image(systemName: "book.closed.fill").font(.system(size: 64)).foregroundStyle(.teal)
                Text("Chapter one").font(.title.bold())
                Text("The road curved toward the water. Beyond the harbor, the afternoon had nowhere else to be.")
                    .font(.title3).lineSpacing(6)
                Text("The back button above belongs to UINavigationController. Its label is configured on the preceding screen.")
                    .foregroundStyle(.secondary)
            }.padding(28)
        }.accessibilityIdentifier("capture-ready")
    }
}
#Preview { NavigationBackButtonsDemo() }
