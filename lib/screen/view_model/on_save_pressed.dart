import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrivo/screen/history_qr_code/cubit/history_qr_code_cubit.dart';
import 'package:qrivo/screen/view_model/printer_qr_image.dart';
import 'package:qrivo/screen/view_model/save_qr.dart';

import '../../core/config/route_manager.dart';
import '../../main.dart';
import '../save_qr_local/save_qr_entity.dart';

class OnSavePressed {
  static Future<void> show(
    BuildContext context,
    String qrContent,
    PrinterQrImage printer,
    SaveQr saveQr,
  ) async {
    // الـ controller جوه الـ dialog نفسه، فمفيش dispose يدوي هنا
    final title = await showDialog<String>(
      context: context,
      builder: (_) => const _TitleDialog(),
    );
    if (title == null) return; // المستخدم لغى

    try {
      final bytes = await printer.generateQrImage();

      // فشل الحفظ في المعرض ما يمنعش الحفظ في الـ database
      try {
        await saveQr.saveQr();
      } catch (e) {
        debugPrint('GALLERY SAVE ERROR: $e');
      }

      await database.saveQrDao.insertSaveQr(
        SaveQrEntity(
          qrContent: qrContent,
          qrTitle: title,
          createdAt: DateTime.now().millisecondsSinceEpoch,
          qrImage: bytes,
          id: null,
        ),
      );
      debugPrint('inserted OK');
    } catch (e, st) {
      debugPrint('SAVE ERROR: $e\n$st');
      return;
    }

    if (!context.mounted) return;

    // الـ Cubit فوق التطبيق، فلازم نحدّثه بعد الحفظ
    await context.read<HistoryQrCodeCubit>().fetchQrCodes();

    if (!context.mounted) return;
    Navigator.pushReplacementNamed(context, RouteName.historyQrCode);
  }
}

class _TitleDialog extends StatefulWidget {
  const _TitleDialog();

  @override
  State<_TitleDialog> createState() => _TitleDialogState();
}

class _TitleDialogState extends State<_TitleDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose(); // بيتنده بعد ما الـ dialog يتشال فعلًا
    super.dispose();
  }

  void _submit() {
    final t = _controller.text.trim();
    if (t.isEmpty) return;
    Navigator.pop(context, t);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('save_dialog.title'.tr()),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _submit(),
        decoration:  InputDecoration(hintText: 'save_dialog.hint'.tr()),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child:  Text('save_dialog.cancel'.tr()),
        ),
        TextButton(onPressed: _submit, child:  Text('save_dialog.save'.tr())),
      ],
    );
  }
}
