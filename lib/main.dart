
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'core/core_components/themes/app_theme.dart';
import 'core/navigation/app_pages.dart';
import 'core/storage/storage_handler.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await StorageHandler.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
        builder: (_,__,___) =>
            GetMaterialApp(
              debugShowCheckedModeBanner: false,
              getPages: AppPages.pages,
              theme: AppTheme().lightTheme,
            )
    );
  }
}
