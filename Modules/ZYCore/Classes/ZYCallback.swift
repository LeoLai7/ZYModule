//
//  ZYCallback.swift
//  ZYCore
//
//  非泛型回调包装类，用于在路由参数中传递闭包。
//  使用 NSObject 基类确保跨模块类型识别正确。
//

import Foundation

public final class ZYCallback: NSObject {
    
    private let handler: (Any) -> Void
    
    public init(_ handler: @escaping (Any) -> Void) {
        self.handler = handler
    }
    
    public func call(_ value: Any) {
        handler(value)
    }
}