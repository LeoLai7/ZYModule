//
//  ShoppingServiceImp.swift
//  ShoppingModule
//
//  ShoppingService 协议的具体实现。注册到 ServiceLocator 后，
//  其他模块即可通过协议调用，而不需要 import 本模块。
//  购物模块内部需要向其它模块传递的数据（提供的能力）全部在此实现回调
//
import ZYCore

public final class ShoppingServiceImp: ShoppingService {

    public var displayName: String {
        return "购物"
    }

    public func dataTransmit(result: String) {
        ZYEventBus.shared.publish(ZYEventTopic.shoppingDataDidTransmit, payload: ["result": result])
    }
    
}
