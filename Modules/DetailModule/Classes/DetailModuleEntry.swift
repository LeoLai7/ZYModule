//
//  DetailModuleEntry.swift
//  DetailModule
//
//  详情模块的对外入口。负责把本模块"自注册"到全局路由表和服务注册器。
//  App 启动时调用一次 `DetailModuleEntry.register()` 即可，
//  其他模块从此完全通过路由/协议与本模块交互。
//

import ZYCore

public enum DetailModuleEntry {

    /// 注册详情模块的所有对外能力。在 App 启动时调用。
    public static func register() {
        // 1. 注册页面路由 —— 别人通过 `Router.open(ZYModuleRoute.detail)` 即可拿到详情页 VC
        //    路由 params 通过 initParams 传入，在 VC 的 commonInit 中即可直接使用。
        ZYRouter.shared.register(ZYModuleRoute.detail) { params in
            let vc = DetailViewController()
            vc.initParams = params
            return vc
        }

        // 2. 注册对外服务 —— 别人通过协议取用，无需 import 本模块
        ZYServiceLocator.shared.register(for: DetailService.self) { DetailServiceImp() }
    }
}