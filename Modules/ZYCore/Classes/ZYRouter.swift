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

    /// 打开某个路由，可携带参数。
    @discardableResult
    public func open(_ url: String, params: [String: Any] = [:]) -> Any? {
        guard let handler = handler(for: url) else {
            assertionFailure("[ZYRouter] 未注册的路由: \(url)")
            return nil
        }
        // 合并 URL query 参数与显式传入参数，显式参数优先
        var merged = queryParameters(from: url)
        merged.merge(params) { current, _ in current }
        return handler(merged)
    }

    /// 便捷方法：通过路由取一个视图控制器（用于容器装配，如 TabBar）。
    /// params里面可以放一些需要传递的参数，或者回调的类型，代理或者闭包都可以
    /// e.g
    /*params: [
        "data": "你好，我是首页传来的数据！",
        "delegate": self,
        "callback": ZYCallback { [weak self] value in
        }
    ]*/
    public func viewController(for url: String, params: [String: Any] = [:]) -> UIViewController? {
        return open(url, params: params) as? UIViewController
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
