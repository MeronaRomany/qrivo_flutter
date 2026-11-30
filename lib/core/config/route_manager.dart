import 'package:flutter/cupertino.dart';

import '../../screen/create_qr_code.dart';
import '../../screen/display_qr_code.dart';
import '../../screen/history_qr_code/view/save_qr_code_view.dart';
import '../../screen/setting/view/settings.dart';

class RouteManager{
  static Map<String,WidgetBuilder> route={
    RouteName.createQrCode:(context)=>CreateQrCode(),
    RouteName.displayQrCode:(context)=>DisplayQrCode(),
    RouteName.historyQrCode:(context)=>SaveQrCodeView(),
     RouteName.settings:(context)=>Settings(),

  };



}
class RouteName{
  static String createQrCode="createQrCode";
  static String displayQrCode="displayQrCode";
  static String historyQrCode="historyQrCode";
  static String settings="settings";

}

