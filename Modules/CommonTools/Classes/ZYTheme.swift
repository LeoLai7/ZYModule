//
//  ZZTheme.swift
//  CommonTools
//
//  统一主题色与字号，集中管理 App 视觉风格，便于全局调整。
//

import UIKit

public enum ZZTheme {

    // MARK: - 主题色

    /// App 主色（蓝）。
    public static var primary: UIColor    { UIColor(hex: 0x007AFF) }
    /// App 强调色（橙）。
    public static var accent: UIColor     { UIColor(hex: 0xFF9500) }
    /// App 成功色（绿）。
    public static var success: UIColor    { UIColor(hex: 0x34C759) }
    /// App 警告色（橙红）。
    public static var warning: UIColor    { UIColor(hex: 0xFF3B30) }

    // MARK: - 中性色

    public static var background: UIColor { UIColor.systemBackground }
    public static var secondaryBackground: UIColor { UIColor.secondarySystemBackground }

    /// 主文本色。
    public static var textPrimary: UIColor   { .label }
    /// 次要文本色。
    public static var textSecondary: UIColor { .secondaryLabel }

    // MARK: - 字号

    /// 大标题。
    public static var titleFont: UIFont { .systemFont(ofSize: 22, weight: .bold) }
    /// 正文。
    public static var bodyFont: UIFont  { .systemFont(ofSize: 15) }
    /// 辅助说明。
    public static var captionFont: UIFont { .systemFont(ofSize: 13) }
    /// 按钮文字。
    public static var buttonFont: UIFont { .systemFont(ofSize: 17, weight: .medium) }
}
