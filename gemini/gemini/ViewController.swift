//
//  ViewController.swift
//  gemini
//
//  Created by incruit on 12/11/25.
//

import Cocoa
import WebKit

class ViewController: NSViewController {

    var webView: WKWebView!
    private let homeUrl = URL(string: "https://gemini.google.com/app")!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.


        let configuration = WKWebViewConfiguration()
        webView = WKWebView(frame: .zero, configuration: configuration)
        webView.translatesAutoresizingMaskIntoConstraints = false
        webView.navigationDelegate = self
        webView.uiDelegate = self
        view.addSubview(webView)
        // topAnchor only available in version 10.11
        [webView.topAnchor.constraint(equalTo: view.topAnchor),
         webView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
         webView.leftAnchor.constraint(equalTo: view.leftAnchor),
         webView.rightAnchor.constraint(equalTo: view.rightAnchor)].forEach  {
            anchor in
            anchor.isActive = true
        }  // end forEach
        
        loadHomePage()
        NotificationCenter.default.addObserver(self, selector: #selector(handleReload), name: .goHomeNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(handleHome), name: .reloadNotification, object: nil)
    }

    override var representedObject: Any? {
        didSet {
        // Update the view, if already loaded.
        }
    }

    func loadHomePage() {
        let myRequest = URLRequest(url: homeUrl)
        webView.load(myRequest)
    }
    
    @objc func handleHome() {
        loadHomePage()
    }
    
    
    @objc func handleReload() {
        webView.reload()
    }
}

extension ViewController: WKUIDelegate, WKNavigationDelegate {
    // 네비게이션 상태 업데이트 (옵션)
    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        print("페이지 로딩 시작")
    }
    
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        print("페이지 로딩 완료: \(webView.url?.absoluteString ?? "")")
        self.title = webView.title // 윈도우 타이틀 업데이트
    }
    
    func webView(_ myWebView: WKWebView, createWebViewWith configuration: WKWebViewConfiguration, for navigationAction: WKNavigationAction, windowFeatures: WKWindowFeatures) -> WKWebView? {
        if navigationAction.targetFrame == nil {
            if let url = navigationAction.request.url {
                NSWorkspace.shared.open(url)
            }
        }
        
        return nil
    }
}
