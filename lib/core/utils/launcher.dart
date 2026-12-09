import 'package:url_launcher/url_launcher.dart';

/// Thin wrapper around url_launcher so widgets never build URIs themselves.
abstract final class Launcher {
  static Future<bool> open(Uri uri) =>
      launchUrl(uri, mode: LaunchMode.externalApplication);

  static Future<bool> whatsApp(String number) =>
      open(Uri.parse('https://wa.me/$number'));

  static Future<bool> email(String address) =>
      open(Uri(scheme: 'mailto', path: address));

  static Future<bool> phone(String number) =>
      open(Uri(scheme: 'tel', path: number));
}
