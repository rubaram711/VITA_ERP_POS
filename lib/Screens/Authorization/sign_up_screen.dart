import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../Backend/login_api.dart';
import '../../Widgets/custom_snak_bar.dart';
import '../../const/Sizes.dart';
import '../../const/colors.dart';
import '../Home/select_pos_page.dart';
import 'package:vita_pos/Controllers/theme_controller.dart';
import 'package:vita_pos/const/string_extensions.dart';
import '../../Controllers/auth_controller.dart';
import '../../Models/Auth/login_model.dart';


// --- New Design Colors ---
const Color kPrimaryPurple = Primary.primary;
const Color kLightPurpleBg = Color(0xFFF3E5F5);
const Color kInputFill = Color(0xFFF8F5FA); // Very light purple for inputs
const Color kInputBorder = Color(0xFFD1C4E9);

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  ThemeController themeController=Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ScreenTypeLayout.builder(
        breakpoints: const ScreenBreakpoints(
          tablet: 600,
          desktop: 950,
          watch: 300,
        ),
        mobile: (p0) => SingleChildScrollView(
          child: Column(
            children: [
              const SignForm(isDesktop: false),
            ],
          ),
        ),
        tablet: (p0) => Center(
          child: SingleChildScrollView(
            child: SizedBox(
              width: 600,
              child: const SignForm(isDesktop: false),
            ),
          ),
        ),
        desktop: (p0) => Stack(
          alignment: AlignmentGeometry.centerLeft,
          children: [
            // Right Side: 3D Illustration
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: Image.asset(
                themeController.isDarkMode.value
                    ?'assets/images/bg_login_dark.png'
                    : 'assets/images/bg_login_dark.png',
                fit: BoxFit.cover,
              ),
            ),
            // Left Side: Login Form
            Column(
              children: [
                Image.asset('assets/images/VITA.png', width:
                400 ,
                    height: 250),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.5,
                  child: Center(
                    // color: Colors.white,
                    child: SingleChildScrollView(
                      child: const SignForm(isDesktop: true),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

TextEditingController emailController = TextEditingController();
TextEditingController passwordController = TextEditingController();

class SignForm extends StatefulWidget {
  const SignForm({super.key, required this.isDesktop});
  final bool isDesktop;

  @override
  State<SignForm> createState() => _SignFormState();
}

class _SignFormState extends State<SignForm> {
  final _formKey = GlobalKey<FormState>();
  final focus = FocusNode();
  bool showPassword = false;

  // Custom Input Decoration for the "Glass/Clean" look
  InputDecoration _buildInputDecoration(String hint, IconData icon) {
    return InputDecoration(
      filled: true,
      fillColor: kInputFill,
      prefixIcon: Icon(icon, color: kPrimaryPurple.withAlpha((0.5 * 255).toInt())),
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: kInputBorder, width: 1),
        borderRadius: BorderRadius.circular(15),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: kPrimaryPurple, width: 1.5),
        borderRadius: BorderRadius.circular(15),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.redAccent, width: 1),
        borderRadius: BorderRadius.circular(15),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.red, width: 1.5),
        borderRadius: BorderRadius.circular(15),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double width = widget.isDesktop
        ? MediaQuery.of(context).size.width * 0.28
        : MediaQuery.of(context).size.width * 0.85;

    return Container(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Section
            // Text(
            //   "SIGN IN",
            //   style: TextStyle(
            //     fontSize: 32,
            //     fontWeight: FontWeight.w800,
            //     color: Primary.primary,
            //     letterSpacing: 1.2,
            //   ),
            // ),
            ShaderMask(
              shaderCallback: (bounds) {
                return const LinearGradient(
                  colors: [
                    // Color(0xFF00C6FF),
                    Color(0xFF0072FF),
                    Color(0xFF9D00C6),
                    Color(0xFF6F00BB)
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  tileMode: TileMode.mirror,
                ).createShader(bounds);
              },
              blendMode: BlendMode.srcIn,
              child: Text(
                "sign_in".tr.toUpperCase(),
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 4.0,
                ),
              ),
            ),
            gapH10,
            Text(
              "Welcome to VITA, please enter your details.",
              style: TextStyle(
                fontSize: 14,
                color: Colors.white,
                height: 1.5,
              ),
            ),

            gapH40,

            // Email Field
            SizedBox(
              width: width,
              child: TextFormField(
                controller: emailController,
                cursorColor: kPrimaryPurple,
                style: const TextStyle(color: Colors.black87),
                decoration: _buildInputDecoration(
                  "email".tr,
                  Icons.email_outlined,
                ),
                onFieldSubmitted: (value) {
                  FocusScope.of(context).requestFocus(focus);
                },
                validator: (String? value) {
                  if (value!.isEmpty) {
                    return 'email is required';
                  } else if (!value.trim().isValidEmail) {
                    return 'Invalid email';
                  }
                  return null;
                },
                onChanged: (value) {},
              ),
            ),

            gapH20,

            // Password Field
            SizedBox(
              width: width,
              child: TextFormField(
                focusNode: focus,
                controller: passwordController,
                cursorColor: kPrimaryPurple,
                obscureText: !showPassword,
                style: const TextStyle(color: Colors.black87),
                decoration:
                _buildInputDecoration(
                  "password".tr,
                  Icons.lock_outline,
                ).copyWith(
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        showPassword = !showPassword;
                      });
                    },
                    icon: Icon(
                      showPassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                      color: kPrimaryPurple.withAlpha((0.5 * 255).toInt()),
                      size: 20,
                    ),
                  ),
                ),
                onFieldSubmitted: (value) async {
                  // ... (Logic kept same as original) ...
                  await _handleLogin();
                },
                validator: (String? value) {
                  if (value!.isEmpty) {
                    return 'password is required';
                  }
                  return null;
                },
                onChanged: (value) {},
              ),
            ),

            gapH40,

            // Gradient Button
            InkWell(
              onTap: () async {
                await _handleLogin();
              },
              borderRadius: BorderRadius.circular(15),
              child: Container(
                width: width,
                height: 50,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF8E2DE2), // Light Purple
                      Color(0xFF4A00E0), // Deep Purple
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF4A00E0).withAlpha((0.3 * 255).toInt()),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    "sign_in".tr.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Extracted Logic to keep build method clean
  Future<void> _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      var res = await login(emailController.text, passwordController.text);
      final loginResponse = LoginResponse.fromJson(res);
      if (loginResponse.success == true) {

        Get.find<AuthController>().loginSuccess(loginResponse.data!);
        Get.offAll(() => const SelectPosPage());
      } else {
        CommonWidgets.snackBar('error', loginResponse.message ?? 'Unknown error');
      }
    }
  }
}





//    if (res['data']['user']['posTerminal'] == null) {
//                             // ignore: use_build_context_synchronously
//                             Navigator.pushReplacement(context,
//                                 MaterialPageRoute(
//                                     builder: (BuildContext context) {
//                               return const SelectPosPage();
//                             }));
//                           } else {
//                             // ignore: use_build_context_synchronously
//                             Navigator.pushReplacement(context,
//                                 MaterialPageRoute(
//                                     builder: (BuildContext context) {
//                               return const RolesPage();
//                             }));
//                           }