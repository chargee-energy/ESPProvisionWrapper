# ESPProvisionWrapper

A thin Swift wrapper around [ESPProvision](https://github.com/espressif/esp-idf-provisioning-ios) that exposes its provisioning APIs to Objective-C (and, by extension, to Kotlin/Native consumers via the Chargee SDK).

- iOS 13+
- Swift 5
- Transport: BLE
- Security: Secure (proof-of-possession)

## Installation

### Swift Package Manager

Add the package to your `Package.swift`:

```swift
.package(url: "https://github.com/chargee-energy/ESPProvisionWrapper.git", from: "0.0.2")
```

Or in Xcode: **File → Add Package Dependencies…** and enter `https://github.com/chargee-energy/ESPProvisionWrapper.git`.

### CocoaPods

```ruby
pod 'ESPProvisionWrapper'
```

## Usage

```swift
import ESPProvisionWrapper

let wrapper = ESPProvisionWrapper()

// Discover devices advertising with a given name prefix.
wrapper.searchESPDevices(devicePrefix: "PROV_") { deviceNames in
    print(deviceNames)
}

// Scan Wi-Fi networks visible to a device.
wrapper.scanWifiNetworks(deviceName: "PROV_ABC123", proofOfPossession: "abcd1234") { networks in
    for network in networks {
        print(network.ssid, network.rssi, network.authMode)
    }
}

// Provision the device onto a Wi-Fi network.
wrapper.provisionDevice(
    deviceName: "PROV_ABC123",
    proofOfPossession: "abcd1234",
    ssid: "MyNetwork",
    passphrase: "hunter2"
) { result in
    switch result {
    case .success:              print("Provisioned")
    case .authenticationFailure: print("Wrong Wi-Fi password")
    case .unknownFailure:        print("Provisioning failed")
    @unknown default:            break
    }
}
```

## License

Apache-2.0. See [LICENSE](LICENSE).
