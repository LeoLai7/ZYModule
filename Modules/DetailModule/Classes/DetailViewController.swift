//
//  DetailViewController.swift
//  DetailModule
//

import UIKit
import ZYCore
import CommonTools

public final class DetailViewController: BaseViewController {

    private var receivedData: String = ""
    public weak var delegate: DetailPageService?
    private var completion: ZYCallback?

    private let receivedLabel = UILabel()
    private let inputTextField = UITextField()
    private let callbackButton = UIButton(type: .system)

    public override func commonInit() {
        super.commonInit()
        
        zz_setTitle("详情")
        zz_setBackgroundColor(.blue)
        
        zz_addRightButton(image: UIImage(systemName: "bell")) {
            print("点击通知")
        }
        
        zz_addRightButton(title: "保存") {
            print("点击保存")
        }
        
        zz_backgroundColor = .systemBackground

        if let data = initParams["data"] as? String {
            receivedData = data
        }
        
        if let delegate = initParams["delegate"] as? DetailPageService {
            self.delegate = delegate
            print("[DetailVC] delegate 已设置")
        }
        
        if let completion = initParams["completion"] as? ZYCallback {
            self.completion = completion
            print("[DetailVC] completion 闭包已设置")
        }
    }

    public override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()

        // 此时 receivedData 已在 commonInit 中赋值，直接使用
        receivedLabel.text = "首页传来的数据：\(receivedData)"
    }

    private func setupUI() {
        // 接收数据标签
        receivedLabel.font = .systemFont(ofSize: 17)
        receivedLabel.textColor = .label
        receivedLabel.textAlignment = .center
        receivedLabel.numberOfLines = 0
        receivedLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(receivedLabel)

        // 输入框：用于输入要回传给首页的数据
        inputTextField.borderStyle = .roundedRect
        inputTextField.placeholder = "输入要回传给首页的数据"
        inputTextField.font = .systemFont(ofSize: 16)
        inputTextField.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(inputTextField)

        // 回调按钮
        callbackButton.setTitle("回调数据给首页", for: .normal)
        callbackButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .medium)
        callbackButton.backgroundColor = .systemBlue
        callbackButton.setTitleColor(.white, for: .normal)
        callbackButton.layer.cornerRadius = 8
        callbackButton.translatesAutoresizingMaskIntoConstraints = false
        callbackButton.addTarget(self, action: #selector(didTapCallback), for: .touchUpInside)
        view.addSubview(callbackButton)

        NSLayoutConstraint.activate([
            receivedLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            receivedLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            receivedLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),

            inputTextField.topAnchor.constraint(equalTo: receivedLabel.bottomAnchor, constant: 40),
            inputTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            inputTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            inputTextField.heightAnchor.constraint(equalToConstant: 44),

            callbackButton.topAnchor.constraint(equalTo: inputTextField.bottomAnchor, constant: 30),
            callbackButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            callbackButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            callbackButton.heightAnchor.constraint(equalToConstant: 48),
        ])
    }

    @objc private func didTapCallback() {
        let result = inputTextField.text ?? "（空数据）"
        delegate?.detailPageDidReturn(result: result)
        completion?.call(result)
        navigationController?.popViewController(animated: true)
    }
}
