import 'dart:convert';
import 'dart:math';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:shared_preferences/shared_preferences.dart';

class CryptoHelper {
  static const _keyStorageKey = 'aes_key';
  static const _ivStorageKey = 'aes_iv';

  static Future<encrypt.Key> _getOrCreateKey() async {
    final prefs = await SharedPreferences.getInstance();
    String? keyString = prefs.getString(_keyStorageKey);

    if (keyString == null) {
      final keyBytes = List<int>.generate(32, (_) => Random.secure().nextInt(256));
      keyString = base64UrlEncode(keyBytes);
      await prefs.setString(_keyStorageKey, keyString);
    }

    return encrypt.Key(base64Url.decode(keyString));
  }

  static Future<encrypt.IV> _getOrCreateIV() async {
    final prefs = await SharedPreferences.getInstance();
    String? ivString = prefs.getString(_ivStorageKey);

    if (ivString == null) {
      final ivBytes = List<int>.generate(16, (_) => Random.secure().nextInt(256));
      ivString = base64UrlEncode(ivBytes);
      await prefs.setString(_ivStorageKey, ivString);
    }

    return encrypt.IV(base64Url.decode(ivString));
  }

  static Future<String> encryptText(String text) async {
    final key = await _getOrCreateKey();
    final iv = await _getOrCreateIV();
    final encrypter = encrypt.Encrypter(encrypt.AES(key));
    final encrypted = encrypter.encrypt(text, iv: iv);
    return encrypted.base64;
  }

  static Future<String> decryptText(String base64Text) async {
    final key = await _getOrCreateKey();
    final iv = await _getOrCreateIV();
    final encrypter = encrypt.Encrypter(encrypt.AES(key));
    final decrypted = encrypter.decrypt64(base64Text, iv: iv);
    return decrypted;
  }
}
