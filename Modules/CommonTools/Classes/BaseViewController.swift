//
//  BaseViewController.swift
//  CommonTools
//
//  各业务模块 VC 的统一基类，提供通用能力（统一背景色、导航栏等）。
//  业务 VC 不强制继承，但推荐继承以保持风格一致。
//

import UIKit
import SnapKit

open class BaseViewController: UIViewController {

    open var zz_backgroundColor: UIColor? {
        didSet {
            if isViewLoaded {
                view.backgroundColor = zz_backgroundColor
            }
        }
    }

    private lazy var zz_navigationBar: ZZNavigationBar = {
        let bar = ZZNavigationBar()
        bar.titleColor = .white
        navigationController?.setNavigationBarHidden(true, animated: false)
        view.addSubview(bar)
        bar.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(ZZScreen.statusBarHeight + 44)
        }
        bar.backButtonAction = { [weak self] in
            self?.navigationController?.popViewController(animated: true)
        }
        return bar
    }()

    private var hasCustomNavBar = false

    /// 路由传入的初始参数。
    /// 在 init 阶段赋值，子类可在 commonInit / viewDidLoad 中直接使用，保证数据已就位。
    public var initParams: [String: Any] = [:]

    public override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
    }

    public required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    /// 便于子类覆写的统一初始化入口。
    /// 在 viewDidLoad 中调用，此时 initParams 已赋值完毕。
    /// 子类覆写此方法来读取 initParams 中的数据并完成初始配置。
    open func commonInit() {}

    open override func viewDidLoad() {
        super.viewDidLoad()
        // 统一初始化入口：子类在这里根据 initParams 做初始配置
        commonInit()

        if zz_backgroundColor == nil {
            view.backgroundColor = .systemBackground
        }

        // 启用侧滑返回手势
        setupSwipeBackGesture()

        #if DEBUG
        print("[\(type(of: self))] viewDidLoad")
        #endif
    }

    open override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        // 确保侧滑手势在非根控制器时可用
        if let nc = navigationController, nc.viewControllers.first != self {
            nc.interactivePopGestureRecognizer?.isEnabled = true
        }
    }

    open override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        // 禁用侧滑手势避免在根控制器时误触发
        if let nc = navigationController, nc.viewControllers.first == self {
            nc.interactivePopGestureRecognizer?.isEnabled = false
        }
    }

    private func setupSwipeBackGesture() {
        guard let nc = navigationController else { return }
        nc.interactivePopGestureRecognizer?.delegate = self
        // 根控制器时禁用，避免手势触发导致界面卡死
        if nc.viewControllers.first == self {
            nc.interactivePopGestureRecognizer?.isEnabled = false
        }
    }

    // MARK: - Navigation Bar Methods

    open func zz_setTitle(_ title: String?) {
        hasCustomNavBar = true
        zz_navigationBar.title = title
    }

    open func zz_setTitleColor(_ color: UIColor) {
        hasCustomNavBar = true
        zz_navigationBar.titleColor = color
    }

    open func zz_setTitleFont(_ font: UIFont) {
        hasCustomNavBar = true
        zz_navigationBar.titleFont = font
    }

    open func zz_setBackgroundColor(_ color: UIColor) {
        hasCustomNavBar = true
        zz_navigationBar.zz_backgroundColor = color
    }

    open func zz_setBackgroundImage(_ image: UIImage?) {
        hasCustomNavBar = true
        zz_navigationBar.backgroundImage = image
    }

    open func zz_setBackButtonImage(_ image: UIImage?) {
        hasCustomNavBar = true
        zz_navigationBar.backButtonImage = image
    }

    open func zz_addRightButton(image: UIImage?, action: @escaping () -> Void) -> UIButton {
        hasCustomNavBar = true
        return zz_navigationBar.addRightButton(image: image, action: action)
    }

    open func zz_addRightButton(title: String, action: @escaping () -> Void) -> UIButton {
        hasCustomNavBar = true
        return zz_navigationBar.addRightButton(title: title, action: action)
    }

    open func zz_removeAllRightButtons() {
        zz_navigationBar.removeAllRightButtons()
    }
}

// MARK: - UIGestureRecognizerDelegate

extension BaseViewController: UIGestureRecognizerDelegate {

    /// 允许侧滑返回手势在非根控制器时触发
    public func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        if let nc = navigationController {
            return nc.viewControllers.count > 1
        }
        return false
    }
}
