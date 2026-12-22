# flutter_card_scan

A Flutter plugin that scans payment cards with the camera.

| Platform | Engine | Card number | Expiry date |
|---|---|---|---|
| Android | [Stripe CardScan](https://github.com/stripe/stripe-android) | Yes | No |
| iOS 13+ | [Bouncer CardScan 2.0.9](https://github.com/getbouncer/cardscan-ios) | Yes | When recognized |

## Setup

### Android

`MainActivity` must extend `FlutterFragmentActivity`. The app crashes on start with the default `FlutterActivity`.

```kotlin
import io.flutter.embedding.android.FlutterFragmentActivity

class MainActivity : FlutterFragmentActivity()
```

### iOS

Add a camera usage description to `Info.plist`:

```xml
<key>NSCameraUsageDescription</key>
<string>The camera is used to scan your card</string>
```

Swift Package Manager and CocoaPods are both supported.

## Usage

```dart
import 'package:flutter_card_scan/flutter_card_scan.dart';

final card = await FlutterCardScan.scanCard();
if (card != null) {
  print(card.expiryMonth); // null when it was not recognized
}
```

`scanCard` returns `null` when the scan is canceled. Use `FlutterCardScan.setConfiguration` to change the iOS texts and regional card prefixes.

## License

This plugin is MIT licensed. The iOS CardScan framework it downloads has its own
[license](https://github.com/getbouncer/cardscan-ios/blob/2.0.9/LICENSE), which limits commercial use to 90 days,
while its [README](https://github.com/getbouncer/cardscan-ios#readme) says the SDK has been free of charge since January 1, 2022.
Check these terms before using it in production.
