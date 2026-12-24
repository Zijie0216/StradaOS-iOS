# iOS Porting Status

## Phase 1 — Native foundation

- [x] SwiftUI application entry point
- [x] Driving dashboard shell
- [x] Core Location foreground GPS service
- [x] MapKit online map view
- [x] macOS GitHub Actions simulator build workflow
- [ ] Verify first GitHub Actions build and resolve compiler issues

## Phase 2 — Device integrations

- [ ] OBD-II transport abstraction
- [ ] Adapter-specific BLE/Wi-Fi protocol implementation after hardware is identified
- [ ] Vehicle sensor model and diagnostics UI
- [ ] Background location behavior review and user-facing controls

## Phase 3 — Maps and navigation

- [ ] Select an offline map engine
- [ ] Select and document licensed offline map data
- [ ] Route planning and navigation UI
- [ ] Download, update, and storage management for offline map regions

## Phase 4 — CarPlay

- [ ] Determine eligibility and apply for Apple's CarPlay navigation entitlement
- [ ] Implement the approved CarPlay scene and templates
- [ ] Test on supported CarPlay hardware

## Signing and installation

The current workflow builds an unsigned iOS Simulator app for compile validation. It does not produce an iPhone-installable IPA. A device IPA requires a valid signing identity and provisioning profile. CarPlay capability requires separate Apple approval; signing alone does not grant it.
