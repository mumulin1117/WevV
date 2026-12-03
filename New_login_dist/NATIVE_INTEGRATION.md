# 原生接入

## 原生接入修改边界（必读）

原生接入方对随包 H5 **只允许修改以下三类内容**：

- **文案**：应用名称（包括两处 `AppName`）、页面文字、隐私政策和服务条款。
- **配色**：业务页面及活体组件的颜色样式。
- **服务域名**：`config/face-config.js` 中的 `baseUrl`，替换为后台确认的正式 HTTPS 域名。

**除此之外，必须保持 H5 原样，严禁修改逻辑和功能。** 注册步骤、授权及会话创建时机、AWS 采集、结果查询、错误重试、取消、导航、数据处理和桥接行为均不得修改。

**接口名称、路径、Header 名称、请求和响应字段必须沿用 H5 当前的原始名称，严禁改为后台文档中的混淆名称。** `face-config.js` 除 `baseUrl` 外的配置键与值均不得修改，包括 `openPath`、`userStatusPath`、`sessionPath`、`resultPath`、`declinePath`。不得增加混淆映射、替换接口或调整传参／响应解析逻辑。

宿主身份仍按下文约定通过入口 Query 传入实际值，参数名称及 H5 处理逻辑保持不变。文案或配色修改涉及源码时，修改后重新构建并完整交付 `dist/`。

## 准备：替换接口域名

嵌入前，将交付包 `config/face-config.js` 中的 `baseUrl` 改为后台确认的正式 HTTPS 域名，其他配置保持交付值，不修改接口路径、名称或字段。face5 使用 test12128 项目（App ID 12211336）的 LIVENESS_ONLY 配置；只使用 Open、user-status、session、result、decline 五个接口，不需要选图、图片上传或 referenceImageId。

昵称页查询新老用户，email 使用 nickname；老用户直接 Open，已认证 session 同样补调 Open，两分支仍使用 Open h5Url 交接。face5 不再显示末尾邮箱密码页，正常 result 成功后保持 Processing，自动 Open（email=nickname、无 password），提前返回立即交接、最多等待 1 秒，始终用 result h5Url；截止只结束等待，请求可继续，迟到响应不影响交接。离页、换流程或卸载清理请求；后台不交接，恢复原有效采集页后直接交接，不再请求或等待。完整字段、校验及生命周期见产品与接口边界。

## 第一步：嵌入并加载入口

将交付包完整放入 App 资源目录，保留 `index.html`、`assets/`、`config/` 的相对位置，使用一个 WebView 加载本地 `file://` 入口，无需本地 HTTP 服务。iOS 使用 `WKWebView.loadFileURL`，读取范围设为交付包目录。

```text
index.html?appId=项目ID&appVersion=应用版本&deviceId=稳定设备号#/
```

- `appId`、`appVersion`、`deviceId` 必传，使用后台认可的实际值；设备号重复打开保持一致。
- `pushToken` 可选，有值时追加 `&pushToken=推送Token`；所有参数值须 URL 编码，放在 `#` 前。
- `#/` 为欢迎页，`#/login` 可直接进入登录页。参数变化后重新加载。
- 全屏布局，关闭自动 contentInset，安全区由 H5 处理；iOS 当前默认关闭原生侧滑返回（`allowsBackForwardNavigationGestures=false`）。H5 已按 social-app-v3 区分导航来源：H5 按钮返回有 H5 转场，原生／浏览器历史前进后退无 H5 转场，避免与宿主已有动画重复。此修改不自动开启宿主手势，也不增加手势 Bridge；完整启用仍需接入手势协议以管理根页面及弹层锁。

## 第二步：对接 openUrl 桥接

加载前注册 `openUrl`，只对可信本地主文档开放。参数为一个 URL 字符串，原生收到后负责打开该链接。

| 容器                 | H5 调用方式                                               | 原生接收方式                                                         |
| -------------------- | --------------------------------------------------------- | -------------------------------------------------------------------- |
| Flutter InAppWebView | `window.flutter_inappwebview.callHandler('openUrl', url)` | 注册 `handlerName: 'openUrl'`，读取 `args[0]`，处理后立即返回 `null` |
| WKWebView            | `window.webkit.messageHandlers.openUrl.postMessage(url)`  | 注册名为 `openUrl` 的 handler，读取 `message.body as? String`        |

H5 优先使用 Flutter 通道。登录老用户及人脸认证成功时交接服务端返回的 `h5Url`；认证失败和取消在 H5 提示重新认证，不调用桥接；原生无需判断认证状态。不传 Token 对象，无额外回执协议；不要记录入口 URL 或返回链接。

## 第三步：配置权限

