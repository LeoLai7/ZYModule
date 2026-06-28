//
//  AppDelegate.swift
//  ZYModule
//
//  Created by LeoLai on 2026/6/25.
//

import UIKit
import ZYCore
import HomeModule
import MineModule
import DetailModule
import TabBarModule
import ShoppingModule

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        registerModules()
        return true
    }

    /// 注册所有业务模块。
    /// 各模块通过 `XXXModuleEntry.register()` 自行注册路由和服务，
    /// 注册时只保存工厂闭包，实际对象在首次使用时才创建（懒加载）。
    private func registerModules() {
        HomeModuleEntry.register()
        MineModuleEntry.register()
        DetailModuleEntry.register()
        ShoppingModuleEntry.register()
        TabBarModuleEntry.register()
    }

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
    }
}