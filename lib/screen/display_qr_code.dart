import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:qrivo/screen/view_model/on_save_pressed.dart';
import 'package:qrivo/screen/view_model/printer_qr_image.dart';
import 'package:qrivo/screen/view_model/save_qr.dart';
import 'package:qrivo/screen/view_model/share_qr.dart';

import '../widgets/save_share_container.dart';

class DisplayQrCode extends StatelessWidget {
  const DisplayQrCode({super.key});

  @override
  Widget build(BuildContext context) {
    final qrData = ModalRoute.of(context)?.settings.arguments as String? ?? '';
    final printer = PrinterQrImage(qrData: qrData);

    final saveQr = SaveQr(printerQrImage: printer);

    final shareQr = ShareQr(printerQrImage: printer);

    return SafeArea(
      child: Scaffold(
        extendBodyBehindAppBar: false,
        resizeToAvoidBottomInset: false,
        appBar: AppBar(title: Text('display_qr.app_bar_title'.tr())),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            spacing: 20,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  height: 300,
                  width: double.infinity,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  child: Center(
                    child: QrImageView(
                      data: qrData,
                      version: QrVersions.auto,
                      size: 200,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () async {
                  OnSavePressed.show(context, qrData,printer,saveQr);
                },
                child: SaveShareContainer(
                  title: "display_qr.save_button".tr(),
                  icon: Icons.download,
                ),
              ),
              GestureDetector(
                onTap: () async {
                  await shareQr.shareQr();
                },
                child: SaveShareContainer(
                  title: "display_qr.share_button".tr(),
                  icon: Icons.share,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
