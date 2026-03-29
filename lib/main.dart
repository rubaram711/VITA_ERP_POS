import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:vita_pos/Screens/Home/roles_page.dart';
import 'package:vita_pos/Screens/Home/select_pos_page.dart';
import 'package:vita_pos/translation/localization/locale_service.dart';
import 'package:vita_pos/translation/localization/localization.dart';
import 'Backend/Sessions/get_open_session_id.dart';
import 'Binding/binding.dart';
import 'Controllers/auth_controller.dart';
import 'Controllers/theme_controller.dart';
import 'Locale_Memory/save_user_info_locally.dart';
import 'Screens/Authorization/sign_up_screen.dart';
import 'Screens/Home/home_page.dart';
import 'Services/dio_service.dart';
import 'const/app_theme.dart';

var id='';
var roleId='';
var posTerminalId='';
var currentSessionId='';
getInfoFromPref() async{
  id=await getIdFromPref();
  if(id!='') {
    roleId=await getRoleIdFromPref();
    posTerminalId=await getPosTerminalIdFromPref();

    var session=await getOpenSessionId();
    if(session['success'] == true && session['data']!=null) {
        currentSessionId = '${session['data']['id']}';
    }
  }
}



Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Locale? savedLocale = await LocaleService.getSavedLocale();
  await GetStorage.init();
  Get.put(AuthController(), permanent: true);
  Get.put(DioService(), permanent: true);

  runApp(  MyApp(savedLocale: savedLocale));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, this.savedLocale});
  final Locale? savedLocale;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final themeController = Get.put(ThemeController());

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: MyBinding(),
      scrollBehavior: MyCustomScrollBehavior(),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeController.currentThemeMode,
      translations: AppLocalization(),
      locale: widget.savedLocale ?? const Locale('en'),
      fallbackLocale: const Locale('en'),
      home: const RootDecider(),
      // home: id==''
      // ?const SignInScreen()
      // :posTerminalId==''?
      //     const SelectPosPage()
      //     :roleId=='' //currentSessionId==''
      //     ?  const RolesPage()//SessionsOptions()
      //     : currentSessionId==''?const SessionsOptions():const HomePage(),
    );
  }
}


class MyCustomScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
  };
}


class RootDecider extends StatelessWidget {
  const RootDecider({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();

    if (!auth.isLoggedIn) {
      return const SignInScreen();
    }

    if (!auth.hasSelectedPos) {
      return const SelectPosPage();
    }

    if (!auth.hasSelectedRole) {
      return const RolesPage();
    }

    return const HomePage();
  }
}