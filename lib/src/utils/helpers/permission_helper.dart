import 'package:permission_handler/permission_handler.dart';

class PermissionHelper {
  // Check if a permission is granted
  static Future<bool> isGranted(Permission permission) async {
    final status = await permission.status;
    return status.isGranted;
  }

  // Check if a permission is denied
  static Future<bool> isDenied(Permission permission) async {
    final status = await permission.status;
    return status.isDenied;
  }

  // Check if a permission is permanently denied
  static Future<bool> isPermanentlyDenied(Permission permission) async {
    final status = await permission.status;
    return status.isPermanentlyDenied;
  }

  // Check if a permission is restricted
  static Future<bool> isRestricted(Permission permission) async {
    final status = await permission.status;
    return status.isRestricted;
  }

  // Request a single permission
  static Future<PermissionStatus> request(Permission permission) async {
    return await permission.request();
  }

  // Request multiple permissions
  static Future<Map<Permission, PermissionStatus>> requestMultiple(
      List<Permission> permissions,
      ) async {
    return await permissions.request();
  }

  // Check and request permission with a single call
  static Future<bool> checkAndRequest(Permission permission) async {
    final status = await permission.status;

    if (status.isGranted) {
      return true;
    }

    if (status.isDenied) {
      final result = await permission.request();
      return result.isGranted;
    }

    if (status.isPermanentlyDenied) {
      // User permanently denied the permission
      // You might want to show a dialog explaining why the permission is needed
      // and guide them to app settings
      return false;
    }

    return false;
  }

  // Open app settings
  static Future<bool> openAppSettings() async {
    return await openAppSettings();
  }

  // Specific permission helpers

  // Camera permission
  static Future<bool> get cameraPermission async {
    return await checkAndRequest(Permission.camera);
  }

  // Photos permission
  static Future<bool> get photosPermission async {
    return await checkAndRequest(Permission.photos);
  }

  // Storage permission
  static Future<bool> get storagePermission async {
    return await checkAndRequest(Permission.storage);
  }

  // Location permission
  static Future<bool> get locationPermission async {
    return await checkAndRequest(Permission.location);
  }

  // Notification permission
  static Future<bool> get notificationPermission async {
    return await checkAndRequest(Permission.notification);
  }

  // Microphone permission
  static Future<bool> get microphonePermission async {
    return await checkAndRequest(Permission.microphone);
  }

  // Contacts permission
  static Future<bool> get contactsPermission async {
    return await checkAndRequest(Permission.contacts);
  }

  // Calendar permission
  static Future<bool> get calendarPermission async {
    return await checkAndRequest(Permission.calendar);
  }

  // Sensors permission
  static Future<bool> get sensorsPermission async {
    return await checkAndRequest(Permission.sensors);
  }

  // Bluetooth permission
  static Future<bool> get bluetoothPermission async {
    return await checkAndRequest(Permission.bluetooth);
  }

  // App-specific permission groups

  // Media permissions (camera + photos)
  static Future<Map<Permission, PermissionStatus>> get mediaPermissions async {
    return await requestMultiple([
      Permission.camera,
      Permission.photos,
    ]);
  }

  // File permissions (storage)
  static Future<Map<Permission, PermissionStatus>> get filePermissions async {
    return await requestMultiple([
      Permission.storage,
    ]);
  }

  // Location permissions (fine + coarse)
  static Future<Map<Permission, PermissionStatus>> get locationPermissions async {
    return await requestMultiple([
      Permission.locationWhenInUse,
      Permission.locationAlways,
    ]);
  }

  // Check if all required permissions are granted
  static Future<bool> areAllGranted(List<Permission> permissions) async {
    final statuses = await permissions.request();
    return statuses.values.every((status) => status.isGranted);
  }

  // Get denied permissions
  static Future<List<Permission>> getDeniedPermissions(
      List<Permission> permissions,
      ) async {
    final statuses = await permissions.request();
    return statuses.entries
        .where((entry) => !entry.value.isGranted)
        .map((entry) => entry.key)
        .toList();
  }

  // Check if permission is limited (iOS 14+)
  static Future<bool> isLimited(Permission permission) async {
    final status = await permission.status;
    return status.isLimited;
  }

  // Request with explanation dialog
  static Future<bool> requestWithExplanation(
      Permission permission,
      String title,
      String message,
      ) async {
    final status = await permission.status;

    if (status.isGranted) {
      return true;
    }

    if (status.isDenied) {
      // Show explanation dialog before requesting
      // You can use DialogHelper here
      final result = await permission.request();
      return result.isGranted;
    }

    if (status.isPermanentlyDenied) {
      // Guide user to app settings
      // You can show a dialog with option to open settings
      return false;
    }

    return false;
  }

  // Check permission with custom logic
  static Future<PermissionStatus> checkPermission(Permission permission) async {
    return await permission.status;
  }

  // Check if platform supports the permission
  static bool isPermissionSupported(Permission permission) {
    try {
      // Some permissions might not be available on all platforms
      permission.status;
      return true;
    } catch (e) {
      return false;
    }
  }

  // Get permission display name
  static String getPermissionName(Permission permission) {
    switch (permission) {
      case Permission.camera:
        return 'Camera';
      case Permission.photos:
        return 'Photos';
      case Permission.storage:
        return 'Storage';
      case Permission.location:
        return 'Location';
      case Permission.notification:
        return 'Notifications';
      case Permission.microphone:
        return 'Microphone';
      case Permission.contacts:
        return 'Contacts';
      case Permission.calendar:
        return 'Calendar';
      case Permission.sensors:
        return 'Sensors';
      case Permission.bluetooth:
        return 'Bluetooth';
      default:
        return 'Unknown Permission';
    }
  }

  // Get permission description
  static String getPermissionDescription(Permission permission) {
    switch (permission) {
      case Permission.camera:
        return 'Allows the app to take photos and record videos';
      case Permission.photos:
        return 'Allows the app to access your photo library';
      case Permission.storage:
        return 'Allows the app to read and write files on your device';
      case Permission.location:
        return 'Allows the app to access your location';
      case Permission.notification:
        return 'Allows the app to send you notifications';
      case Permission.microphone:
        return 'Allows the app to record audio';
      case Permission.contacts:
        return 'Allows the app to access your contacts';
      case Permission.calendar:
        return 'Allows the app to access your calendar';
      case Permission.sensors:
        return 'Allows the app to access device sensors';
      case Permission.bluetooth:
        return 'Allows the app to connect to Bluetooth devices';
      default:
        return 'This permission is required for the app to function properly';
    }
  }
}