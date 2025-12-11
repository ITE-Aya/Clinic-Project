import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/core_components/app_text_from_field.dart';
import '../../../../core/core_components/submit_button.dart';
import '../../../../core/validators/app_validator.dart';
import '../components/auth_header.dart';
import '../controller/register/register_controller.dart';
import '../controller/register/register_binding.dart';
import 'login_screen.dart';


class RegisterScreen extends GetView<RegisterController> {
  const RegisterScreen({super.key});

  static const name = '/register';
  static final page = GetPage(
      name: name,
      page: () => const RegisterScreen(),
      binding: RegisterBinding()
  );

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
                        'Register',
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
                      hint: 'first name',
                      icon: const Icon(Icons.person_outline),
                      controller: controller.firstNameController,
                      validator: AppValidator.validateTextLength('first name',2),
                    ),
                    AppTextFormField(
                      hint: 'middle name',
                      icon: const Icon(Icons.person_outline),
                      controller: controller.middleNameController,
                      validator: AppValidator.validateTextLength('middle name',2),
                    ),
                    AppTextFormField(
                      hint: 'last name',
                      icon: const Icon(Icons.person_outline),
                      controller: controller.lastNameController,
                      validator: AppValidator.validateTextLength('last name',2),
                    ),
                    AppTextFormField(
                      hint: 'phone',
                      icon: const Icon(Icons.phone_outlined),
                      controller: controller.phoneController,
                      validator: AppValidator.validatePhoneNumber,
                    ),
                    AppTextFormField(
                      hint: 'address',
                      icon: const Icon(Icons.location_on_outlined),
                      controller: controller.addressController,
                      validator: AppValidator.validateTextLength('address',2),
                    ),
                    AppTextFormField(
                      hint: 'password',
                      icon: const Icon(Icons.lock_outline),
                      isPass: true,
                      controller: controller.passwordController,
                      validator: AppValidator.validateTextLength('password',8),
                    ),
                    AppTextFormField(
                      hint: 'confirm password',
                      icon: const Icon(Icons.lock_outline),
                      isPass: true,
                      controller: controller.confirmPasswordController,
                      validator: AppValidator.validateTextLength('confirm password',8),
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
                        text: 'if you already have an account , you can ',
                        style: TextStyle(fontSize: 17.sp),
                        children: [
                          TextSpan(
                            text: 'login ',
                            style: TextStyle(color: context.theme.primaryColor),
                            recognizer: TapGestureRecognizer()..onTap = ()=> Get.offAllNamed(LoginScreen.name),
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
