import 'package:injectable/injectable.dart';
import 'package:shopping_app/core/constants/app_keys.dart';
import 'package:shopping_app/core/helper/app_secure_storage.dart';
import 'package:shopping_app/core/routes/app_routes.dart';

import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class StartupHelper {
  final AppSecureStorage _secureStorage;
  StartupHelper(this._secureStorage);

  String? _token;

bool _isFirstTime = true;

  String get token => _token ?? "";

  Future<void> startupAppInit() async {
    await _getToken();

final prefs = await SharedPreferences.getInstance();
_isFirstTime = prefs.getBool('isFirstTime') ?? true; 
  }

  Future<void> _getToken() async {
    _token = await _secureStorage.read(AppKeys.token);
  }

  String initialRoute() {

if (_isFirstTime) 
{ 
  return AppRoutes.onBoarding;
} 
if (token.isNotEmpty) {
      return AppRoutes.appSection;
    } else {
return AppRoutes.hello;
    }
  }
}
