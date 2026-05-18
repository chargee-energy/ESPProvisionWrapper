import Foundation
import ESPProvision

@objc public class WifiNetwork: NSObject {
    let espWifiNetwork: ESPWifiNetwork

    init(espWifiNetwork: ESPWifiNetwork) {
        self.espWifiNetwork = espWifiNetwork
    }

    @objc public var ssid: String {
        return espWifiNetwork.ssid
    }

    @objc public var rssi: Int {
        return Int(espWifiNetwork.rssi)
    }

    @objc public var authMode: Int {
        return espWifiNetwork.auth.rawValue
    }
}
