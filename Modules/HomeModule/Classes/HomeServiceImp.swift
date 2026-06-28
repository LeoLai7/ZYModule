//
//  HomeServiceImp.swift
//  HomeModule
//
//  HomeService 协议的具体实现。注册到 ServiceLocator 后，
//  其他模块即可通过协议调用，而不需要 import 本模块。
//

import ZYCore

public final class HomeServiceImp: HomeService {

    public var displayName: String {
        return "首页"
    }

    public init() {}

    public func fetchHomeData(completion: @escaping (String) -> Void) {
        // 模拟异步网络请求
        DispatchQueue.global().asyncAfter(deadline: .now() + 0.3) {
            let data = "首页推荐数据已加载 ✅（来自 HomeModule）"
            DispatchQueue.main.async {
                completion(data)
            }
        }
    }
}
