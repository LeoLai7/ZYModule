//
//  DetailServiceImp.swift
//  DetailModule
//
//  DetailService 协议的具体实现。注册到 ServiceLocator 后，
//  其他模块即可通过协议调用，而不需要 import 本模块。
//

import ZYCore

public final class DetailServiceImp: DetailService {

    public var displayName: String {
        return "详情"
    }

    public init() {}
}
