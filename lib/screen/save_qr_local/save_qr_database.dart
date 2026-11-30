import 'dart:async';
import 'dart:typed_data';

import 'package:floor/floor.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:qrivo/screen/save_qr_local/save_qrDAO.dart';
import 'package:qrivo/screen/save_qr_local/save_qr_entity.dart';

part 'save_qr_database.g.dart';

@Database(version: 1, entities: [SaveQrEntity])
abstract class SaveQrDatabase extends FloorDatabase {
  SaveQrDao get saveQrDao;
}