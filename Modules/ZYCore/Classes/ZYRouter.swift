//
//  ZYRouter.swift
//  ZYCore
//
//  基于 URL 的页面路由引擎。
//  任何模块都只通过约定好的 URL 字符串打开/获取其他模块的页面，
//  从而实现"跳转零耦合"——不需要 import 目标模块。
//

import UIKit

public final class ZYRouter {

    /// 单例。整个 App 共享一个路由表。
    public static let shared = ZYRouter()

    /// 路由处理器：接收参数，返回任意结果（通常是 UIViewController 或跳转结果）。
    public typealias Handler = ([String: Any]) -> Any?

    private var handlers: [String: Handler] = [:]
    private let lock = NSLock()

    private init() {}

    // MARK: - 注册

    /// 注册一个路由。模块启动时调用，把 URL 和处理器绑定。
    /// - Parameters:
    ///   - url: 路由地址，例如 `app://home/home`
    ///   - handler: 命中路由时执行的闭包
    public func register(_ url: String, handler: @escaping Handler) {
        let normalized = ZYRouter.normalize(url)
        lock.lock()
        handlers[normalized] = handler
        lock.unlock()
    }

    /// 注销路由
    public func unregister(_ url: String) {
        let normalized = ZYRouter.normalize(url)
        lock.lock()
        handlers.removeValue(forKey: normalized)
        lock.unlock()
    }

    // MARK: - 调用

    /// 跳转方式
    public enum NavigateMode {
        case push      // 通过导航控制器 push
        case present   // modal 弹出
        case auto      // 自动选择：有导航控制器就 push，否则 present
    }

    /// 直接跳转到指定路由的页面
    /// - Parameters:
    ///   - url: 路由地址
    ///   - params: 传递的参数
    ///   - mode: 跳转方式，默认 auto
    ///   - animated: 是否需要动画，默认 true
    ///   - completion: 跳转完成回调
    @discardableResult
    public func open(
        _ url: String,
        params: [String: Any] = [:],
        mode: NavigateMode = .auto,
        animated: Bool = true,
        completion: (() -> Void)? = nil
    ) -> Any? {
        guard let vc = viewController(for: url, params: params) else {
            assertionFailure("[ZYRouter] 无法获取目标控制器: \(url)")
            return nil
        }

        guard let topVC = currentTopViewController() else {
            assertionFailure("[ZYRouter] 无法获取当前控制器")
            return nil
        }

        switch mode {
        case .push:
            if let nav = topVC.navigationController {
                nav.pushViewController(vc, animated: animated)
                completion?()
            } else {
                topVC.present(vc, animated: animated, completion: completion)
            }

        case .present:
            let nav = UINavigationController(rootViewController: vc)
            topVC.present(nav, animated: animated, completion: completion)

        case .auto:
            if let nav = topVC.navigationController {
                nav.pushViewController(vc, animated: animated)
                completion?()
            } else {
                let nav = UINavigationController(rootViewController: vc)
                topVC.present(nav, animated: animated, completion: completion)
            }
        }

        return vc
    }

    /// 通过路由获取视图控制器
    /// - Parameters:
    ///   - url: 路由地址
    ///   - params: 传递的参数
    /// - Returns: 目标视图控制器
    public func viewController(for url: String, params: [String: Any] = [:]) -> UIViewController? {
        guard let handler = handler(for: url) else {
            assertionFailure("[ZYRouter] 未注册的路由: \(url)")
            return nil
        }
        var merged = queryParameters(from: url)
        merged.merge(params) { current, _ in current }
        return handler(merged) as? UIViewController
    }

    /// 获取当前最顶层的视图控制器
    private func currentTopViewController() -> UIViewController? {
        guard let window = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .flatMap({ $0.windows })
            .first(where: { $0.isKeyWindow }),
              var topVC = window.rootViewController else {
            return nil
        }

        while let presented = topVC.presentedViewController {
            topVC = presented
        }

        if let tabBar = topVC as? UITabBarController,
           let selectedVC = tabBar.selectedViewController {
            topVC = selectedVC
        }

        if let nav = topVC as? UINavigationController {
            topVC = nav.topViewController ?? nav
        }

        while let presented = topVC.presentedViewController {
            topVC = presented
        }

        return topVC
    }

    // MARK: - 内部工具

    private func handler(for url: String) -> Handler? {
        let normalized = ZYRouter.normalize(url)
        lock.lock()
        let h = handlers[normalized]
        lock.unlock()
        return h
    }

    /// 规范化 URL：去掉 query 部分，统一 scheme+host+path 作为匹配键。
    private static func normalize(_ url: String) -> String {
        guard let question = url.firstIndex(of: "?") else { return url }
        return String(url[..<question])
    }

    /// 从 URL 的 query string 中解析参数。
    private func queryParameters(from url: String) -> [String: Any] {
        guard let question = url.firstIndex(of: "?") else { return [:] }
        let query = String(url[url.index(after: question)...])
        var result: [String: Any] = [:]
        query.split(separator: "&").forEach { pair in
            let parts = pair.split(separator: "=", maxSplits: 1)
            guard parts.count == 2 else { return }
            let key = String(parts[0])
            let value = String(parts[1]).removingPercentEncoding ?? String(parts[1])
            result[key] = value
        }
        return result
    }
}


