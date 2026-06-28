//
//  ZYModuleRoute.swift
//  ZYCore
//
//  路由地址常量集中定义。这是模块之间的"字符串契约"：
//  所有模块都引用 ZYCore，从而共享同一套路由地址和事件主题，
//  但彼此之间不需要相互依赖。
//


import Foundation

public enum ZYModuleRoute {

    // MARK: - 首页模块
    /// 首页主页面
    public static let home = "app://home/home"
    
    // MARK: - 购物模块
    /// 购物主页面
    public static let shopping = "app://shoping/shopping"

    // MARK: - 我的模块
    /// 我的页面
    public static let mine = "app://mine/mine"

    // MARK: - 详情模块
    /// 详情页面
    public static let detail = "app://detail/detail"

    // MARK: - TabBar 模块
    /// 主 TabBar 容器
    public static let tabbar = "app://tabbar/main"
}

/// 一对多通信事件主题定义
public enum ZYEventTopic {

    // MARK: - 用户相关事件
    /// 用户登录成功
    public static let userDidLogin = "event://user/login"
    /// 用户登出
    public static let userDidLogout = "event://user/logout"
    /// 用户名变更
    public static let userNameDidChange = "event://user/name_change"
    /// 用户头像变更
    public static let userAvatarDidChange = "event://user/avatar_change"

    // MARK: - 主题相关事件
    /// 主题切换
    public static let themeDidChange = "event://theme/change"

    // MARK: - 网络相关事件
    /// 网络状态变更
    public static let networkStatusDidChange = "event://network/status_change"

    // MARK: - 首页相关事件
    /// 首页数据刷新
    public static let homeDataDidRefresh = "event://home/data_refresh"

    // MARK: - 购物相关事件
    /// 购物页数据传递
    public static let shoppingDataDidTransmit = "event://shopping/data_transmit"
}
