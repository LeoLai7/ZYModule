//
//  HomeModuleEntry.swift
//  HomeModule
//
//  首页模块的对外入口。负责把本模块"自注册"到全局路由表和服务注册器。
//  App 启动时调用一次 `HomeModuleEntry.register()` 即可，
//  其他模块从此完全通过路由/协议与本模块交互。
//

import ZYCore

public enum HomeModuleEntry {

    /// 注册首页模块的所有对外能力。在 App 启动时调用。
    public static func register() {
        // 1. 注册页面路由 —— 别人通过 `Router.open(ZYModuleRoute.home)` 即可拿到首页 VC
        ZYRouter.shared.register(ZYModuleRoute.home) { params in
            let vc = HomeViewController()
            vc.initParams = params
            return vc
        }

        // 2. 注册对外服务 —— 别人通过协议取用，无需 import 本模块
        ZYServiceLocator.shared.register(for: HomeService.self) { HomeServiceImp() }
    }
}