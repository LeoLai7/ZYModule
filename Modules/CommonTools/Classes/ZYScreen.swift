//
//  ZZScreen.swift
//  CommonTools
//
//  屏幕尺寸适配常量，全局通用。
//

import UIKit

public enum ZZScreen {
    /// 主屏幕 bounds。
    public static var bounds: CGRect { UIScreen.main.bounds }
    /// 屏幕宽度（pt）。
    public static var width: CGFloat { bounds.width }
    /// 屏幕高度（pt）。
    public static var height: CGFloat { bounds.height }
    /// 状态栏高度（含安全区域，兼容刘海屏）。
    public static var statusBarHeight: CGFloat {
        let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow })
        return window?.windowScene?.statusBarManager?.statusBarFrame.height ?? 20
    }
    /// 底部安全区域高度（Home Indicator）。
    public static var safeAreaBottom: CGFloat {
        let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow })
        return window?.safeAreaInsets.bottom ?? 0
    }
    /// 以 iPhone 6（375pt）为基准的等比缩放系数，常用于按设计稿等比布局。
    public static let scale: CGFloat = width / 375.0
}
