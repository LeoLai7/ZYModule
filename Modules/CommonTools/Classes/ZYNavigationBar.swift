//
//  ZZNavigationBar.swift
//  CommonTools
//
//  自定义导航栏组件，支持背景色/图、返回按钮、标题、右侧功能按钮，使用 SnapKit 布局。
//

import UIKit
import SnapKit

public class ZZNavigationBar: UIView {

    // MARK: - Subviews

    private let backgroundImageView = UIImageView()
    private let backButton = UIButton(type: .custom)
    private let titleLabel = UILabel()
    private let rightButtonsStackView = UIStackView()

    // MARK: - Public Properties

    public var title: String? {
        didSet { titleLabel.text = title }
    }

    public var titleColor: UIColor = ZZTheme.textPrimary {
        didSet { titleLabel.textColor = titleColor }
    }

    public var titleFont: UIFont = ZZTheme.titleFont {
        didSet { titleLabel.font = titleFont }
    }

    public var zz_backgroundColor: UIColor = .systemBackground {
        didSet { backgroundImageView.backgroundColor = zz_backgroundColor }
    }

    public var backgroundImage: UIImage? {
        didSet { backgroundImageView.image = backgroundImage }
    }

    public var backButtonImage: UIImage? {
        didSet { backButton.setImage(backButtonImage, for: .normal) }
    }

    public var backButtonAction: (() -> Void)?

    // MARK: - Init

    public override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
        setupConstraints()
        setupDefaults()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupViews()
        setupConstraints()
        setupDefaults()
    }

    // MARK: - Setup

    private func setupViews() {
        backgroundImageView.contentMode = .scaleAspectFill
        backgroundImageView.clipsToBounds = true
        addSubview(backgroundImageView)

        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        addSubview(backButton)

        titleLabel.textAlignment = .center
        addSubview(titleLabel)

        rightButtonsStackView.axis = .horizontal
        rightButtonsStackView.spacing = 8
        addSubview(rightButtonsStackView)
    }

    private func setupConstraints() {
        backgroundImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }

        backButton.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(8)
            make.centerY.equalToSuperview().offset(ZZScreen.statusBarHeight / 2)
            make.width.height.equalTo(44)
        }

        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.centerY.equalToSuperview().offset(ZZScreen.statusBarHeight / 2)
            make.left.greaterThanOrEqualTo(backButton.snp.right).offset(16)
            make.right.lessThanOrEqualTo(rightButtonsStackView.snp.left).offset(-16)
        }

        rightButtonsStackView.snp.makeConstraints { make in
            make.right.equalToSuperview().offset(-16)
            make.centerY.equalToSuperview().offset(ZZScreen.statusBarHeight / 2)
            make.height.equalTo(44)
        }
    }

    private func setupDefaults() {
        backgroundImageView.backgroundColor = backgroundColor

        let backImage = UIImage(systemName: "chevron.left")?
            .withTintColor(ZZTheme.textPrimary, renderingMode: .alwaysOriginal)
        backButtonImage = backImage
        backButton.tintColor = ZZTheme.textPrimary

        titleLabel.font = titleFont
        titleLabel.textColor = titleColor
    }

    // MARK: - Actions

    @objc private func backButtonTapped() {
        backButtonAction?()
    }

    // MARK: - Public Methods

    public func addRightButton(image: UIImage?, action: @escaping () -> Void) -> UIButton {
        let button = UIButton(type: .custom)
        button.setImage(image, for: .normal)
        button.tintColor = ZZTheme.textPrimary
        button.addTarget(self, action: #selector(rightButtonTapped(_:)), for: .touchUpInside)

        let wrapperView = UIView()
        wrapperView.addSubview(button)
        wrapperView.snp.makeConstraints { make in
            make.width.height.equalTo(44)
        }
        button.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }

        wrapperView.zz_action = action
        rightButtonsStackView.addArrangedSubview(wrapperView)
        return button
    }

    public func addRightButton(title: String, action: @escaping () -> Void) -> UIButton {
        let button = UIButton(type: .custom)
        button.setTitle(title, for: .normal)
        button.setTitleColor(ZZTheme.textPrimary, for: .normal)
        button.titleLabel?.font = ZZTheme.buttonFont
        button.addTarget(self, action: #selector(rightButtonTapped(_:)), for: .touchUpInside)

        let wrapperView = UIView()
        wrapperView.addSubview(button)
        wrapperView.snp.makeConstraints { make in
            make.width.height.equalTo(44)
        }
        button.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }

        wrapperView.zz_action = action
        rightButtonsStackView.addArrangedSubview(wrapperView)
        return button
    }

    public func removeAllRightButtons() {
        rightButtonsStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
    }

    @objc private func rightButtonTapped(_ sender: UIButton) {
        if let wrapperView = sender.superview as? UIView {
            wrapperView.zz_action?()
        }
    }
}

private var zz_actionKey: UInt8 = 0

private extension UIView {
    var zz_action: (() -> Void)? {
        get { objc_getAssociatedObject(self, &zz_actionKey) as? () -> Void }
        set { objc_setAssociatedObject(self, &zz_actionKey, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC) }
    }
}
