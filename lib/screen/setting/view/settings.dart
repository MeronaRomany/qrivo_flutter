import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';

    return Scaffold(
      appBar: AppBar(title: Text('settings.title'.tr())),
      body: SafeArea(
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.language),
              title: Text('settings.language'.tr()),
              subtitle: Text(
                isArabic ? 'settings.arabic'.tr() : 'settings.english'.tr(),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _showLanguageDialog(context),
            ),
            ListTile(
              leading: const Icon(Icons.palette_outlined),
              title: Text('settings.theming'.tr()),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // TODO: تغيير الثيم
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return SimpleDialog(
          title: Text('settings.choose_language'.tr()),
          children: [
            RadioGroup<String>(
              groupValue: context.locale.languageCode,
              onChanged: (value) async {
                if (value == null) return;
                await context.setLocale(Locale(value));
                if (dialogContext.mounted) Navigator.pop(dialogContext);
              },
              child: Column(
                children: [
                  RadioListTile<String>(
                    value: 'ar',
                    title: Text('settings.arabic'.tr()),
                  ),
                  RadioListTile<String>(
                    value: 'en',
                    title: Text('settings.english'.tr()),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }}