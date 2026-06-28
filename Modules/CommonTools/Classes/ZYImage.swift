//
//  ZZImage.swift
//  CommonTools
//
//  从「组件自己的 bundle」加载图片。
//
//  背景：用 use_frameworks! 后，每个 pod 组件的资源会被打进各自的 bundle
//  （位于 main bundle 内）。直接 UIImage(named:) 只会去主 bundle 找，找不到
//  组件里的图片。这里统一封装：传入「图片名 + 所属类」，即可定位到该类所在
//  组件的资源 bundle 并取图，业务模块调用一行即可。
//

import UIKit

public enum ZZImage {

    /// 加载「某个类所在组件 bundle」里的图片。
    ///
    /// - Parameters:
    ///   - name: 图片名（Assets.xcassets 里的图片集名称）。
    ///   - owner: 该组件里的任意一个类，用来定位它所在的 bundle。
    ///            推荐传 `self`（在实例方法里）或 `HomeViewController.self`（在类方法里）。
    /// - Returns: 找到的图片；找不到返回 nil。
    public static func named(_ name: String, in owner: AnyClass) -> UIImage? {
        let bundle = Bundle(for: owner)
        // 组件资源 bundle 名字默认与 pod 名一致，位于 main bundle 中
        // （CocoaPods 会把 Assets/Assets.xcassets 编译成 <PodName>.bundle）。
        guard
            let podBundleURL = bundle.url(forResource: podName(of: owner), withExtension: "bundle")
                ?? bundle.resourceURL?.appendingPathComponent("\(podName(of: owner)).bundle"),
            let podBundle = Bundle(url: podBundleURL)
        else {
            // 退化：直接在类所在 bundle 找（部分组件可能没单独打 resource bundle）
            return UIImage(named: name, in: bundle, compatibleWith: nil)
        }
        return UIImage(named: name, in: podBundle, compatibleWith: nil)
    }

    /// 懒加载占位图（用于图片位还没资源时调试布局）。
    public static func placeholder(size: CGSize,
                                   color: UIColor = ZZTheme.primary,
                                   text: String? = nil) -> UIImage {
        let format = UIGraphicsImageRendererFormat()
        format.scale = UIScreen.main.scale
        let renderer = UIGraphicsImageRenderer(size: size, format: format)
        return renderer.image { ctx in
            color.setFill()
            ctx.fill(CGRect(origin: .zero, size: size))
            if let text = text {
                let attr: [NSAttributedString.Key: Any] = [
                    .font: UIFont.systemFont(ofSize: min(size.width, size.height) * 0.3, weight: .bold),
                    .foregroundColor: UIColor.white
                ]
                let str = text as NSString
                let s = str.size(withAttributes: attr)
                str.draw(at: CGPoint(x: (size.width - s.width) / 2,
                                     y: (size.height - s.height) / 2),
                         withAttributes: attr)
            }
        }
    }

    // MARK: - Private

    /// 用 mangled/模块名 推断 pod 名：取模块名首段（不含内嵌类型）。
    private static func podName(of owner: AnyClass) -> String {
        let module = String(reflecting: owner) // "HomeModule.HomeViewController"
        return module.split(separator: ".").first.map(String.init) ?? ""
    }
}
