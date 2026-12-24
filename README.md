# StradaOS iOS

Native iOS port project for StradaOS.

## Project status

This repository is the starting point for a native Swift/SwiftUI implementation. The original Android application cannot be converted directly into an iOS IPA; iOS-specific functionality must be implemented with Apple's supported frameworks.

## Planned modules

- SwiftUI dashboard and vehicle settings
- Core Location for foreground GPS position, speed, and heading
- MapKit for online maps
- A separately evaluated offline map engine and properly licensed map data
- OBD-II connectivity abstraction for supported Bluetooth LE or Wi-Fi adapters
- CarPlay navigation integration, subject to Apple's entitlement and approval requirements
- Themes, localization, and vehicle maintenance reminders

## Important platform constraints

- CarPlay navigation apps require the appropriate Apple entitlement and approval. A successful iOS build does not grant CarPlay access.
- Real-device installation requires valid signing and provisioning. A simulator build is not an installable iPhone IPA.
- Offline maps require a compatible engine and licensed map data; MapKit alone does not provide a complete offline navigation solution.
- OBD-II support depends on the adapter's hardware and communication protocol. No adapter has been selected yet.
- Background location and execution are subject to iOS system policies.

## Build

The project will use Xcode and GitHub Actions on a macOS runner. Build and signing configuration will be added after the native project structure is established.

## License

Review the original StradaOS repository's license before copying or adapting any source code. This repository's implementation and licensing will be documented accordingly.
