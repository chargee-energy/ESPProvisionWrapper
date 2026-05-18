import Foundation
import ESPProvision

@objc public class ESPProvisionWrapper: NSObject {
    private var espDevice: ESPDevice?

    @objc public func searchESPDevices(devicePrefix: String, completionHandler: @escaping ([String]) -> Void) {
        ESPProvisionManager.shared.searchESPDevices(devicePrefix: devicePrefix, transport: .ble) { devices, error in
            if error != nil {
                completionHandler([])
            } else {
                completionHandler(devices?.map { $0.name } ?? [])
            }
        }
    }

    @objc public func stopESPDevicesSearch() {
        ESPProvisionManager.shared.stopESPDevicesSearch()
    }

    @objc public func scanWifiNetworks(deviceName: String, proofOfPossession: String, completion: @escaping ([WifiNetwork]) -> Void) {
        connect(deviceName: deviceName, proofOfPossession: proofOfPossession) { [weak self] espDevice in
            self?.espDevice = espDevice
            if let device = self?.espDevice {
                device.scanWifiList { networks, error in
                    if error != nil {
                        completion([])
                    } else {
                        completion(networks?.map { WifiNetwork(espWifiNetwork: $0) } ?? [])
                    }
                    self?.disconnectDevice()
                }
            } else {
                completion([])
            }
        }
    }

    @objc public func provisionDevice(deviceName: String, proofOfPossession: String, ssid: String, passphrase: String?, completion: @escaping (ProvisioningResult) -> Void) {
        connect(deviceName: deviceName, proofOfPossession: proofOfPossession) { [weak self] espDevice in
            self?.espDevice = espDevice
            if let device = self?.espDevice {
                let handler = { (status: ESPProvisionStatus) in
                    switch status {
                    case .success:
                        completion(.success)
                        self?.disconnectDevice()
                    case let .failure(error):
                        if case .wifiStatusAuthenticationError = error {
                            completion(.authenticationFailure)
                        } else {
                            completion(.unknownFailure)
                        }
                        self?.disconnectDevice()
                    default:
                        break
                    }
                }

                if let passphrase = passphrase {
                    device.provision(ssid: ssid, passPhrase: passphrase, completionHandler: handler)
                } else {
                    device.provision(ssid: ssid, completionHandler: handler)
                }
            } else {
                completion(.unknownFailure)
            }
        }
    }

    @objc public func disconnectDevice() {
        espDevice?.disconnect()
    }

    private func connect(deviceName: String, proofOfPossession: String, completion: @escaping (ESPDevice?) -> Void) {
        ESPProvisionManager.shared.createESPDevice(deviceName: deviceName, transport: .ble, security: .secure, proofOfPossession: proofOfPossession) { espDevice, error in
            if error != nil {
                completion(nil)
            } else {
                espDevice?.connect { status in
                    switch status {
                    case .connected:
                        completion(espDevice!)
                    default:
                        completion(nil)
                    }
                }
            }
        }
    }
}
