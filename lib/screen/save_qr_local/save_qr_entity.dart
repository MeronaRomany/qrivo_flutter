
import 'dart:typed_data';

import 'package:floor/floor.dart';

@entity
class SaveQrEntity {
  @PrimaryKey(autoGenerate: true)
  final int? id;
  final Uint8List qrImage;
  final String qrTitle;
  final String qrContent;
  final int createdAt;


  SaveQrEntity({required this.id, required this.qrImage, required this.qrTitle, required this.qrContent,required this.createdAt});
}