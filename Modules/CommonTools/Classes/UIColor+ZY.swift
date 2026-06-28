//
//  UIColor+ZZ.swift
//  CommonTools
//
//  常用 UIColor 扩展：16 进制初始化、随机色。
//

import UIKit

public extension UIColor {

    /// 用 16 进制整数与透明度创建颜色。
    /// 例：UIColor(hex: 0x007AFF)、UIColor(hex: 0x007AFF, alpha: 0.5)。
    convenience init(hex: UInt32, alpha: CGFloat = 1.0) {
        let r = CGFloat((hex & 0xFF0000) >> 16) / 255.0
        let g = CGFloat((hex & 0x00FF00) >> 8)  / 255.0
        let b = CGFloat( hex & 0x0000FF       ) / 255.0
        self.init(red: r, green: g, blue: b, alpha: alpha)
    }

    /// 用 16 进制字符串创建颜色，支持 "#RRGGBB" / "RRGGBB" / "#RRGGBBAA"。
    convenience init?(hexString: String) {
        var s = hexString.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        if s.hasPrefix("#") { s.removeFirst() }
        guard s.count == 6 || s.count == 8 else { return nil }

        var hex: UInt64 = 0
        guard Scanner(string: s).scanHexInt64(&hex) else { return nil }

        let r, g, b, a: CGFloat
        if s.count == 8 {
            r = CGFloat((hex & 0xFF000000) >> 24) / 255.0
            g = CGFloat((hex & 0x00FF0000) >> 16) / 255.0
            b = CGFloat((hex & 0x0000FF00) >> 8)  / 255.0
            a = CGFloat( hex & 0x000000FF       ) / 255.0
        } else {
            r = CGFloat((hex & 0xFF0000) >> 16) / 255.0
            g = CGFloat((hex & 0x00FF00) >> 8)  / 255.0
            b = CGFloat( hex & 0x0000FF       ) / 255.0
            a = 1.0
        }
        self.init(red: r, green: g, blue: b, alpha: a)
    }

    /// 随机色（调试占位常用）。
    static var zz_random: UIColor {
        UIColor(red:   .random(in: 0...1),
                green: .random(in: 0...1),
                blue:  .random(in: 0...1),
                alpha: 1)
    }
}
