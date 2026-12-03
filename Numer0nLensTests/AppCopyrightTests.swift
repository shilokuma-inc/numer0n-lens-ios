//
//  AppCopyrightTests.swift
//  Numer0nLensTests
//

@testable import Numer0nLens
import XCTest

final class AppCopyrightTests: XCTestCase {
    func testAllRightsReservedStartsWithNotice() {
        XCTAssertEqual(AppCopyright.allRightsReserved, "© 2026 Takumi Muraishi. All rights reserved.")
    }

    /// アプリ内の著作権表示が、App Store の著作権表示（`AppStore/metadata/shared.json` の `copyright`）と同じであること。
    func testNoticeMatchesAppStoreMetadata() throws {
        // このファイルの場所からリポジトリの直下をたどる。ソースの無い環境（ビルド済みのテストだけを流すとき）では飛ばす。
        let metadataURL = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appendingPathComponent("AppStore/metadata/shared.json")
        try XCTSkipUnless(FileManager.default.fileExists(atPath: metadataURL.path), "shared.json が見つからない: \(metadataURL.path)")

        let object = try JSONSerialization.jsonObject(with: Data(contentsOf: metadataURL))
        let metadata = try XCTUnwrap(object as? [String: Any])
        XCTAssertEqual(metadata["copyright"] as? String, AppCopyright.notice)
    }
}
