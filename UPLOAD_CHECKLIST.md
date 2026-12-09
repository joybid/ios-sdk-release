# 人工发布清单 0.3.0

**GitHub / CDN 由你操作。**

> 本地 `releases/*.zip` 已由 `sync_release_repo.sh` 清理（仅保留 `0.3.0`）。
> `HeheSDKSpecs` 历史版本目录**不会**删除，只新增/覆盖当前 `0.3.0`。
> CDN 上的旧文件需本清单第 1 步人工删除。

## 1. CDN 上传 / 清理旧版

https://res.wooymoon.com/sdk/release/ios/

上传（本地 `releases/`）:

- JoyBidSDK-0.3.0.xcframework.zip
- JoyBidAdMobAdapter-0.3.0.xcframework.zip
- JoyBidMaxAdapter-0.3.0.xcframework.zip
- JoyBidTopOnAdapter-0.3.0.xcframework.zip
- JoyBidTradPlusAdapter-0.3.0.xcframework.zip
- JoyBidAdSDK-0.3.0.zip（Deprecated）

删除 CDN 上**非** `0.3.0` 的同名产物（旧套装 zip），避免宿主误用旧包。

## 2. 主仓 ios-sdk-release

```bash
cd HeheSDK-Release
git rm -r --cached JoyBidSDK.xcframework adapters 2>/dev/null || true
git add -A && git status
git commit -m "Release 0.3.0 (thin repo + CDN on-demand SPM)"
git tag 0.3.0
git push origin HEAD && git push origin 0.3.0
```

## 3. Spec Repo ios-sdk-specs

```bash
cd HeheSDKSpecs
git add -A
git status
git commit -m "Specs 0.3.0: JoyBidSDK + Adapters + Deprecated JoyBidAdSDK"
git tag 0.3.0
git push origin HEAD && git push origin 0.3.0
```

说明：Specs 保留历史版本目录；本次仅新增/更新 `0.3.0`。

## 4. 验证

- CocoaPods：`JoyBidAdMobAdapter` → 仅 Core+AdMob
- SPM：只勾 `JoyBidAdMobAdapter` → 两个 zip；无 adapters 目录
