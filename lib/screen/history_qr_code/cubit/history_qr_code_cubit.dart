import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../main.dart';
import '../../save_qr_local/save_qrDAO.dart';
import '../../save_qr_local/save_qr_entity.dart';

part 'history_qr_code_state.dart';

class HistoryQrCodeCubit extends Cubit<HistoryState> {
  HistoryQrCodeCubit() : super(const HistoryState());

  Future<void> fetchQrCodes() async {
    emit(state.copyWith(status: HistoryStatus.loading));
    try {
      final items = await database.saveQrDao.findAllSaveQr();
      emit(state.copyWith(status: HistoryStatus.success, items: items));
    } catch (e) {
      emit(state.copyWith(status: HistoryStatus.failure, error: e.toString()));
    }

    }
    Future<void> deleteQrCode(SaveQrEntity qrEntity) async {
      await database.saveQrDao.deleteSaveQr(qrEntity);
      final items = await database.saveQrDao.findAllSaveQr();
      emit(state.copyWith(items: items));
    }
  void toggleSearch() {
    if (state.isSearching) {
      emit(state.copyWith(isSearching: false, query: ''));
    } else {
      emit(state.copyWith(isSearching: true));
    }
  }

  void search(String query) {
    emit(state.copyWith(query: query.trim()));
  }



  }


