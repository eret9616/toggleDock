import Foundation

class DockManager {
    
    var isAutoHideEnabled: Bool {
        let task = Process()
        task.launchPath = "/usr/bin/defaults"
        task.arguments = ["read", "com.apple.dock", "autohide"]
        
        let pipe = Pipe()
        task.standardOutput = pipe
        task.standardError = pipe
        
        do {
            try task.run()
            task.waitUntilExit()
            
            let data = pipe.fileHandleForReading.readDataToEndOfFile()
            if let output = String(data: data, encoding: .utf8)?.trimmingCharacters(in: .whitespacesAndNewlines) {
                return output == "1"
            }
        } catch {
            print("Error reading autohide status: \(error)")
        }
        
        return false
    }
    
    func setAutoHide(enabled: Bool) {
        let value = enabled ? "true" : "false"
        
        // 设置 autohide 值
        let setTask = Process()
        setTask.launchPath = "/usr/bin/defaults"
        setTask.arguments = ["write", "com.apple.dock", "autohide", "-bool", value]
        
        do {
            try setTask.run()
            setTask.waitUntilExit()
            
            // 重启 Dock 使设置生效
            restartDock()
        } catch {
            print("Error setting autohide: \(error)")
        }
    }
    
    func toggleAutoHide() {
        setAutoHide(enabled: !isAutoHideEnabled)
    }
    
    private func restartDock() {
        let task = Process()
        task.launchPath = "/usr/bin/killall"
        task.arguments = ["Dock"]
        
        do {
            try task.run()
            task.waitUntilExit()
        } catch {
            print("Error restarting Dock: \(error)")
        }
    }
}
