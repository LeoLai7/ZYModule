//
//  HomeViewController.swift
//  HomeModule
//


import UIKit
import ZYCore
import CommonTools

public final class HomeViewController: BaseViewController {

    private let titleLabel = UILabel()
    private let dataLabel = UILabel()
    private let callbackLabel = UILabel()
    private let pushButton = UIButton(type: .system)
    private var userNameSubscriptionId: UUID?
    private var shoppingDataSubscriptionId: UUID?

    public override func commonInit() {
        title = "首页"
        zz_backgroundColor = .systemBackground
        
    }

    public override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()

        // 演示：首页通过协议读取"我的"模块的数据，跨模块通信且不耦合。
        // 这里只依赖 ZYCore 里的 MineService 协议，并没有 import MineModule。
        if let mineService = ZYServiceLocator.shared.resolve(MineService.self) {
            titleLabel.text = "首页（当前用户：\(mineService.userName)）"
        } else {
            titleLabel.text = "首页"
        }

        // 演示：调用本模块自己的服务拉取数据
        if let homeService = ZYServiceLocator.shared.resolve(HomeService.self) {
            homeService.fetchHomeData { [weak self] result in
                DispatchQueue.main.async {
                    self?.dataLabel.text = result
                }
            }
        }

        // 演示：订阅用户名变更事件（一对多通信）
        // 当 MineModule 更新用户名时，本模块会收到通知并更新 UI
        userNameSubscriptionId = ZYEventBus.shared.subscribe(ZYEventTopic.userNameDidChange) { [weak self] payload in
            if let newName = payload["newName"] as? String {
                self?.titleLabel.text = "首页（当前用户：\(newName)）"
                self?.callbackLabel.text = "收到事件通知：用户名已变更为 \(newName)"
            }
        }

        shoppingDataSubscriptionId = ZYEventBus.shared.subscribe(ZYEventTopic.shoppingDataDidTransmit) { [weak self] payload in
            if let result = payload["result"] as? String {
                self?.callbackLabel.text = "收到购物页数据：\(result)"
                print("首页收到了购物页的数据:\(result)")
            }
        }
    }

    deinit {
        if let id = userNameSubscriptionId {
            ZYEventBus.shared.unsubscribe(ZYEventTopic.userNameDidChange, id: id)
        }
        if let id = shoppingDataSubscriptionId {
            ZYEventBus.shared.unsubscribe(ZYEventTopic.shoppingDataDidTransmit, id: id)
        }
    }

    private func setupUI() {
        titleLabel.font = .systemFont(ofSize: 22, weight: .bold)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        dataLabel.font = .systemFont(ofSize: 15)
        dataLabel.textColor = .secondaryLabel
        dataLabel.text = "加载中..."
        dataLabel.textAlignment = .center
        dataLabel.numberOfLines = 0
        dataLabel.translatesAutoresizingMaskIntoConstraints = false

        pushButton.setTitle("跳转到详情页", for: .normal)
        pushButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .medium)
        pushButton.backgroundColor = .systemBlue
        pushButton.setTitleColor(.white, for: .normal)
        pushButton.layer.cornerRadius = 8
        pushButton.translatesAutoresizingMaskIntoConstraints = false
        pushButton.addTarget(self, action: #selector(didTapPush), for: .touchUpInside)

        callbackLabel.font = .systemFont(ofSize: 16)
        callbackLabel.textColor = .systemGreen
        callbackLabel.textAlignment = .center
        callbackLabel.numberOfLines = 0
        callbackLabel.text = ""
        callbackLabel.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(titleLabel)
        view.addSubview(dataLabel)
        view.addSubview(pushButton)
        view.addSubview(callbackLabel)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),

            dataLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
            dataLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            dataLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),

            pushButton.topAnchor.constraint(equalTo: dataLabel.bottomAnchor, constant: 30),
            pushButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            pushButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            pushButton.heightAnchor.constraint(equalToConstant: 48),

            callbackLabel.topAnchor.constraint(equalTo: pushButton.bottomAnchor, constant: 30),
            callbackLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            callbackLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
        ])
    }

    @objc private func didTapPush() {
        if let detailVC = ZYRouter.shared.viewController(
            for: ZYModuleRoute.detail,
            params: [
                "data": "你好，我是首页传来的数据！",
                "delegate": self,
                "completion": ZYCallback { [weak self] value in
                    if let result = value as? String {
                        DispatchQueue.main.async {
                            self?.callbackLabel.text = "详情页回传的数据（闭包）：\(result)"
                        }
                    }
                }
            ]
        ) {
            navigationController?.pushViewController(detailVC, animated: true)
        }
    }
}

// MARK: - DetailPageDelegate

extension HomeViewController: DetailPageService {

    public func detailPageDidReturn(result: String) {
        DispatchQueue.main.async { [weak self] in
            self?.callbackLabel.text = "详情页回传的数据：\(result)"
        }
    }
}


