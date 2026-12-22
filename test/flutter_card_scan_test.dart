import 'package:flutter_card_scan/models/card_info.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('keeps the card number when the expiry is empty', () {
    final info = CardInfo.fromMap({
      'cardNumber': '4242424242424242',
      'cardHolderName': '',
      'expiryYear': '',
      'expiryMonth': '',
    });
    expect(info.cardNumber, '4242424242424242');
    expect(info.expiryYear, isNull);
    expect(info.expiryMonth, isNull);
  });

  test('keeps the card number when the expiry is missing', () {
    final info = CardInfo.fromMap({'cardNumber': '4242424242424242'});
    expect(info.cardNumber, '4242424242424242');
    expect(info.expiryYear, isNull);
    expect(info.expiryMonth, isNull);
  });

  test('parses the expiry', () {
    final info = CardInfo.fromMap({
      'cardNumber': '4242424242424242',
      'expiryYear': '29',
      'expiryMonth': '07',
    });
    expect(info.expiryYear, 29);
    expect(info.expiryMonth, 7);
  });
}
