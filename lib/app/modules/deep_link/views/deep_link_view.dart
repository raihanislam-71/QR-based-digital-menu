import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../controllers/deep_link_controller.dart';
import 'widgets/scanner_overlay.dart';

class DeepLinkView extends GetView<DeepLinkController> {
  const DeepLinkView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<DeepLinkController>(
        id: 'scanner',
        builder: (ctrl) {
          return Stack(
            children: [
              MobileScanner(
                controller: ctrl.scannerController,
                onDetect: (capture) {
                  for (final barcode in capture.barcodes) {
                    ctrl.onQRScanned(barcode.rawValue);
                  }
                },
              ),
              const ScannerOverlay(),
            ],
          );
        },
      ),
    );
  }
}
