//
//  ShoppingModuleEntry.swift
//  ShoppingModule
//

import ZYCore

public enum ShoppingModuleEntry {

    /// 注册模块的所有对外能力。在 App 启动时调用。
    public static func register() {
        // 1. 注册页面路由 —— 别人通过 `Router.open(ZYModuleRoute.shopping)` 即可拿到 VC
        ZYRouter.shared.register(ZYModuleRoute.shopping) { params in
            let vc = ShoppingViewController()
            vc.initParams = params
            return vc
        }

        // 2. 注册对外服务 —— 别人通过协议取用，无需 import 本模块
        ZYServiceLocator.shared.register(for: ShoppingService.self) { ShoppingServiceImp() }
    }
}