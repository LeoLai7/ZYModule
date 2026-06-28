//
//  ZYServiceLocator.swift
//  ZYCore
//
//  协议→实现 的服务注册器（服务定位器模式）。
//  跨模块取数据/调服务时，模块只依赖 ZYCore 中的"协议定义"，
//  不需要依赖（import）提供实现的目标模块，从而实现"通信解耦"。
//
//  懒加载设计：register 时存储工厂闭包，首次 resolve 时才创建实例并缓存。
//

import Foundation

public final class ZYServiceLocator {

    public static let shared = ZYServiceLocator()

    private typealias Factory = () -> Any

    private var factories: [String: Factory] = [:]
    private var cachedServices: [String: Any] = [:]
    private let lock = NSLock()

    private init() {}

    // MARK: - 注册

    public func register<T>(_ service: T, for type: T.Type) {
        let key = String(describing: type)
        lock.lock()
        factories[key] = { service }
        cachedServices[key] = service
        lock.unlock()
    }

    public func register<T>(for type: T.Type, factory: @escaping () -> T) {
        let key = String(describing: type)
        lock.lock()
        factories[key] = factory
        cachedServices[key] = nil
        lock.unlock()
    }

    public func unregister<T>(_ type: T.Type) {
        let key = String(describing: type)
        lock.lock()
        factories.removeValue(forKey: key)
        cachedServices.removeValue(forKey: key)
        lock.unlock()
    }

    // MARK: - 解析

    public func resolve<T>(_ type: T.Type) -> T? {
        let key = String(describing: type)
        lock.lock()
        if let cached = cachedServices[key] as? T {
            lock.unlock()
            return cached
        }
        guard let factory = factories[key] else {
            lock.unlock()
            return nil
        }
        let service = factory()
        cachedServices[key] = service
        lock.unlock()
        return service as? T
    }

    public func contains<T>(_ type: T.Type) -> Bool {
        let key = String(describing: type)
        lock.lock()
        let exists = factories[key] != nil
        lock.unlock()
        return exists
    }

    public func isInstantiated<T>(_ type: T.Type) -> Bool {
        let key = String(describing: type)
        lock.lock()
        let instantiated = cachedServices[key] != nil
        lock.unlock()
        return instantiated
    }
}