- 配置相机用途说明及系统权限：iOS 配置 `NSCameraUsageDescription`，其他平台配置对应相机权限；WebView 权限委托允许本页的摄像头请求。
- iOS 开启 `allowsInlineMediaPlayback=true`，允许媒体播放无需额外手势。Got it 后才创建活体会话，成功后启动相机；Tips 阅读期间不请求接口或相机。
- 允许联网访问业务 API、AWS HTTPS／WebSocket 和模型 CDN。

## 第四步：修改文案与配色

上线前仅按实际 App 更新以下文案与配色，涉及源码的修改完成后重新构建并完整打包交付：

- **应用名称（必改）**：认证说明页 `Verify your age` 的简介及第二段正文共两处 `AppName` 是占位文本。原生接入前，通知 H5 开发方在 `src/main/pages/AgePage.vue` 将两处替换为实际应用名称，重新执行构建后再把完整 `dist/` 放入 App 资源目录；此名称不会从原生入口 Query 或系统 App 名称自动读取。其余说明文案按用户确认截图维护。
- **隐私政策、服务条款**：`src/features/legal/content.ts`，替换示例正文，确认人脸照片、视频及认证供应商的数据处理说明；原生 App 的隐私政策与权限用途说明也需同步。
- **配色**：`src/styles/colors.less`；活体组件配色在 `src/features/face/runtime/theme.css`。

原生真机确认：本地入口可加载、桥接可接收链接、相机授权正常、返回或切后台后相机释放。

## WevV 展示层适配（2026-11-30）

本交付已按项目现有设计调整，入口仍为 `index.html`，无需改动加载路径：

- 使用原生登录页的 `#0c0c15` 背景、社区紫色表面及 Welcome 的粉紫渐变按钮。
- `assets/common/registration-logo.png` 已替换为原生 `wevvwallMark` 资源，保留原文件名；首页内嵌原生 `heroSpace`、`glazeCenters` 和 `glazeHeight` 图层。
- 首页六处星光沿用原生 2.4 秒起的闪烁周期，圆环图标每 6 秒运动一周；登录及注册页 Logo 的光晕按 1.4 秒往返呼吸，文字保持清晰。
- 页面改为原生风格的 280ms 整页横移，继续使用原有 Vue 导航锁；登录提示弹层沿用原生卡片的 420ms 弹入和 220ms 退出节奏。后台、离页和“减少动态效果”状态停止或暂停装饰动画；浏览器历史导航仍遵循既有的无 H5 转场约定。
- 隐私政策及用户条款沿用 `UBakerytropicalMangoEssence.swift` 中的项目正文，补充本产物已有的自拍验证和 AWS 处理说明，联系邮箱为 `wevvuser@gmail.com`。
- 原生旧协议的 13 岁表述与本产物的 18 岁校验不一致。本次仅将本产物的政策和页面说明统一为 **18 岁及以上**，没有改动年龄校验或原生协议。
- 认证说明不再同时承诺“立即删除”和“保留自拍”。实际服务端留存期限没有在此前端产物中定义，上线前需由服务方核实并同步最终政策。

本次修改限于配色、素材、说明文案和用户要求的展示动画。`config/face-config.js`、`assets/face-runtime.js`、`assets/face-runtime.css`、接口请求、注册步骤及 `openUrl` 桥接保持原样，未连接线上服务做验证。

当前仓库仅提供这份构建产物，没有文档中提到的 Vue 源码。本次定点更新 `index.html` 内的协议数据、展示渲染和动画时长，并在末尾加入可读的 `wevvBakeryGateStyle` 样式块及装饰动画生命周期脚本。后续如从外部源码重新构建，需要将上述展示修改同步回相应源码，避免被重新打包覆盖。


### 本次验证记录

- Chromium：7 种竖屏／横屏尺寸 × 两种安全区设置 × 首页、登录、隐私、昵称页，共 56 组布局检查通过。
- 系统 `WKWebView`：首页、登录、昵称及两类协议共 6 组 `file://` 布局检查通过。
- 通过浏览器拦截模拟响应，验证登录参数校验、`openUrl` 字符串消息、新用户昵称／生日步骤、18 岁门槛、验证提示前不创建活体会话、弹层两个按钮、协议返回后的输入保留。
- 检查了缩小可视视口时的表单／按钮可达性、输入选择、“减少动态效果”以及装饰动画前后台暂停。
- 排除明确的文案与展示替换后，构建脚本业务部分逐字一致；接口配置、人脸 JS 和 CSS 的 SHA-256 与修改前一致。
- 未访问真实服务，未进行真实自拍认证；真实 iPhone 键盘、摄像头及完整服务端交接仍需在宿主接入后联调。

`WevV-preview.png` 仅供对照，不是运行依赖。部署时仍完整保留现有 `index.html`、`assets/`、`config/` 的相对位置。
