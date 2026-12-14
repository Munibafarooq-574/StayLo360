/// Local demo form validation only; never verifies ownership or identity.
String? requiredText(String? value) =>
    value == null || value.trim().isEmpty ? 'Required' : null;

final _emailLocal = RegExp(r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+$");
final _emailDomain = RegExp(r'^[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?$');
final _emailTld = RegExp(r'^[a-zA-Z]{2,63}$');

String? emailCheck(String? value) {
  final email = (value ?? '').trim();
  if (email.isEmpty) return 'Email is required';
  final parts = email.split('@');
  if (email.length > 254 || parts.length != 2) return 'Enter a valid email';
  final local = parts.first;
  final domain = parts.last.split('.');
  if (local.isEmpty || local.length > 64 || !_emailLocal.hasMatch(local) ||
      local.startsWith('.') || local.endsWith('.') || local.contains('..') ||
      domain.length < 2 || !_emailTld.hasMatch(domain.last) ||
      domain.any((part) => part.length > 63 || !_emailDomain.hasMatch(part))) {
    return 'Enter a valid email';
  }
  return null;
}

/// This prototype accepts a Pakistani mobile national number after fixed +92.
String? pakistanMobileCheck(String? value) {
  final phone = (value ?? '').trim();
  if (phone.isEmpty) return 'Phone number is required';
  return RegExp(r'^3[0-9]{9}$').hasMatch(phone)
      ? null : 'Enter 10 digits starting with 3';
}

/// Restore an existing demo draft without doubling its +92 prefix.
String mobileNationalNumber(String value) {
  final compact = value.replaceAll(RegExp(r'\s'), '');
  if (compact.startsWith('+92')) return compact.substring(3);
  if (compact.startsWith('03')) return compact.substring(1);
  return compact;
}

String? loginPasswordCheck(String? value) {
  if (value == null || value.trim().isEmpty) return 'Password is required';
  return value.length >= 8 ? null : 'Use at least 8 characters';
}

enum PasswordRule {
  length('At least 8 characters'),
  uppercase('One uppercase letter (A–Z)'),
  lowercase('One lowercase letter (a–z)'),
  number('One number (0–9)'),
  special('One special character');

  final String label;
  const PasswordRule(this.label);

  bool matches(String password) => switch (this) {
    PasswordRule.length => password.length >= 8,
    PasswordRule.uppercase => RegExp(r'[A-Z]').hasMatch(password),
    PasswordRule.lowercase => RegExp(r'[a-z]').hasMatch(password),
    PasswordRule.number => RegExp(r'[0-9]').hasMatch(password),
    PasswordRule.special => RegExp(r'[^a-zA-Z0-9\s]').hasMatch(password),
  };
}

String? passwordCheck(String? value) {
  final password = value ?? '';
  for (final rule in PasswordRule.values) {
    if (!rule.matches(password)) {
      return switch (rule) {
        PasswordRule.length => 'Use at least 8 characters.',
        PasswordRule.uppercase => 'Add one uppercase letter.',
        PasswordRule.lowercase => 'Add one lowercase letter.',
        PasswordRule.number => 'Add one number.',
        PasswordRule.special => 'Add one special character.',
      };
    }
  }
  return RegExp(r'\s').hasMatch(password) ? 'Spaces are not allowed.' : null;
}

String? confirmPasswordCheck(String? value, String password) {
  if (value == null || value.isEmpty) return 'Confirm your password';
  return value == password ? null : 'Passwords do not match';
}

/// Checks a demo Google Maps share-link format, not the actual destination.
String? mapsLinkCheck(String? value) {
  final link = (value ?? '').trim();
  if (link.isEmpty) return 'Google Maps link is required';
  const error = 'Enter a valid Google Maps link';
  if (RegExp(r'\s').hasMatch(link)) return error;
  final uri = Uri.tryParse(link);
  if (uri == null || uri.scheme != 'https' || uri.userInfo.isNotEmpty ||
      uri.hasPort || !uri.hasAuthority) {
    return error;
  }
  final host = uri.host.toLowerCase();
  final path = uri.path;
  if (host == 'maps.app.goo.gl') {
    return RegExp(r'^/[A-Za-z0-9_-]+/?$').hasMatch(path) ? null : error;
  }
  if (host == 'goo.gl') {
    return RegExp(r'^/maps/[A-Za-z0-9_-]+/?$').hasMatch(path) ? null : error;
  }
  if (const ['google.com', 'www.google.com', 'google.com.pk', 'www.google.com.pk'].contains(host)) {
    return (path == '/maps' || path.startsWith('/maps/')) &&
      (path.replaceFirst('/maps', '').replaceAll('/', '').isNotEmpty || uri.hasQuery)
        ? null : error;
  }
  if (host == 'maps.google.com' || host == 'maps.google.com.pk') {
    return (path.replaceAll('/', '').isNotEmpty || uri.hasQuery) ? null : error;
  }
  return error;
}
