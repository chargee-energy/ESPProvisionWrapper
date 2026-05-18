import Foundation

@objc public enum ProvisioningResult : Int {
    case success = 0
    case authenticationFailure = 1
    case unknownFailure = 2
}
