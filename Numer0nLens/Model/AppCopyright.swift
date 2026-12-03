//
//  AppCopyright.swift
//  Numer0nLens
//

import Foundation

/// このアプリの著作権表示。スタート画面の下と、ライセンスの画面の先頭に出す。
enum AppCopyright {
    /// 著作権表示。App Store の著作権表示（`AppStore/metadata/shared.json` の `copyright`）と同じにする。
    static let notice = "© 2026 Takumi Muraishi"
    /// 権利をすべて留保することまで書いた表示。決まった言い回しなので訳さない。
    static let allRightsReserved = "\(notice). All rights reserved."
}
