//
//  UIView+ZZ.swift
//  CommonTools
//
//  常用视图扩展：圆角/边框/阴影、快速开启自动布局。
//

import UIKit

public extension UIView {

    /// 快速设置圆角。
    @discardableResult
    func zz_cornerRadius(_ radius: CGFloat) -> Self {
        layer.cornerRadius = radius
        layer.masksToBounds = radius > 0
        return self
    }

    /// 快速设置边框。
    @discardableResult
    func zz_border(width: CGFloat, color: UIColor) -> Self {
        layer.borderWidth = width
        layer.borderColor = color.cgColor
        return self
    }

    /// 一行开启自动布局（替代 translatesAutoresizingMaskIntoConstraints = false）。
    func zz_forAutoLayout() {
        translatesAutoresizingMaskIntoConstraints = false
    }
}
