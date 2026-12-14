import 'package:flutter_test/flutter_test.dart';
import 'package:staylo360/core/validation.dart';

void main() {
  test('Email syntax rejects malformed addresses', () {
    for (final email in [
      '', 'name', 'name@', 'name@example', 'a@-example.com',
      'a..b@example.com', '.name@example.com', 'a@example..com',
      'name @example.com', 'name@example.c',
    ]) {
      expect(emailCheck(email), isNotNull, reason: email);
    }
    expect(emailCheck(' demo+stay@example.com '), isNull);
    expect(emailCheck('name@hotel.example.pk'), isNull);
  });

  test('Pakistan national mobile number uses fixed +92 and ten digits', () {
    for (final phone in ['', '1234567890', '03001234567', '300123456',
      '30012345678', '300abc4567', '+923001234567']) {
      expect(pakistanMobileCheck(phone), isNotNull, reason: phone);
    }
    expect(pakistanMobileCheck('3001234567'), isNull);
    expect(mobileNationalNumber('+92 300 1234567'), '3001234567');
    expect(mobileNationalNumber('03001234567'), '3001234567');
  });

  test('Google Maps share link checks format and exact host only', () {
    for (final link in ['', 'http://maps.app.goo.gl/DemoPin',
      'https://maps.app.goo.gl/', 'https://www.google.com/maps',
      'https://maps.app.goo.gl.example.com/DemoPin',
      'https://evil.com/maps/place/Swat', 'https://user@maps.app.goo.gl/DemoPin',
      'https://maps.app.goo.gl:8443/DemoPin', 'https://maps.app.goo.gl/a b']) {
      expect(mapsLinkCheck(link), isNotNull, reason: link);
    }
    for (final link in ['https://maps.app.goo.gl/DemoPin',
      'https://goo.gl/maps/DemoPin',
      'https://www.google.com/maps/place/Swat',
      'https://www.google.com/maps/search/?api=1&query=Swat',
      'https://maps.google.com/?q=Swat']) {
      expect(mapsLinkCheck(link), isNull, reason: link);
    }
  });

  test('New passwords meet all five rules and exact confirmation', () {
    for (final password in ['', 'Aa1!', 'lowercase1!', 'UPPERCASE1!',
      'NoNumber!', 'NoSymbol1', 'Demo 123!']) {
      expect(passwordCheck(password), isNotNull, reason: password);
    }
    expect(passwordCheck(''), 'Use at least 8 characters.');
    expect(passwordCheck('lowercase1!'), 'Add one uppercase letter.');
    expect(passwordCheck('UPPERCASE1!'), 'Add one lowercase letter.');
    expect(passwordCheck('NoNumber!'), 'Add one number.');
    expect(passwordCheck('NoSymbol1'), 'Add one special character.');
    expect(passwordCheck('Demo 123!'), 'Spaces are not allowed.');
    expect(passwordCheck('Demo123!'), isNull);
    expect(PasswordRule.values.every((rule) => rule.matches('Demo123!')), isTrue);
    expect(confirmPasswordCheck('Demo123?', 'Demo123!'), isNotNull);
    expect(confirmPasswordCheck('Demo123!', 'Demo123!'), isNull);
    expect(loginPasswordCheck(''), isNotNull);
    expect(loginPasswordCheck('dummypass'), isNull);
  });
}
