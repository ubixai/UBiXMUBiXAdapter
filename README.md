# UBiXMUBiXAdapter
UBiXMUBiXAdapter

### 使用 Swift Package Manager

CocoaPods 版本是 `2.12.2.0`。Swift Package Manager 不识别四位 tag。提交后按「前三位不变，第四位改成预发布号」再打一个 tag：`2.12.2.0` → `2.12.2-0`。

```swift
.package(url: "https://github.com/ubixai/UBiXMUBiXAdapter.git", exact: "2.12.2-0")
```

这个包会带上 `UBiXMerakSDK` `2.12.2`、`UBiXMediationSDK` `2.13.3` 和 `UBiXDaq`。

```objc
@import UBiXMUBiXAdapter;
@import UbiXAdSDK;
@import UbiXMediation;
```

宿主 target 的 Other Linker Flags 增加 `$(inherited) -ObjC`。
