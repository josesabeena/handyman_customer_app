import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'common/constant.dart';
import 'route/app_routes.dart';
import 'route/route_path.dart';
import 'theme/colors.dart';
import 'theme/sizeConfig.dart';

/// Entry point of the application.
void main() {
  runApp(const MyApp());
}

/// The root widget of the application.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppRoot();
  }
}

/// AppRoot ensures SizeConfig is initialized only once.
class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      SizeConfig().init(context);
      _initialized = true;
    }
  }

  final SystemUiOverlayStyle _overlayStyle =
      SystemUiOverlayStyle.light; // 👈 light  icons for Dark  background

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: _overlayStyle,

      child: GetMaterialApp(
        title: AppData.appName,

        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: AppColor.maincolor),
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.white, // or your preferred background
        ),

        debugShowCheckedModeBanner: false,
        initialRoute: RoutePath.splash,
        onGenerateRoute: AppRoute.generateRoute,
      ),
    );
  }
}
