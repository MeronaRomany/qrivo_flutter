import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class PrinterQrImage {
  String qrData;
  PrinterQrImage({required this.qrData});

  Future<Uint8List> generateQrImage({
    double size = 600,
    double padding = 40,
  }) async {
    final painter = QrPainter(
      data: qrData,
      version: QrVersions.auto,
      gapless: true,
    );

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);

    // خلفية بيضا
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size, size),
      Paint()..color = Colors.white,
    );

    // الـ QR جوه هامش أبيض
    canvas.translate(padding, padding);
    painter.paint(canvas, Size(size - padding * 2, size - padding * 2));

    final image = await recorder.endRecording().toImage(size.toInt(), size.toInt());
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    return data!.buffer.asUint8List();
  }
}