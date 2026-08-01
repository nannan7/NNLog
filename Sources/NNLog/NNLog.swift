//
//  NNLog.swift
//  NNLog
//

import Foundation

/// Writes a message when the `DEBUG` compilation condition is defined.
///
/// Use this overload for plain strings and Swift string interpolation.
/// Percent signs in the resulting message are treated as text rather than format specifiers.
///
/// - Parameter message: The message to write.
public func NNLog(_ message: String) {
#if DEBUG
    NSLog("%@", message)
#endif
}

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
