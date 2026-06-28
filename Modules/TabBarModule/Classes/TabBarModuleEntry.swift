//
//  TabBarModuleEntry.swift
//  TabBarModule
//
//  TabBar 模块的对外入口。负责把本模块"自注册"到全局路由表和服务注册器。
//  App 启动时调用一次 `TabBarModuleEntry.register()` 即可。
//

import ZYCore

public enum TabBarModuleEntry {

    /// 注册 TabBar 模块的所有对外能力。在 App 启动时调用。
    public static func register() {
        // 1. 注册页面路由 —— App 通过 `Router.viewController(for: ZYModuleRoute.tabbar)` 取主 TabBar
        ZYRouter.shared.register(ZYModuleRoute.tabbar) { params in
            return MainTabBarController()
        }

        // 2. 注册对外服务（提供 TabBar 控制器）
        ZYServiceLocator.shared.register(for: TabBarService.self) { TabBarServiceImp() }
    }
}