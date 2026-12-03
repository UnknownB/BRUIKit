//
//  BRWebView.swift
//  BRUIKit
//
//  Created by BR on 2025/10/7.
//


import UIKit
import WebKit
import BRFoundation


/// BRWebView 繼承自 WKWebView 提供 Adapter 組建封裝，預設建立好基本使用配置，並且提供客製化接口，大幅降低 WKWebView 使用門檻
///
/// ``` swift
///
/// // 建立 webView，並且設定黑名單 link
/// let webView = BRWebView(appName: "appName")
///     .br.addBlacklistedURL("*/blackURL")
///
///
/// // 監聽載入連結
/// webView.adapter.onDidFinish = { [weak self] url in
///     guard let self, let url else { return }
///     #BRLog(.ui, .debug, "[WebView] Finish URL: \(url)")
/// }
///
/// // 綁定按鈕狀態
/// BRTask.bind(to: webView.adapter.$canGoBack, on: self) { owner, canGoBack in
///     owner.goBackButton.isEnabled = canGoBack
///     owner.goBackButton.alpha = canGoBack ? 1 : 0
/// }
///
/// // 返回功能實作
/// @objc private func onGoBackTapped() {
///     #BRLog(.ui, .info, #function)
///     webView.goBack()
/// }
///
/// ```
///
/// - Warning: iOS 14.3 開始，WKWebView 在網頁呼叫 `getUserMedia` 時，若 App 未宣告 `NSCameraUsageDescription` / `NSMicrophoneUsageDescription`，將被 TCC 直接終止進程，而不會進行 `WKUIDelegate` 詢問。因此不受信任的頁面建議改用 `SFSafariViewController` 開啟。
///
/// - Note: webView.br.blockMediaCapture() 提供阻擋 `getUserMedia` 詢問處理，但是以 `srcdoc` 建立的子 frame 可能取得未覆寫的 realm，無法完全阻擋。
@available(iOS 13.0, *)
open class BRWebView: WKWebView {
    
    
    private(set) public var adapter: BRWebViewAdapter!
    
    
    // MARK: - Init
    
    
    public init(configuration: WKWebViewConfiguration = WKWebViewConfiguration(), appName: String? = nil) {
        configuration.applicationNameForUserAgent = appName
        super.init(frame: .zero, configuration: configuration)
        self.adapter = BRWebViewAdapter(webView: self)
    }
    
    
    public required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    // MARK: - Loading
    
    
    @discardableResult
    open func load(url: URL) -> WKNavigation? {
        self.load(URLRequest(url: url))
    }
    
    
}

