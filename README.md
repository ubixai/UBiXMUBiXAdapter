# UBiXMUBiXAdapter
UBiXMUBiXAdapter

### 使用 Swift Package Manager

CocoaPods 版本是 `2.12.2.0`。Swift Package Manager 只识别三位版本，tag `2.12.2.0` 不会出现在版本列表里。含有 `Package.swift` 的提交需要再打一个三位 tag，例如 `2.12.2`：

```swift
.package(url: "https://github.com/ubixai/UBiXMUBiXAdapter.git", from: "2.12.2")
```

这个包会带上 `UBiXMerakSDK` `2.12.2`、`UBiXMediationSDK` `2.13.3` 和 `UBiXDaq`。

```objc
@import UBiXMUBiXAdapter;
@import UbiXAdSDK;
@import UbiXMediation;
```

宿主 target 的 Other Linker Flags 增加 `$(inherited) -ObjC`。
