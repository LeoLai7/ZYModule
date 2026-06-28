//
//  MainTabBarController.swift
//  TabBarModule
//
//  主 TabBar 容器。
//  它完全不知道"首页/我的"模块的存在，也不 import 它们，
//  只通过 ZYCore 的路由 URL 取出各模块的页面控制器，从而实现彻底解耦。
//

import UIKit
import ZYCore

public final class MainTabBarController: UITabBarController {

    public override func viewDidLoad() {
        super.viewDidLoad()
        setupTabBarStyle()
        viewControllers = buildChildViewControllers()
    }

    private func setupTabBarStyle() {
        tabBar.tintColor = .systemBlue
        tabBar.unselectedItemTintColor = .systemGray
        tabBar.backgroundColor = .white
        tabBar.layer.shadowColor = UIColor.black.cgColor
        tabBar.layer.shadowOpacity = 0.08
        tabBar.layer.shadowOffset = CGSize(width: 0, height: -2)
        tabBar.layer.shadowRadius = 8

        let appearance = UITabBarItemAppearance()
        appearance.normal.iconColor = .systemGray
        appearance.normal.titleTextAttributes = [
            .foregroundColor: UIColor.systemGray,
            .font: UIFont.systemFont(ofSize: 12, weight: .medium)
        ]
        appearance.selected.iconColor = .systemBlue
        appearance.selected.titleTextAttributes = [
            .foregroundColor: UIColor.systemBlue,
            .font: UIFont.systemFont(ofSize: 12, weight: .semibold)
        ]
        let itemAppearance = UITabBarAppearance()
        itemAppearance.stackedLayoutAppearance = appearance
        tabBar.standardAppearance = itemAppearance
        if #available(iOS 15.0, *) {
            tabBar.scrollEdgeAppearance = itemAppearance
        }
    }

    private func buildChildViewControllers() -> [UIViewController] {
        let tabs: [(route: String, title: String, normalIcon: String, selectedIcon: String)] = [
            (ZYModuleRoute.home, "首页", "home_normal", "home_selected"),
            (ZYModuleRoute.shopping, "购物", "shop_normal", "shop_selected"),
            (ZYModuleRoute.mine, "我的", "mine_normal", "mine_selected"),
        ]

        return tabs.map { tab in
            guard let vc = ZYRouter.shared.viewController(for: tab.route) else {
                assertionFailure("[TabBar] 无法通过路由获取页面: \(tab.route)")
                return UIViewController()
            }

            let frameworkBundle = Bundle(for: MainTabBarController.self)
            guard let resourceBundlePath = frameworkBundle.path(forResource: "TabBarModule", ofType: "bundle"),
                  let resourceBundle = Bundle(path: resourceBundlePath) else {
                assertionFailure("[TabBar] 无法加载资源 bundle")
                return UINavigationController(rootViewController: vc)
            }
            let normalImage = UIImage(named: tab.normalIcon, in: resourceBundle, compatibleWith: nil)?.withRenderingMode(.alwaysOriginal)
            let selectedImage = UIImage(named: tab.selectedIcon, in: resourceBundle, compatibleWith: nil)?.withRenderingMode(.alwaysOriginal)

            vc.tabBarItem = UITabBarItem(
                title: tab.title,
                image: normalImage,
                selectedImage: selectedImage
            )
            return UINavigationController(rootViewController: vc)
        }
    }
}
