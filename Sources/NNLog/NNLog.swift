//
//  NNLog.swift
//  NNLog
//

import Foundation

/// Writes an `NSLog`-compatible message when the `DEBUG` compilation condition is defined.
///
/// When `DEBUG` is not defined, this function does not write a log. Expressions passed as
/// arguments are still evaluated by the caller.
///
/// - Parameters:
///   - format: An `NSLog`-compatible format string.
///   - args: Values referenced by the format specifiers in `format`.
public func NNLog(_ format: String, _ args: CVarArg...) {
#if DEBUG
    withVaList(args) { NSLogv(format, $0) }
#endif
}
