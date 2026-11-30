import 'package:gal/gal.dart';
import 'package:qrivo/screen/view_model/printer_qr_image.dart';

class SaveQr {
  final PrinterQrImage printerQrImage;

  SaveQr({required this.printerQrImage});
  Future<void> saveQr() async {
    final bytes = await printerQrImage.generateQrImage();

    await Gal.putImageBytes(
      bytes,
      name: 'my_qr_code',
    );
  }
}