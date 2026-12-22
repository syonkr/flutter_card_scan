## 1.1.0

* Fixed scan results being lost with a `FormatException` when the expiry date was not recognized (always the case on Android)
* [iOS] Added Swift Package Manager support (CocoaPods is still supported)
* [iOS] Minimum deployment target is now 13.0
* [Android] Replaced the discontinued Bouncer SDK with Stripe CardScan. The host activity must be a `FlutterFragmentActivity`, and the expiry date is no longer returned
* Requires Flutter 3.44 or later

## 1.0.1

* changed tensorflow library

## 1.0.0

* TODO: Describe initial release.
