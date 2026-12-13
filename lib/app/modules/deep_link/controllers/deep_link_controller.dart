import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../config/app_constants.dart';
import '../../../routes/app_routes.dart';

class DeepLinkController extends GetxController {
  final AppLinks _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;

  bool isScanned = false;

  final MobileScannerController scannerController = MobileScannerController(
    autoStart: false,
    formats: const [BarcodeFormat.qrCode],
  );

  @override
  void onInit() {
    super.onInit();
    _initDeepLinks();

    Future.delayed(const Duration(milliseconds: 100), () async {
      try {
        await scannerController.start();
      } catch (e) {
        debugPrint("Scanner start error: $e");
      }
    });
  }

  Future<void> _initDeepLinks() async {
    _linkSubscription = _appLinks.uriLinkStream.listen((uri) {
      onQRScanned(uri.toString());
    });

    final initialLink = await _appLinks.getInitialLink();
    if (initialLink != null) {
      onQRScanned(initialLink.toString());
    }
  }

  Future<void> onQRScanned(String? code) async {
    if (isScanned || code == null) return;

    try {
      final Uri uri = Uri.parse(code);
      if (uri.queryParameters.containsKey('table')) {
        final String? tableNo = uri.queryParameters['table'];
        if (tableNo != null) {
          isScanned = true;
          update(['scanner']);

          await scannerController.stop();

          final prefs = await SharedPreferences.getInstance();
          await prefs.setString(AppConstants.prefSelectedTable, tableNo);
          debugPrint("Table $tableNo saved!");

          Get.offNamed(AppRoutes.home);
        }
      }
    } catch (e) {
      debugPrint("Invalid QR/Link: $e");
      isScanned = false;
      update(['scanner']);
    }
  }

  @override
  void onClose() {
    _linkSubscription?.cancel();
    scannerController.dispose();
    super.onClose();
  }
}
