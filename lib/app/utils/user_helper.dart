import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../config/app_constants.dart';

class UserHelper {
  UserHelper._();

  static Future<String> getDeviceUserId() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? storedId = prefs.getString(AppConstants.prefDeviceUserId);

    if (storedId == null || storedId.isEmpty) {
      const uuid = Uuid();
      storedId = 'guest_${uuid.v4()}';
      await prefs.setString(AppConstants.prefDeviceUserId, storedId);
    }

    return storedId;
  }
}
