//
//  ZZLog.swift
//  CommonTools
//
//  统一日志输出：仅 Debug 打印、自动带文件名/行号/时间戳，便于过滤定位。
//

import Foundation

public enum ZZLog {

    /// Debug 日志（Release 不会编译进去，零开销）。
    public static func d(_ message: @autoclosure () -> Any,
                         file: String = #file,
                         function: String = #function,
                         line: Int = #line) {
        #if DEBUG
        print("💬 [\(timestamp)] \(tag(file)):\(line) \(function) → \(message())")
        #endif
    }

    /// 错误日志（始终输出）。
    public static func e(_ message: @autoclosure () -> Any,
                         file: String = #file,
                         function: String = #function,
                         line: Int = #line) {
        print("❌ [\(timestamp)] \(tag(file)):\(line) \(function) → \(message())")
    }

    // MARK: - Private

    private static func timestamp() -> String {
        let f = DateFormatter()
        f.dateFormat = "HH:mm:ss.SSS"
        return f.string(from: Date())
    }

    private static func tag(_ file: String) -> String {
        (file as NSString).lastPathComponent
    }
}
