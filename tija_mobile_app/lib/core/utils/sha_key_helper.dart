import 'dart:async';
import 'package:flutter/services.dart';

class ShaKeyHelper {
  static const platform = MethodChannel('com.tija.tijapp/sha_key');

  static Future<String?> getSha1() async {
    try {
      final String sha1 = await platform.invokeMethod('getSha1');
      return sha1;
    } on PlatformException catch (e) {
      print('Failed to get SHA1: ${e.message}');
      return null;
    }
  }

  static Future<String?> getSha256() async {
    try {
      final String sha256 = await platform.invokeMethod('getSha256');
      return sha256;
    } on PlatformException catch (e) {
      print('Failed to get SHA256: ${e.message}');
      return null;
    }
  }
}
