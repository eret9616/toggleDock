# ToggleDock

一个简单的 macOS 菜单栏应用，用于快速切换 Dock 的自动隐藏功能。

## 功能

- 常驻在 macOS 菜单栏
- 一键切换 Dock 自动隐藏开/关
- 显示当前 Dock 自动隐藏状态
- 图标会根据状态变化

## 使用场景

特别适合远程桌面用户 - 当远程软件无法正确触发 Dock 显示时，可以通过菜单栏快速关闭自动隐藏功能。

## 构建方法

### 方法一：使用 Xcode

1. 用 Xcode 打开 `ToggleDock.xcodeproj`
2. 点击 Run 按钮或按 `Cmd + R` 运行

### 方法二：使用命令行

```bash
# 构建应用
xcodebuild -project ToggleDock.xcodeproj -scheme ToggleDock -configuration Release build

# 构建后的应用位于
# ~/Library/Developer/Xcode/DerivedData/ToggleDock-xxx/Build/Products/Release/ToggleDock.app
```

### 方法三：直接编译 (无需 Xcode 项目)

```bash
# 创建应用包结构
mkdir -p ToggleDock.app/Contents/MacOS

# 编译 Swift 文件
swiftc -o ToggleDock.app/Contents/MacOS/ToggleDock \
    ToggleDock/ToggleDockApp.swift \
    ToggleDock/DockManager.swift \
    -framework Cocoa \
    -framework SwiftUI

# 复制 Info.plist
cp ToggleDock/Info.plist ToggleDock.app/Contents/

# 运行应用
open ToggleDock.app
```

## 安装

构建完成后，将 `ToggleDock.app` 拖到 `/Applications` 文件夹即可。

## 开机自启动

1. 打开 **系统设置** > **通用** > **登录项**
2. 点击 **+** 添加 ToggleDock.app

## 菜单选项

- **Dock 自动隐藏: 开启/关闭** - 显示当前状态
- **切换自动隐藏** (快捷键 T) - 切换状态
- **开启自动隐藏** (快捷键 E) - 强制开启
- **关闭自动隐藏** (快捷键 D) - 强制关闭
- **退出** (快捷键 Q) - 退出应用

## 系统要求

- macOS 12.0 或更高版本

## 原理

应用通过 `defaults` 命令读取和修改 `com.apple.dock` 的 `autohide` 设置，然后通过 `killall Dock` 重启 Dock 使设置生效。
