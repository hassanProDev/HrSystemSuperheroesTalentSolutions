import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class HelperMethod {
  static Future<void> openPhone(String phone)async{
    Uri uri=Uri.parse('tel:2${phone}');

    await launchUrl(uri);
  }
  static Future<void> openWhatsApp({
    required String phone,
    String message = '',
  }) async {
    final Uri url = Uri.parse(
      'whatsapp://send?phone=2$phone&text=${Uri.encodeComponent(message)}',
    );

    if (await canLaunchUrl(url)) {
      await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    } else {
      // في حالة عدم وجود واتساب يتم فتح الرابط العادي
      final Uri webUrl = Uri.parse(
        'https://wa.me/2$phone?text=${Uri.encodeComponent(message)}',
      );

      await launchUrl(
        webUrl,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  static  void shareText(String text)async{
    ShareResult shareResult=await SharePlus.instance.share(ShareParams(
      text: text,

    ),);
  }

}

