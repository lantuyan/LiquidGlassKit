import UIKit
import LiquidGlassKit

final class DemoViewController: UIViewController {

    enum Mode { case native, custom }

    private let mode: Mode

    init(mode: Mode = .custom) {
        self.mode = mode
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black

        setupBackground()
        setupComponents()
    }

    // MARK: - Background

    private func setupBackground() {
        let gradient = CAGradientLayer()
        gradient.colors = [
            UIColor.systemPink.cgColor,
            UIColor.systemOrange.cgColor,
            UIColor.systemYellow.cgColor,
            UIColor.systemTeal.cgColor,
            UIColor.systemIndigo.cgColor,
            UIColor.systemPurple.cgColor
        ]
        gradient.startPoint = CGPoint(x: 0, y: 0)
        gradient.endPoint = CGPoint(x: 1, y: 1)
        gradient.frame = UIScreen.main.bounds
        view.layer.insertSublayer(gradient, at: 0)

        // Add color stripes so refraction is visible
        let stripeContainer = UIView(frame: view.bounds)
        stripeContainer.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        stripeContainer.isUserInteractionEnabled = false
        let stripeColors: [UIColor] = [.systemRed, .systemOrange, .systemYellow, .systemGreen,
                                       .systemTeal, .systemBlue, .systemPurple, .systemPink, .white, .black]
        let stripeHeight: CGFloat = 24
        var y: CGFloat = 0
        var idx = 0
        while y < view.bounds.height {
            let s = UIView(frame: CGRect(x: 0, y: y, width: view.bounds.width, height: stripeHeight))
            s.backgroundColor = stripeColors[idx % stripeColors.count].withAlphaComponent(0.55)
            s.autoresizingMask = [.flexibleWidth]
            stripeContainer.addSubview(s)
            y += stripeHeight
            idx += 1
        }
        view.addSubview(stripeContainer)
    }

    // MARK: - Components

    private func setupComponents() {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 28
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            stack.widthAnchor.constraint(equalToConstant: 320)
        ])

        // Title showing which mode
        let titleLabel = UILabel()
        titleLabel.text = mode == .native ? "Mode: Native (iOS 26 if available)" : "Mode: LiquidGlassKit Custom"
        titleLabel.textColor = .white
        titleLabel.font = .systemFont(ofSize: 14, weight: .bold)
        titleLabel.textAlignment = .center
        stack.addArrangedSubview(titleLabel)

        // 1) Glass effect view (rectangular card)
        let glassCard = makeGlassCard()
        stack.addArrangedSubview(glassCard)
        NSLayoutConstraint.activate([
            glassCard.widthAnchor.constraint(equalToConstant: 280),
            glassCard.heightAnchor.constraint(equalToConstant: 120)
        ])

        // 2) Pill-shaped glass
        let pill = makePill()
        stack.addArrangedSubview(pill)
        NSLayoutConstraint.activate([
            pill.widthAnchor.constraint(equalToConstant: 220),
            pill.heightAnchor.constraint(equalToConstant: 52)
        ])

        // 3) Switch (off + on)
        let switchRow = UIStackView()
        switchRow.axis = .horizontal
        switchRow.spacing = 24
        switchRow.alignment = .center
        let sOff = LiquidGlassSwitch.make(isNative: mode == .native)
        sOff.isOn = false
        let sOn = LiquidGlassSwitch.make(isNative: mode == .native)
        sOn.isOn = true
        switchRow.addArrangedSubview(sOff)
        switchRow.addArrangedSubview(sOn)
        stack.addArrangedSubview(switchRow)

        // 4) Slider
        let slider = LiquidGlassSlider.make(isNative: mode == .native)
        slider.value = 0.4
        slider.translatesAutoresizingMaskIntoConstraints = false
        stack.addArrangedSubview(slider)
        slider.widthAnchor.constraint(equalToConstant: 260).isActive = true
    }

    private func makeGlassCard() -> UIView {
        let container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false

        let effect = LiquidGlassEffect(style: .regular, isNative: mode == .native)
        let v = VisualEffectView(effect: effect)
        v.translatesAutoresizingMaskIntoConstraints = false
        v.layer.cornerRadius = 28
        v.layer.cornerCurve = .continuous
        v.clipsToBounds = true
        container.addSubview(v)
        NSLayoutConstraint.activate([
            v.topAnchor.constraint(equalTo: container.topAnchor),
            v.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            v.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            v.trailingAnchor.constraint(equalTo: container.trailingAnchor)
        ])

        let label = UILabel()
        label.text = "Liquid Glass"
        label.textColor = .white
        label.font = .systemFont(ofSize: 22, weight: .semibold)
        label.translatesAutoresizingMaskIntoConstraints = false
        v.contentView.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: v.contentView.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: v.contentView.centerYAnchor)
        ])

        return container
    }

    private func makePill() -> UIView {
        let container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false

        let effect = LiquidGlassEffect(style: .regular, isNative: mode == .native)
        let v = VisualEffectView(effect: effect)
        v.translatesAutoresizingMaskIntoConstraints = false
        v.layer.cornerRadius = 26
        v.layer.cornerCurve = .continuous
        v.clipsToBounds = true
        container.addSubview(v)
        NSLayoutConstraint.activate([
            v.topAnchor.constraint(equalTo: container.topAnchor),
            v.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            v.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            v.trailingAnchor.constraint(equalTo: container.trailingAnchor)
        ])

        let label = UILabel()
        label.text = "Pill Button"
        label.textColor = .white
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        v.contentView.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: v.contentView.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: v.contentView.centerYAnchor)
        ])

        return container
    }
}
