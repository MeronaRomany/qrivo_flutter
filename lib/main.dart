import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrivo/core/config/route_manager.dart';
import 'package:qrivo/screen/history_qr_code/cubit/history_qr_code_cubit.dart';
import 'package:qrivo/screen/save_qr_local/save_qr_database.dart';

import 'core/config/theme/theme_data/theme_data_dark.dart';
import 'core/config/theme/theme_data/theme_data_light.dart';

Future<void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  await initDatabase();

  runApp(EasyLocalization(
    supportedLocales: const [Locale('en'), Locale('ar')],
    path: 'assets/translations',
    fallbackLocale: const Locale('en'),
    startLocale: const Locale('ar'),     child: BlocProvider(create: (BuildContext context)=>HistoryQrCodeCubit()..fetchQrCodes(),
    child: const MyApp()),
  ));
}
Future<void> initDatabase() async {

  String dbPath='qr.db';
  database = await $FloorSaveQrDatabase.databaseBuilder(dbPath).build();
}
late final SaveQrDatabase database;


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      theme: getLightTheme(),
      darkTheme: getDarkTheme(),
      themeMode: ThemeMode.light,
    initialRoute: RouteName.createQrCode,
    routes: RouteManager.route,
    );
  }
}

