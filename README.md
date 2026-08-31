# XiaoHongSJ

基于 HarmonyOS / ArkTS 开发的英语单词练习应用。通过选择题形式进行单词学习与自我检测，包含登录、练习答题、答题状态管理、历史记录等功能。

## 功能特性

- 🎯 **单词练习**：中英对照选择题，覆盖常见基础词汇
- ⏱️ **答题状态管理**：支持进行中 / 暂停 / 停止三种状态切换
- ✅ **即时反馈**：实时显示正确 / 错误状态
- 🕘 **历史记录**：查看答题历史与结果
- 🔐 **登录页面**：支持用户登录

## 技术栈

- 语言：ArkTS
- UI 框架：ArkUI
- 构建工具：DevEco Studio + hvigor
- 网络请求：axios

## 运行环境

- 安装 [DevEco Studio](https://developer.huawei.com/consumer/cn/deveco-studio/)
- API 版本要求：HarmonyOS API 10 及以上
- 支持的设备类型：Phone

## 项目结构

```
├── AppScope                    # 应用全局配置
├── entry/
│   └── src/main/
│       ├── ets/
│       │   ├── pages/          # 页面（首页 / 登录 / 历史记录 / 启动页）
│       │   ├── component/      # 自定义组件
│       │   ├── views/          # 视图（练习 / 我的）
│       │   ├── models/         # 数据模型与题库
│       │   ├── http/           # 网络请求封装
│       │   └── utils/          # 工具类
│       └── resources/          # 资源文件
├── build-profile.json5
└── oh-package.json5
```

## 如何运行

1. 使用 DevEco Studio 打开本项目
2. 等待依赖同步完成
3. 连接设备或使用模拟器，点击 Run 运行

## 开源协议

本项目基于 [MIT License](LICENSE) 开源。
