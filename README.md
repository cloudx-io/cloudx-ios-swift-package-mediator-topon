# CloudX TopOn mediator Swift package

This repository distributes the TopOn mediator for CloudX Orchestrator on iOS.
Orchestrator is available on request: contact your CloudX account manager.

## Requirements

- iOS 13 or later
- Xcode 16 or later
- CloudX Core 3.14.0 or later

## Installation

Add this package in Xcode:

```text
https://github.com/cloudx-io/cloudx-ios-swift-package-mediator-topon.git
```

Select an exact package version from the compatibility table. Add the
`CloudXTopOnMediator` product to the app target.

Add `-ObjC` to the app target's **Other Linker Flags**. The package uses this
flag to retain the CloudX registration code.

| Package version | CloudX TopOn mediator | TopOn SDK |
| --- | --- | --- |
| `6059400.0.0` | `6.5.94.0` | `6.5.94` |

The package installs CloudX Core and TopOn SDK `6.5.94`. Initialize CloudX as the CloudX iOS documentation describes. The mediator registers when the application loads.

## Versioning

CloudX TopOn mediator versions have 4 components. Swift package versions use three. The package tag joins the mediator components into the major number. For example, mediator `6.5.94.0` uses package version `6059400.0.0`.

## License

The CloudX TopOn mediator uses the Business Source License 1.1. See [LICENSE](LICENSE).
