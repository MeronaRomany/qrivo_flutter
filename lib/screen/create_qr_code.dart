import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:qrivo/core/config/theme/app_color.dart';

import '../core/config/route_manager.dart';
import '../widgets/input_type_sector.dart';

class CreateQrCode extends StatefulWidget {
  const CreateQrCode({super.key});

  @override
  State<CreateQrCode> createState() => _CreateQrCodeState();
}

class _CreateQrCodeState extends State<CreateQrCode> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController textController = TextEditingController();
  final TextEditingController urlController = TextEditingController();
  bool notSelector = false;
  String? qrData;
  @override
  void dispose() {
    textController.dispose();
    urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      extendBodyBehindAppBar: false,
      resizeToAvoidBottomInset: false,
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        leadingWidth: 40,
        leading: Center(
          child: Image.asset(
            "assets/images/qr_image.png",
            height: 25,
            width: 25,
            fit: BoxFit.contain,
          ),
        ),
        title: Text(
          "create_qr.app_bar_title".tr(),
          style: theme.textTheme.titleLarge?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, RouteName.historyQrCode),
            icon: const Icon(Icons.work_history, color: Colors.black),
          ),
          IconButton(onPressed: () {
            Navigator.pushNamed(context, RouteName.settings);
          }, icon: Icon(Icons.settings,color: Colors.black,))],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          spacing: 18,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10,),
            Text(
              "create_qr.headline".tr(),
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              "create_qr.subtitle".tr(),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.grey700,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 5,),
            InputTypeSelector(
                notSelector: notSelector,
                onTextTap: () {
                  setState(() {
                    notSelector = false;
                  });
                },
                onUrlTap: () {
                  setState(() {
                    notSelector = true;
                  });
                },
              ),

           SizedBox(height: 10,),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  spacing: 15,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("create_qr.enter_content".tr(),style: TextStyle(fontWeight: FontWeight.bold,fontSize:18),),
                    Form(
                      key: formKey,
                      child: TextFormField(
                        controller: notSelector ? urlController : textController,
                        decoration: InputDecoration(
                          hintText: notSelector
                              ? "create_qr.hint_url".tr()
                              : "create_qr.hint_text".tr(),
                          hintStyle: theme.textTheme.titleSmall?.copyWith(
                            color: AppColors.grey300,
                            fontWeight: FontWeight.w600,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 25,
                            horizontal: 18,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(color: AppColors.grey300),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(color: AppColors.grey900),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "create_qr.errors.empty";
                          }
                          if (notSelector) {
                            String patternURL =
                                r'^(https?:\/\/)?([\w-]+\.)+[\w-]{2,}(:\d+)?(\/.*)?$';
                            RegExp regexURL = RegExp(patternURL);

                            if (!regexURL.hasMatch(value.trim())) {
                              return "create_qr.errors.invalid_url".tr();
                            }
                          } else {
                            String patternText = r'^[\u0600-\u06FFa-zA-Z0-9\s]+$';
                            RegExp regexText = RegExp(patternText);
                            if (!regexText.hasMatch(value.trim())) {
                              return "create_qr.errors.invalid_text".tr();
                            }
                          }

                          return null;
                        },
                      ),
                    ),
                    Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: Text("0/500".tr(),style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                          color: AppColors.grey500,
                        ),)),

                    GestureDetector(
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          qrData = notSelector
                              ? urlController.text
                              : textController.text;

                          Navigator.pushNamed(
                            context,
                            RouteName.displayQrCode,
                            arguments: qrData,
                          );
                          if (!mounted) return;
                          textController.clear();
                          urlController.clear();
                          formKey.currentState?.reset();

                        }
                      },
                      child: Container(
                        height: 50,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: AppColors.primary300,
                        ),
                        child: Center(
                          child: Row(
                            spacing:10,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset("assets/images/qr_image.png",height: 25,width: 25,),
                              Center(
                                child: Text(
                                  "create_qr.generate_button".tr(),
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    color: AppColors.primary0,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
