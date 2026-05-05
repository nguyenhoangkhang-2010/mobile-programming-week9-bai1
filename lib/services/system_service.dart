import 'package:permission_handler/permission_handler.dart';

class SystemService {
  static Future<bool> requestPermissions() async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.contacts,
      Permission.sms,
    ].request();
    return statuses[Permission.contacts]!.isGranted && 
           statuses[Permission.sms]!.isGranted;
  }
}