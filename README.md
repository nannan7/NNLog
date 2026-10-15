# NNLog

`NNLog` is a small Swift package that provides an `NSLog`-compatible global logging function. It writes logs in Debug builds and remains silent in Release builds. For diagnostics that must also be available in Release builds, it provides `NNLogAlways`.

The package has no third-party dependencies.

## Requirements

- iOS 14 or later
- Swift 5.9 or later

## Installation

In Xcode, select **File > Add Package Dependencies** and enter:

```text
https://github.com/nannan7/NNLog.git
```

To use NNLog from another `Package.swift` file:

```swift
dependencies: [
    .package(
        url: "https://github.com/nannan7/NNLog.git",
        from: "1.1.0"
    )
]
```

Add `NNLog` to the dependencies of the target that uses it.

## Usage

```swift
import NNLog

NNLog("message")
NNLog("tap -> \(indexPath)")
NNLog("value: %@", value)
NNLog("count: %ld, progress: %.1f", count, progress)
```

Plain strings and Swift string interpolation are written as-is. Percent signs in an
interpolated value are treated as text.

When additional arguments are supplied, the function accepts the same format specifiers
and `CVarArg` values as `NSLog`, including `%@`, `%ld`, and `%f`.

### Logging in Release builds

```swift
NNLogAlways("load failed: \(error)")
```

`NNLogAlways` writes the message in both Debug and Release builds. It accepts a single
string only; percent signs in the message are treated as text.

- Do not include secrets or personal information, because the message is written in
  Release builds.
- Unified logging may truncate long messages. Split long content into multiple calls.

## Build behavior

| Function | `DEBUG` is defined | `DEBUG` is not defined |
| --- | --- | --- |
| `NNLog` | Writes the message through `NSLog` or `NSLogv` | Does not write a log |
| `NNLogAlways` | Writes the message through `NSLog` | Writes the message through `NSLog` |

Release builds still evaluate expressions passed as arguments before calling `NNLog`. Avoid expensive operations or side effects inside logging arguments. Do not include secrets or personal information in log messages solely on the assumption that a build is configured correctly.

If a custom build configuration should produce logs, add `DEBUG` to that configuration's **Active Compilation Conditions**.

## Testing

```sh
swift test
swift test -c release
```

## License

NNLog is available under the MIT License. See [LICENSE](LICENSE) for details.
