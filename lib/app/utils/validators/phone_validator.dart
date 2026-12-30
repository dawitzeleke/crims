/// Matches Ethiopian mobile numbers: Ethio Telecom (9XXXXXXXX) and
/// Safaricom (7XXXXXXXX), prefixed with +251, 251 or 0.
final RegExp _ethiopianPhone = RegExp(r'^(?:\+251|251|0)[79]\d{8}$');

bool isEthiopianPhoneNumber(String value) =>
    _ethiopianPhone.hasMatch(value.trim());
