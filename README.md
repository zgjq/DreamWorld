# DreamWorld 🌌

**境音 RealmSound** + **物灵 MonoSoul** 双 App 生态

## 架构

```
DreamWorld/
├── SharedDreamKit/          # 共享 Swift Package
│   ├── Package.swift
│   └── Sources/SharedDreamKit/
│       └── SharedModels.swift
├── RealmSound/              # 境音 - 环境织音乐
├── MonoSoul/                # 物灵 - 物体生灵魂
└── DreamWorld.xcworkspace   # Xcode Workspace
```

## 联动功能

- **境音音乐影响物灵**：当前音乐强度 → 物灵情绪变化
- **物灵影响境音**：物灵性格 → 生成不同风格的音乐
- **记忆胶囊联动**：同时保存境音+物灵，生成完整 AR 场景
- **全球灵地图联动**：在地图上同时看到别人的音景和物灵

## 使用方法

1. 在 Xcode 中打开 `DreamWorld.xcworkspace`
2. 添加 SharedDreamKit 到两个项目的 Target Dependencies
3. 两个 App 都配置 App Group: `group.com.dreamworld.shared`
4. 分别运行 RealmSound 和 MonoSoul

## 技术栈

- SwiftUI + RealityKit + ARKit
- Apple Intelligence (人格生成 + 音乐提示)
- Swift Package Manager (SharedDreamKit)
- App Groups (跨 App 数据共享)
- CloudKit (全球音景地图 + 灵地图)
