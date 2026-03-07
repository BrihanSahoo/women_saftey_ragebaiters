import 'package:url_launcher/url_launcher.dart';

class SosService {
  static const String emergencyNumber = "1234567890";

  static Future<void> callSOS(String number) async {
    final Uri callUri = Uri(
      scheme: 'tel',
      path: number,
    );

    if (await canLaunchUrl(callUri)) {
      await launchUrl(callUri);
    } else {
      throw 'Could not launch $callUri';
    }
  }
}