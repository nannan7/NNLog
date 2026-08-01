//
//  NNLogTests.swift
//  NNLogTests
//
//  NNLog の公開 API が NSLog 互換の引数で呼び出せることを確認する。
//

import XCTest
import NNLog

final class NNLogTests: XCTestCase {
    func testLogWithoutArguments() {
        NNLog("message")
    }

    func testLogWithNSLogCompatibleArguments() {
        NNLog("string=%@ integer=%ld decimal=%.1f", "value", 42, 1.5)
    }
}
