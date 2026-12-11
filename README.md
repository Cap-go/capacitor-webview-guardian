# @capgo/capacitor-webview-guardian

Bring your Capacitor app back to life when the OS kills its WebView in the background: Webview Guardian checks the renderer on foreground and reloads it automatically.

<a href="https://capgo.app/?ref=plugin_webview_guardian"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-webview-guardian" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_webview_guardian">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_webview_guardian) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-webview-guardian` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-webview-guardian to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_webview_guardian) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_webview_guardian)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-webview-guardian/main/assets/github-social-preview.png" alt="@capgo/capacitor-webview-guardian for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Monitoring**: `startMonitoring()` and `stopMonitoring()` watch foreground events.
- **Auto restart**: reloads a terminated WebView with a `reload`, `reloadFromOrigin` or `customUrl` strategy.
- **Health probe**: `checkNow()` tests the WebView right away.
- **State and events**: `getState()` and the `foreground` event.
- **Platforms**: iOS and Android. Not available on web.

Keep your Capacitor app alive after the OS kills its WebView while the app is in the background. Webview Guardian listens for foreground events, probes the renderer, and reloads it automatically (or notifies you so you can recover your own state) when the render process was terminated.

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand  |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-webview-guardian` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-webview-guardian@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-webview-guardian` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-webview-guardian
npx cap sync
```

## Usage

```ts
import { WebviewGuardian } from '@capgo/capacitor-webview-guardian';

await WebviewGuardian.startMonitoring({
  foregroundDebounceMs: 800,
  autoRestart: true,
  restartStrategy: 'reload',
});

WebviewGuardian.addListener('webviewRestarted', ({ reason }) => {
  console.info('[guardian] WebView restarted', reason);
});
```

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Related & complementary Capgo plugins

