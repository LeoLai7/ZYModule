//
//  TabBarServiceImp.swift
//  TabBarModule
//
//  TabBarService 协议的具体实现。
//

import UIKit
import ZYCore

public final class TabBarServiceImp: TabBarService {

    public init() {}

    public func makeTabBarController() -> UIViewController {
        return MainTabBarController()
    }
}
