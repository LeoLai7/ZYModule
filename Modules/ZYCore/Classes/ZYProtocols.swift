//
//  ZYProtocols.swift
//  ZYCore
//
//  跨模块通信的服务协议定义。所有模块都依赖 ZYCore，
//  因此都能看到这些协议；但协议的**实现**由各自模块提供并注册。
//
//  其他模块调用时只依赖协议（不 import 实现模块）：
//      let name = ZYZYServiceLocator.shared.resolve(HomeService.self)?.displayName
//

import UIKit

// MARK: - 首页模块对外提供的服务

public protocol HomeService: AnyObject {
    /// 首页展示名称
    var displayName: String { get }
    /// 模拟一个跨模块的业务方法
    func fetchHomeData(completion: @escaping (String) -> Void)
}

// MARK: - 我的模块对外提供的服务

public protocol MineService: AnyObject {
    /// 当前用户昵称
    var userName: String { get }
    /// 更新昵称
    func updateUserName(_ name: String)
}

// MARK: - 详情模块对外提供的服务

/// 详情页数据回调协议。调用方实现此协议，即可接收详情页的回传数据。
public protocol DetailPageService: AnyObject {
    /// 详情页将处理结果回调给调用方
    /// - Parameter result: 详情页回传的数据
    func detailPageDidReturn(result: String)
}

public protocol DetailService: AnyObject {
    /// 详情页展示名称
    var displayName: String { get }
}

// MARK: - TabBar 模块对外提供的服务

public protocol TabBarService: AnyObject {
    /// 获取主 TabBar 控制器
    func makeTabBarController() -> UIViewController
}

// MARK: - Shopping 模块对外提供的服务

public protocol ShoppingService: AnyObject {
   
    /// 测试数据传递
    func dataTransmit(result: String)
}
