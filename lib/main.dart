import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tps/screens/Screens.dart';
import 'package:tps/screens/splash/SplashScreen.dart';
import 'package:upgrader/upgrader.dart';

Future<void> main() async {
  String route = SplashScreen.name;
  await dotenv.load(fileName: ".env");
  runApp(MyApp(route: route));
}

class MyApp extends StatelessWidget {
  const MyApp({
    Key? key,
    required this.route,
  }) : super(key: key);

  final String route;

  @override
  Widget build(BuildContext context) {
    return UpgradeAlert(
      upgrader: Upgrader(
        // canDismissDialog: false,
        // showLater: false,
        // showIgnore: false,
        // showReleaseNotes: false,
        debugLogging: true,
      ),
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: false,
        child: GetMaterialApp(
          title: 'Third Party Security',
          debugShowCheckedModeBanner: false,
          getPages: pages,
          initialRoute: route,
          // themeMode: mode,
          // theme: lightTheme,
          // darkTheme: darkTheme,
          // defaultTransition: Transition.native,
          builder: EasyLoading.init(),
          // theme: ThemeData(
          //   colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          //   useMaterial3: true,
          // ),
          // home: const MyHomePage(title: 'Flutter Demo Home Page'),
        ),
      ),
    );
  }
}
