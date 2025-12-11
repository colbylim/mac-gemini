//
//  AppDelegate.swift
//  gemini
//
//  Created by incruit on 12/11/25.
//

import Cocoa

@main
class AppDelegate: NSObject, NSApplicationDelegate {

    func applicationDidFinishLaunching(_ aNotification: Notification) {
        // Insert code here to initialize your application
    }

    func applicationWillTerminate(_ aNotification: Notification) {
        // Insert code here to tear down your application
    }

    func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
        return true
    }


    @IBAction func goHome(_ sender: NSMenuItem) {
        NotificationCenter.default.post(name: .goHomeNotification, object: nil)
    }
    
    
    @IBAction func reload(_ sender: NSMenuItem) {
        NotificationCenter.default.post(name: .reloadNotification, object: nil)
    }
}

extension Notification.Name {
    static let goHomeNotification = Notification.Name("goHome")
    static let goBackNotification = Notification.Name("goBack")
    static let goForwardNotification = Notification.Name("goForward")
    static let reloadNotification = Notification.Name("reload")
}
