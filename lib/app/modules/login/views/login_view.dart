import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/modules/login/controllers/login_controller.dart';

class LoginView extends StatefulWidget {
  @override
  _MyCustomLoginUIState createState() => _MyCustomLoginUIState();
}

class _MyCustomLoginUIState extends State<LoginView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    _animation = Tween<double>(begin: .7, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.ease,
      ),
    )
      ..addListener(
        () {
          setState(() {});
        },
      )
      ..addStatusListener(
        (status) {
          if (status == AnimationStatus.completed) {
            _controller.reverse();
          } else if (status == AnimationStatus.dismissed) {
            _controller.forward();
          }
        },
      );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double _width = MediaQuery.of(context).size.width;
    double _height = MediaQuery.of(context).size.height;
    final LoginController loginController = Get.put(LoginController());
    String email = loginController.emailController.text;
    String password = loginController.passwordController.text;

    return Scaffold(
      backgroundColor: AppColors.waveGreenColor,
      body: ScrollConfiguration(
        behavior: MyBehavior(),
        child: SingleChildScrollView(
          child: SizedBox(
            height: _height,
            child: Column(
              children: [
                Expanded(child: SizedBox()),
                Expanded(
                  flex: 9,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        'sign_in'.tr,
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w600,
                          color: AppColors.waveWhiteColor,
                        ),
                      ),
                      Image.asset('assets/images/logo_wave.png'),
                      // component1(Icons.account_circle_outlined, 'User name...',
                      //     false, false),
                      // component(
                      //   Icons.email_outlined,
                      //   'Email...',
                      //   false,
                      //   true,
                      //   loginController.emailController,
                      // ),
                      // component(
                      //   Icons.lock_outline,
                      //   'Password...',
                      //   true,
                      //   false,
                      //   loginController.passwordController,
                      // ),

                      component(
                        Icons.email_outlined,
                        'Email...',
                        false,
                        true,
                        loginController.emailController,
                      ),
                      component(
                        Icons.lock_outline,
                        'mpd'.tr,
                        true,
                        false,
                        loginController.passwordController,
                        passwordVisible: loginController.isPasswordVisible,
                        toggleVisibility:
                            loginController.togglePasswordVisibility,
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          RichText(
                            text: TextSpan(
                              text: 'fp'.tr,
                              style: TextStyle(
                                  color: Colors.white.withOpacity(.7),
                                  fontSize: 14),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  HapticFeedback.lightImpact();
                                  Fluttertoast.showToast(msg: 'fp'.tr);
                                },
                            ),
                          ),
                          SizedBox(width: _width / 10),
                          RichText(
                            text: TextSpan(
                              text: 'enroll'.tr,
                              style: TextStyle(
                                  color: Colors.white.withOpacity(.7),
                                  fontSize: 14),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  HapticFeedback.lightImpact();
                                  Fluttertoast.showToast(
                                    msg: 'enroll'.tr,
                                  );
                                },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Stack(
                    children: [
                      Center(
                        child: Container(
                          margin: EdgeInsets.only(bottom: _width * .07),
                          height: _width * .7,
                          width: _width * .7,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                AppColors.waveGreenColor,
                                Colors.transparent,
                                Color(0xff09090A),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                      ),
                      Center(
                        child: Transform.scale(
                          scale: _animation.value,
                          child: InkWell(
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () {
                              HapticFeedback.lightImpact();
                              if (email.isEmpty && password.isEmpty) {
                                Fluttertoast.showToast(
                                  msg: 'fill_all_fields'.tr,
                                );
                                return;
                              } else if (!GetUtils.isEmail(email)) {
                                Fluttertoast.showToast(
                                  msg: 'enter_valid_email'.tr,
                                );
                                return;
                              } else if (password.length < 4) {
                                Fluttertoast.showToast(
                                  msg: 'least_mdp'.tr,
                                );
                                return;
                              } else {
                                // Call the login function from the controller
                                loginController.login(email, password);
                                Fluttertoast.showToast(
                                  msg: 'logged_in'.tr,
                                );
                              }
                            },
                            child: Container(
                              height: _width * .2,
                              width: _width * .2,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.blackWaveColor,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                'sign_in'.tr,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget component(
    IconData icon,
    String hintText,
    bool isPassword,
    bool isEmail,
    TextEditingController controller, {
    RxBool? passwordVisible,
    VoidCallback? toggleVisibility,
  }) {
    double _width = MediaQuery.of(context).size.width;

    Widget buildInputField(bool isVisible) {
      return TextFormField(
        controller: controller,
        style: TextStyle(color: AppColors.waveWhiteColor),
        obscureText: isPassword ? !isVisible : false,
        keyboardType: isEmail ? TextInputType.emailAddress : TextInputType.text,
        decoration: InputDecoration(
          prefixIcon: Icon(
            icon,
            color: Colors.white.withOpacity(.9),
          ),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    isVisible ? Icons.visibility : Icons.visibility_off,
                    color: Colors.white.withOpacity(.9),
                  ),
                  onPressed: toggleVisibility,
                )
              : null,
          border: InputBorder.none,
          hintMaxLines: 1,
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: 14,
            color: Colors.white.withOpacity(.9),
          ),
        ),
      );
    }

    return Container(
      height: _width / 8,
      width: _width / 1.22,
      alignment: Alignment.center,
      padding: EdgeInsets.only(right: _width / 30),
      decoration: BoxDecoration(
        color: AppColors.blackWaveColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: isPassword && passwordVisible != null
          ? Obx(() => buildInputField(passwordVisible.value))
          : buildInputField(true),
    );
  }
}

class MyBehavior extends ScrollBehavior {
  Widget buildViewportChrome(
      BuildContext context, Widget child, AxisDirection axisDirection) {
    return child;
  }
}
