//
//  MineViewController.swift
//  MineModule
//


import UIKit
import ZYCore
import CommonTools

public final class MineViewController: BaseViewController {

    private let nameLabel = UILabel()
    private let updateButton = UIButton(type: .system)

    public override func commonInit() {
        title = "我的"
        zz_backgroundColor = .systemBackground
    }

    public override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
        refreshUserName()
    }

    private func setupUI() {
        nameLabel.font = .systemFont(ofSize: 22, weight: .bold)
        nameLabel.textAlignment = .center
        nameLabel.translatesAutoresizingMaskIntoConstraints = false

        updateButton.setTitle("更新用户名", for: .normal)
        updateButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .medium)
        updateButton.backgroundColor = .systemBlue
        updateButton.setTitleColor(.white, for: .normal)
        updateButton.layer.cornerRadius = 8
        updateButton.translatesAutoresizingMaskIntoConstraints = false
        updateButton.addTarget(self, action: #selector(didTapUpdate), for: .touchUpInside)

        view.addSubview(nameLabel)
        view.addSubview(updateButton)

        NSLayoutConstraint.activate([
            nameLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 60),
            nameLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            nameLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),

            updateButton.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 40),
            updateButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            updateButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            updateButton.heightAnchor.constraint(equalToConstant: 48),
        ])
    }

    /// 演示：读取本模块自己注册的 MineService 数据。
    private func refreshUserName() {
        if let mineService = ZYServiceLocator.shared.resolve(MineService.self) {
            nameLabel.text = "昵称：\(mineService.userName)"
        }
    }

    @objc private func didTapUpdate() {
        if let mineService = ZYServiceLocator.shared.resolve(MineService.self) {
            let newName = "NewUser_\(Int.random(in: 1000...9999))"
            mineService.updateUserName(newName)
            refreshUserName()
        }
    }
}
