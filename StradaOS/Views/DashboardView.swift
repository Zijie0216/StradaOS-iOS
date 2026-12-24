import MapKit
import SwiftUI

struct DashboardView: View {
    @StateObject private var location = LocationService()
    @State private var cameraPosition: MapCameraPosition = .automatic

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 18) {
                    header
                    speedPanel
                    mapPanel
                    statusPanel
                }
                .padding()
            }
        }
        .task {
            location.requestPermissionAndStart()
        }
        .onChange(of: location.coordinate?.latitude) { _, _ in
            updateCamera()
        }
        .onChange(of: location.coordinate?.longitude) { _, _ in
            updateCamera()
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("STRADAOS")
                    .font(.system(size: 25, weight: .bold, design: .rounded))
                    .tracking(2)
                Text("驾驶控制中心")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "steeringwheel")
                .font(.system(size: 27, weight: .medium))
                .foregroundStyle(.cyan)
        }
        .padding(.vertical, 8)
    }

    private var speedPanel: some View {
        VStack(spacing: 8) {
            Text("当前车速")
                .font(.headline)
                .foregroundStyle(.secondary)
            HStack(alignment: .firstTextBaseline, spacing: 8) {
                Text(speedText)
                    .font(.system(size: 76, weight: .light, design: .rounded))
                    .monospacedDigit()
                Text("km/h")
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }
            HStack(spacing: 24) {
                Label(headingText, systemImage: "location.north.fill")
                Label(locationStatus, systemImage: "location.fill")
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 22)
        .background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 22))
    }

    private var mapPanel: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label("在线地图", systemImage: "map")
                .font(.headline)
            Map(position: $cameraPosition) {
                if let coordinate = location.coordinate {
                    Annotation("当前位置", coordinate: coordinate) {
                        Image(systemName: "location.circle.fill")
                            .font(.title)
                            .foregroundStyle(.cyan)
                    }
                }
            }
            .mapStyle(.standard(elevation: .realistic))
            .frame(height: 280)
            .clipShape(RoundedRectangle(cornerRadius: 18))
        }
    }

    private var statusPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            statusRow("GPS 定位", value: locationStatus)
            statusRow("OBD 连接", value: "等待设备")
            statusRow("离线地图", value: "引擎待接入")
            statusRow("CarPlay", value: "待 Apple 授权")
        }
        .padding()
        .background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 18))
    }

    private func statusRow(_ title: String, value: String) -> some View {
        HStack {
            Text(title).foregroundStyle(.secondary)
            Spacer()
            Text(value).fontWeight(.medium)
        }
        .font(.subheadline)
    }

    private var speedText: String {
        guard let speed = location.speedKilometresPerHour else { return "--" }
        return String(Int(speed.rounded()))
    }

    private var headingText: String {
        guard let heading = location.heading else { return "方向 --" }
        return "方向 \(Int(heading.rounded()))°"
    }

    private var locationStatus: String {
        switch location.authorizationStatus {
        case .authorizedAlways, .authorizedWhenInUse:
            return location.coordinate == nil ? "搜索卫星" : "已定位"
        case .denied, .restricted:
            return "未授权"
        case .notDetermined:
            return "等待授权"
        @unknown default:
            return "不可用"
        }
    }

    private func updateCamera() {
        guard let coordinate = location.coordinate else { return }
        cameraPosition = .region(
            MKCoordinateRegion(
                center: coordinate,
                span: MKCoordinateSpan(latitudeDelta: 0.012, longitudeDelta: 0.012)
            )
        )
    }
}
