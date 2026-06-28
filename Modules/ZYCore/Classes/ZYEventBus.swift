//
//  ZYEventBus.swift
//  ZYCore
//
//  事件总线（发布-订阅模式）。用于一对多的跨模块通信。
//  发布者不知道订阅者是谁，订阅者也不需要知道发布者，
//  所有模块只依赖 ZYCore，实现完全解耦。
//

import Foundation

public final class ZYEventBus {

    public static let shared = ZYEventBus()

    public typealias Handler = ([String: Any]) -> Void

    private struct Subscription {
        let id: UUID
        let handler: Handler
    }

    private var subscriptions: [String: [Subscription]] = [:]
    private let lock = NSLock()

    private init() {}

    // MARK: - 订阅

    /// 订阅指定 topic 的事件。
    /// - Parameters:
    ///   - topic: 事件主题，如 `event://user/logout`
    ///   - onMainThread: 是否在主线程执行回调，默认为 true
    ///   - handler: 事件触发时执行的闭包
    /// - Returns: 订阅 ID，用于取消订阅
    @discardableResult
    public func subscribe(_ topic: String, onMainThread: Bool = true, handler: @escaping Handler) -> UUID {
        let id = UUID()
        let wrappedHandler: Handler = { payload in
            if onMainThread {
                DispatchQueue.main.async {
                    handler(payload)
                }
            } else {
                handler(payload)
            }
        }
        let subscription = Subscription(id: id, handler: wrappedHandler)
        lock.lock()
        if subscriptions[topic] == nil {
            subscriptions[topic] = []
        }
        subscriptions[topic]?.append(subscription)
        lock.unlock()
        return id
    }

    // MARK: - 取消订阅

    /// 取消指定 topic 的指定订阅。
    /// - Parameters:
    ///   - topic: 事件主题
    ///   - id: 订阅时返回的 ID
    public func unsubscribe(_ topic: String, id: UUID) {
        lock.lock()
        subscriptions[topic]?.removeAll { $0.id == id }
        lock.unlock()
    }

    /// 取消某个订阅者在指定 topic 上的所有订阅。
    /// - Parameter topic: 事件主题
    public func unsubscribeAll(_ topic: String) {
        lock.lock()
        subscriptions[topic] = nil
        lock.unlock()
    }

    /// 取消某个订阅者的所有订阅。
    public func unsubscribeAll() {
        lock.lock()
        subscriptions.removeAll()
        lock.unlock()
    }

    // MARK: - 发布

    /// 发布一个事件，所有订阅者都会收到通知。
    /// - Parameters:
    ///   - topic: 事件主题
    ///   - payload: 事件携带的数据，可为空
    public func publish(_ topic: String, payload: [String: Any] = [:]) {
        lock.lock()
        let handlers = subscriptions[topic]?.map { $0.handler } ?? []
        lock.unlock()
        handlers.forEach { $0(payload) }
    }

    // MARK: - 查询

    /// 获取指定 topic 的订阅数量。
    public func subscriberCount(for topic: String) -> Int {
        lock.lock()
        let count = subscriptions[topic]?.count ?? 0
        lock.unlock()
        return count
    }

    /// 是否有指定 topic 的订阅者。
    public func hasSubscribers(for topic: String) -> Bool {
        return subscriberCount(for: topic) > 0
    }
}

