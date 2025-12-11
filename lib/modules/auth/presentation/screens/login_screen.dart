
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/core_components/app_text_from_field.dart';
import '../../../../core/core_components/submit_button.dart';
import '../../../../core/validators/app_validator.dart';
import '../components/auth_header.dart';
import '../controller/login/login_controller.dart';
import '../controller/login/login_binding.dart';
import 'register_screen.dart';

class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  static const name = '/login';
  static final page = GetPage(
      name: name, page: () => const LoginScreen(), binding: LoginBinding());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AuthHeader(),
            Padding(
              padding: EdgeInsets.all(2.5.vmin),
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Login',
                        style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w500,
                            color: context.theme.primaryColor),
                      ),
                    ),
                    SizedBox(
                      height: 2.5.vmin,
                    ),
                    AppTextFormField(
                      hint: 'email',
                      icon: const Icon(Icons.email_outlined),
                      controller: controller.emailController,
                      validator: AppValidator.validateEmail,
                      keyboardType: TextInputType.emailAddress,

                    ),
                    AppTextFormField(
                      hint: 'password',
                      icon: const Icon(Icons.lock_outline),
                      isPass: true,
                      controller: controller.passwordController,
                      validator: AppValidator.validateTextLength('password'),
                    ),
                    SizedBox(
                      height: 5.vmin,
                    ),
                    SubmitButton(
                      onTap: controller.sendData,
                    ),
                    SizedBox(
                      height: 2.5.vmin,
                    ),
                    Text.rich(TextSpan(
                        text: 'if you don\'t have an account , you can ',
                        style: TextStyle(fontSize: 17.sp),
                        children: [
                          TextSpan(
                              text: 'register ',
                              style: TextStyle(color: context.theme.primaryColor),
                              recognizer: TapGestureRecognizer()..onTap = ()=> Get.offAllNamed(RegisterScreen.name),
                          ),
                          const TextSpan(
                            text: 'now.',
                          ),
                        ]))
                  ]
                      .map((e) => Padding(
                            padding: EdgeInsets.symmetric(vertical: 1.25.vmin),
                            child: e,
                          ))
                      .toList(),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