- [`@capgo/capacitor-webview-crash`](https://github.com/Cap-go/capacitor-webview-crash) ([docs](https://capgo.app/docs/plugins/webview-crash/)) — Detects WebView render-process crashes, persists crash metadata (`getPendingCrashInfo`), and supports controlled native WebView restarts (`restartWebView`). Pair with `capacitor-webview-guardian` (background kills) and `capacitor-webview-version-checker` (outdated Android WebView engines).
- [`@capgo/capacitor-webview-version-checker`](https://github.com/Cap-go/capacitor-webview-version-checker) ([docs](https://capgo.app/docs/plugins/webview-version-checker/)) — Checks Android System WebView version against minimum requirements and presents native update prompts to Google Play. Prevents compatibility crashes from old Android WebViews before they happen.

<!-- capgo-related-plugins:end -->

## API

<docgen-index>

* [`startMonitoring(...)`](#startmonitoring)
* [`stopMonitoring()`](#stopmonitoring)
* [`getState()`](#getstate)
* [`checkNow(...)`](#checknow)
* [`addListener('foreground' | 'webviewHealthy' | 'webviewCrashed' | 'webviewRestarted', ...)`](#addlistenerforeground--webviewhealthy--webviewcrashed--webviewrestarted-)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)
* [Type Aliases](#type-aliases)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

### startMonitoring(...)

```typescript
startMonitoring(options?: StartMonitoringOptions | undefined) => Promise<GuardianState>
```

Starts observing foreground events and automatically checks the WebView health.

| Param         | Type                                                                      |
| ------------- | ------------------------------------------------------------------------- |
| **`options`** | <code><a href="#startmonitoringoptions">StartMonitoringOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#guardianstate">GuardianState</a>&gt;</code>

--------------------


### stopMonitoring()

```typescript
stopMonitoring() => Promise<GuardianState>
```

Stops any automatic foreground monitoring.

**Returns:** <code>Promise&lt;<a href="#guardianstate">GuardianState</a>&gt;</code>

--------------------


### getState()

```typescript
getState() => Promise<GuardianState>
```

Returns the latest known monitoring state.

**Returns:** <code>Promise&lt;<a href="#guardianstate">GuardianState</a>&gt;</code>

--------------------


### checkNow(...)

```typescript
checkNow(options?: CheckNowOptions | undefined) => Promise<CheckResult>
```

Forces a WebView health probe immediately.

| Param         | Type                                                        |
| ------------- | ----------------------------------------------------------- |
| **`options`** | <code><a href="#checknowoptions">CheckNowOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#checkresult">CheckResult</a>&gt;</code>

--------------------


### addListener('foreground' | 'webviewHealthy' | 'webviewCrashed' | 'webviewRestarted', ...)

```typescript
addListener(eventName: 'foreground' | 'webviewHealthy' | 'webviewCrashed' | 'webviewRestarted', listenerFunc: (event: GuardianEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                                    |
| ------------------ | --------------------------------------------------------------------------------------- |
| **`eventName`**    | <code>'foreground' \| 'webviewHealthy' \| 'webviewCrashed' \| 'webviewRestarted'</code> |
| **`listenerFunc`** | <code>(event: <a href="#guardianstate">GuardianState</a>) =&gt; void</code>             |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

On web, resolves with `{ version: 'web' }`.

On a native binary built before this method existed (9.1.0), the call rejects with
code `UNIMPLEMENTED`: treat that as a plugin version older than 9.1.0.
A binary without this plugin also rejects with `UNIMPLEMENTED`, so check
`Capacitor.isPluginAvailable('WebviewGuardian')` first: when it returns `false`, the
binary has no plugin version and every WebviewGuardian method fails.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 9.1.0

--------------------


### Interfaces


#### GuardianState

| Prop                       | Type                 |
| -------------------------- | -------------------- |
| **`monitoring`**           | <code>boolean</code> |
| **`reason`**               | <code>string</code>  |
| **`timestamp`**            | <code>string</code>  |
| **`lastHealthyAt`**        | <code>string</code>  |
| **`lastRestartAt`**        | <code>string</code>  |
| **`lastCrashAt`**          | <code>string</code>  |
| **`pendingRestartReason`** | <code>string</code>  |
| **`error`**                | <code>string</code>  |


#### StartMonitoringOptions

| Prop                       | Type                                                        | Description                                                                                                                                      |
| -------------------------- | ----------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| **`foregroundDebounceMs`** | <code>number</code>                                         | Delay (in ms) before running a health check after the app re-enters the foreground. Defaults to 600ms to let the bridge finish resuming.         |
| **`pingScript`**           | <code>string</code>                                         | Script executed via `evaluateJavascript`/`evaluateJavaScript` to confirm the WebView is alive. Defaults to `document.readyState`.                |
| **`autoRestart`**          | <code>boolean</code>                                        | Automatically reloads the WebView when a terminated render process is detected. Disable to receive `webviewCrashed` events and restart manually. |
| **`restartStrategy`**      | <code><a href="#restartstrategy">RestartStrategy</a></code> | Strategy used when restarting the WebView. Defaults to `reload`.                                                                                 |
| **`customRestartUrl`**     | <code>string</code>                                         | Custom HTTPS/HTTP URL to load when `restartStrategy` is `customUrl`.                                                                             |
| **`debug`**                | <code>boolean</code>                                        | Emits verbose logging in the native layer when true.                                                                                             |
| **`runInitialCheck`**      | <code>boolean</code>                                        | Whether an immediate health check should be executed right after enabling monitoring. Defaults to `true`.                                        |


#### CheckResult

| Prop                 | Type                 |
| -------------------- | -------------------- |
| **`healthy`**        | <code>boolean</code> |
| **`restarted`**      | <code>boolean</code> |
| **`reason`**         | <code>string</code>  |
| **`timestamp`**      | <code>string</code>  |
| **`error`**          | <code>string</code>  |
| **`pendingRestart`** | <code>boolean</code> |


#### CheckNowOptions

| Prop         | Type                | Description                                                |
| ------------ | ------------------- | ---------------------------------------------------------- |
| **`reason`** | <code>string</code> | Text tag describing why a manual check is being requested. |


#### PluginListenerHandle

| Prop         | Type                                      |
| ------------ | ----------------------------------------- |
| **`remove`** | <code>() =&gt; Promise&lt;void&gt;</code> |


### Type Aliases


#### RestartStrategy

<code>'reload' | 'reloadFromOrigin' | 'customUrl'</code>


#### GuardianEvent

<code><a href="#guardianstate">GuardianState</a></code>

</docgen-api>
