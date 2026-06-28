//
//  MineServiceImp.swift
//  MineModule
//
//  MineService 协议的具体实现。注册到 ServiceLocator 后，
//  其他模块（如首页）即可通过协议调用，而不需要 import 本模块。
//
//

import ZYCore

public final class MineServiceImp: MineService {

    private var storedUserName: String

    public var userName: String {
        return storedUserName
    }

    public init(userName: String = "LeoLai") {
        storedUserName = userName
    }

    public func updateUserName(_ name: String) {
        let oldName = storedUserName
        storedUserName = name
        #if DEBUG
        print("[MineServiceImp] 用户名已更新为：\(name)")
        #endif
        ZYEventBus.shared.publish(ZYEventTopic.userNameDidChange, payload: [
            "oldName": oldName,
            "newName": name
        ])
    }
}
