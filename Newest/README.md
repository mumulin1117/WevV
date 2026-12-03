# WevV Welcome 与社区规则页

本目录为独立 HTML 交付，不修改 Xcode 工程、现有页面、登录路由或本地用户数据。

- `index.html`：Welcome。Logo、甜甜圈照片、CSS 和 JavaScript 全部内嵌，按钮为 **Continue**。
- `community.html`：社区规则。正文和星形装饰采用 HTML / SVG，按钮为 **I know**。
- 两页没有相互入口、返回按钮、外部网络资源或构建依赖。每页只上传对应的一个 HTML 即可使用，文件名可以独立修改。
- Welcome 的照片与 Logo 提取自提供的设计图，底部补充照片复用现有项目素材。标题、标语、规则和按钮均为真实网页元素。

## 独立预览与部署

直接用 Safari 或 Chrome 打开任意 HTML。普通浏览器点击后会短暂显示 `Please wait…`，随后提示 `Preview complete. Open in the app to continue.`，按钮恢复可用；不会伪造 App 跳转成功。

也可在仓库根目录启动本地服务：

```sh
python3 -m http.server 8765 --bind 127.0.0.1 --directory Newest
```

分别打开 `http://127.0.0.1:8765/index.html` 和 `http://127.0.0.1:8765/community.html`。部署到自己的静态托管服务后，App 可分别加载两个 HTTPS URL。上传其中任意一个 HTML 都不需要另一个文件、README 或预览图。

## 宿主消息契约

Welcome 点击时调用：

```js
window.webkit.messageHandlers.wevvWelcome.postMessage({
  action: "Sure",
  source: "wevvWelcome"
});
```

社区规则点击时调用：

```js
window.webkit.messageHandlers.wevvCommunityRules.postMessage({
  action: "Sure",
  source: "wevvCommunity"
});
```

原生接入时优先复用已有的 WebView 容器及消息转发方式，在加载前注册相应处理器。校验消息来自当前主文档、处理器名称及上述两个字段，再执行动作；宿主也应防止同一页面重复跳转。

**Welcome 有效消息必须绑定到新的登录注册首页。** 当前阶段只完成 HTML 和消息发送，没有改动任何原生路由，也没有接入旧 A 面欢迎页或旧登录注册流程。社区规则确认后的关闭或继续动作同样由宿主绑定。

发送成功后按钮保持等待和禁用状态，8 秒后显示等待宿主的提示，不自动解除锁定。若原生确认跳转失败，可在当前页面执行下面的事件恢复按钮，再由用户重试：

```js
window.dispatchEvent(new Event("wevv:retry"));
```

页面返回时通过 `pageshow` 恢复交互。两个 HTML 不存储协议同意、账号或 Token，也不代替已有登录模块的 EULA / 隐私条款状态管理。

## 全屏及手势

- 两页使用 `viewport-fit=cover`、`env(safe-area-inset-*)`、动态视口高度及横屏布局。没有绘制假状态栏或 Home Indicator。
- 宿主 WebView 铺满容器边界，并避免额外叠加 SafeArea 内边距。容器背景色与页面保持一致；不能在已有原生边距之外再次缩放页面。
- Welcome 文档固定且无滚动。社区规则仅 `.wevvFritterScroll` 可滚动，正文外层和底部按钮保持固定；触摸正文边界时拦截回弹。
- 当前文档内限制双击放大、多指缩放、文本选择、图片拖拽及上下文菜单，按钮支持单指点击和键盘激活。
- 若复用容器需要原生关闭 `scrollView.bounces` 或调整滚动行为，仅针对这两页设置，在加载其他页面前恢复。不要把当前页面的 CSS、脚本或手势拦截作为全局 UserScript 注入登录表单和普通 B 页面。
- 主要适配现代 iOS Safari / WKWebView；动态视口不可用时保留百分比高度回退。真机中的工具栏与安全区由实际宿主决定，接入后仍需做真机检查。

## 验证方式

1. 分别打开两个文件，确认独立显示且不请求任何外部素材。
2. 检查 320×480、320×568、375×667、375×812、390×844、430×932 竖屏，以及 568×320、667×375、844×390、932×430 横屏；按钮应完整可见并可点击。
3. 在短屏社区页单指上滑正文，确认可以读到 `Speak up.`；在正文之外上滑，确认整页不移动。Welcome 任意位置上滑不应滚动。
4. 检查双击、多指缩放、长按和图片拖拽均不会触发浏览器默认操作，单击按钮仍然正常。
5. 普通浏览器检查等待及预览反馈。App 中检查两种精确消息及连续点击仅发送一次；模拟宿主跳转失败后触发 `wevv:retry`，确认可以重试。
6. 接入新登录注册首页后，真机确认不会进入旧流程，并回归原有 EULA、注册资料保存和重启恢复。此项需待原生接入完成后执行。
