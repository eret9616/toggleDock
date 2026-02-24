import SwiftUI

@main
struct ToggleDockApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        Settings {
            EmptyView()
        }
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem?
    var dockManager = DockManager()
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        setupMenuBar()
    }
    
    func setupMenuBar() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        
        if statusItem?.button != nil {
            updateIcon()
        }
        
        setupMenu()
    }
    
    func setupMenu() {
        let menu = NSMenu()
        
        let statusItem = NSMenuItem(title: "Dock 自动隐藏: \(dockManager.isAutoHideEnabled ? "开启" : "关闭")", action: nil, keyEquivalent: "")
        statusItem.isEnabled = false
        menu.addItem(statusItem)
        
        menu.addItem(NSMenuItem.separator())
        
        let toggleItem = NSMenuItem(title: "切换自动隐藏", action: #selector(toggleAutoHide), keyEquivalent: "t")
        toggleItem.target = self
        menu.addItem(toggleItem)
        
        let enableItem = NSMenuItem(title: "开启自动隐藏", action: #selector(enableAutoHide), keyEquivalent: "e")
        enableItem.target = self
        menu.addItem(enableItem)
        
        let disableItem = NSMenuItem(title: "关闭自动隐藏", action: #selector(disableAutoHide), keyEquivalent: "d")
        disableItem.target = self
        menu.addItem(disableItem)
        
        menu.addItem(NSMenuItem.separator())
        
        let quitItem = NSMenuItem(title: "退出", action: #selector(quitApp), keyEquivalent: "q")
        quitItem.target = self
        menu.addItem(quitItem)
        
        self.statusItem?.menu = menu
    }
    
    func updateIcon() {
        if let button = statusItem?.button {
            let symbolName = dockManager.isAutoHideEnabled ? "dock.arrow.down.rectangle" : "dock.rectangle"
            if let image = NSImage(systemSymbolName: symbolName, accessibilityDescription: "Dock") {
                image.isTemplate = true
                button.image = image
            }
        }
    }
    
    @objc func toggleAutoHide() {
        dockManager.toggleAutoHide()
        updateIcon()
        setupMenu()
    }
    
    @objc func enableAutoHide() {
        dockManager.setAutoHide(enabled: true)
        updateIcon()
        setupMenu()
    }
    
    @objc func disableAutoHide() {
        dockManager.setAutoHide(enabled: false)
        updateIcon()
        setupMenu()
    }
    
    @objc func quitApp() {
        NSApplication.shared.terminate(nil)
    }
}
