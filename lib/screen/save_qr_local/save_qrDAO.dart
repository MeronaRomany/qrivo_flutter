
import 'package:floor/floor.dart';
import 'package:qrivo/screen/save_qr_local/save_qr_entity.dart';

@dao
abstract class SaveQrDao {
  @Query('SELECT * FROM SaveQrEntity ORDER BY createdAt DESC')
  Future<List<SaveQrEntity>> findAllSaveQr();

  @insert
  Future<void> insertSaveQr(SaveQrEntity qrEntity);

  @delete
  Future<void> deleteSaveQr(SaveQrEntity qrEntity);
}