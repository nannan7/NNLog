//
//  NNLogTests.swift
//  NNLogTests
//
//  NNLog の公開 API が文字列補間と NSLog 互換の引数で呼び出せることを確認する。
//  NNLogAlways が文字列補間した値の % を書式として解釈せずに呼び出せることを確認する。
//

import XCTest
import NNLog

final class NNLogTests: XCTestCase {
    func testLogWithoutArguments() {
        NNLog("message")
    }

    func testLogWithStringInterpolation() {
        let indexPath = IndexPath(item: 2, section: 1)

        NNLog("tap -> \(indexPath)")
    }

    func testInterpolatedPercentSignIsTreatedAsText() {
        let progress = "50%@complete"

        NNLog("progress: \(progress)")
    }

    func testLogWithNSLogCompatibleArguments() {
        NNLog("string=%@ integer=%ld decimal=%.1f", "value", 42, 1.5)
    }

    func testAlwaysLogWithoutArguments() {
        NNLogAlways("message")
    }

    func testAlwaysLogInterpolatedPercentSignIsTreatedAsText() {
        let progress = "50%@complete %ld %s"

        NNLogAlways("progress: \(progress)")
    }
}
