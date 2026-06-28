//
//  MineModuleEntry.swift
//  MineModule
//
//  我的模块的对外入口。负责把本模块"自注册"到全局路由表和服务注册器。
//  App 启动时调用一次 `MineModuleEntry.register()` 即可。
//

import ZYCore

public enum MineModuleEntry {

    /// 注册我的模块的所有对外能力。在 App 启动时调用。
    public static func register() {
        // 1. 注册页面路由 —— 别人通过 `Router.open(ZYModuleRoute.mine)` 即可拿到"我的"VC
        ZYRouter.shared.register(ZYModuleRoute.mine) { params in
            let vc = MineViewController()
            vc.initParams = params
            return vc
        }

        // 2. 注册对外服务 —— 别人通过协议取用，无需 import 本模块
        ZYServiceLocator.shared.register(for: MineService.self) { MineServiceImp() }
    }
}