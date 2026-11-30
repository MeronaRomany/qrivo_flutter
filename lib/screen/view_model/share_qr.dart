import 'package:qrivo/screen/view_model/printer_qr_image.dart';
import 'package:share_plus/share_plus.dart';
class ShareQr {
   PrinterQrImage printerQrImage;
  ShareQr({required this.printerQrImage});
  Future<void> shareQr() async {
    final bytes = await printerQrImage.generateQrImage();

    await SharePlus.instance.share(
      ShareParams(
        files: [
          XFile.fromData(
            bytes,
            mimeType: 'image/png',
          ),
        ],
        fileNameOverrides: ['my_qr_code.png'],
      ),
    );
  }
}