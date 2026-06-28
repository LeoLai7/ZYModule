//
//  ShoppingViewController.swift
//  ShoppingModule
//
//  Created by LeoLai on 2026/6/27.
//

import UIKit
import ZYCore
import CommonTools

class ShoppingViewController: BaseViewController {
    
    private var userNameSubscriptionId: UUID?

    override func viewDidLoad() {
        super.viewDidLoad()
        
        let button = UIButton(type: .system)
        button.setTitle("测试传值", for: .normal)
        button.addTarget(self, action: #selector(testTransmit), for: .touchUpInside)
        view.addSubview(button)
        button.snp.makeConstraints { make in
            make.centerY.centerX.equalToSuperview()
        }
    }
    
    override func commonInit() {
        super.commonInit()
        // 演示：订阅用户名变更事件（一对多通信）
        // 当 MineModule 更新用户名时，本模块会收到通知并更新 UI
        userNameSubscriptionId = ZYEventBus.shared.subscribe(ZYEventTopic.userNameDidChange) { [weak self] payload in
            if let newName = payload["newName"] as? String {
                print("购物页收到一对多消息：（当前用户：\(newName)）")
            }
        }
    }
    
    deinit {
        // 取消事件订阅，避免内存泄漏
        if let id = userNameSubscriptionId {
            ZYEventBus.shared.unsubscribe(ZYEventTopic.userNameDidChange, id: id)
        }
    }
    
    @objc func testTransmit() {
        if let service = ZYServiceLocator.shared.resolve(ShoppingService.self) {
            let value = "我是购物页传过来的数据\(Int.random(in: 1000...9999))"
            service.dataTransmit(result: value)
        }
        
    }

}
