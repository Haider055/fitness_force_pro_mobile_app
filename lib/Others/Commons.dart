import 'package:shared_preferences/shared_preferences.dart';

class Commons {
  static String host = "https://grey-spoonbill-449720.hostingersite.com";

  static Future<String> getUserId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('id')!;
  }
}
