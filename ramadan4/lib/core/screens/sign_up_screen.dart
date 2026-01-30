// ignore_for_file: prefer_const_constructors, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:ramadan4/auth/application/auth_notifier_provider.dart';
import 'package:ramadan4/auth/domin/app_user.dart';
import 'package:reactive_forms/reactive_forms.dart';
import '../presentation/widgets/buttom_widget.dart';
import '../presentation/widgets/reactiv_text_input.dart';
import '../presentation/widgets/reactive_password_input.dart';
import '../presentation/Providers/sign_up_form_provider.dart';

class SignUpScreen extends ConsumerWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var form = ref.read(signUpFormProvider);

    return Scaffold(
      resizeToAvoidBottomInset:
          false, 
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/login.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: SingleChildScrollView(
                child: ReactiveForm(
                  formGroup: form,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Gap(100),
                      ReactiveTextInputWidget(
                        hint: 'اسم المستخدم',
                        controllerName: 'userName',
                        textInputAction: TextInputAction.next,
                      ),
                      Gap(20),
                      ReactiveTextInputWidget(
                        hint: 'الايميل',
                        controllerName: 'email',
                        textInputAction: TextInputAction.next,
                      ),
                      Gap(20),
                      ReactivePasswordInputWidget(
                        hint: "كلمة السر",
                        controllerName: "password",
                         showEye: true,
                      textInputAction: TextInputAction.done,
                      ),
                      Gap(40),
                      ReactiveFormConsumer(
                        builder: (context, formGroup, child) {
                          return ButtonWidget(
                            text: "انشاء حساب",
                            onTap: () {
                              var userName =
                                  formGroup.control('userName').value;
                              var email = formGroup.control('email').value;
                              var password =
                                  formGroup.control('password').value;
                              ref
                                  .read(authNotifierProvider.notifier)
                                  .createUserWithEmailAndPassword(
                                    email,
                                    password,
                                    AppUser(
                                      name: userName,
                                      email: email,
                                     
                                    ),
                                  )
                                  
                                   .then(
                                  (value) {
                                    if (value != null) {
                                      formGroup.reset();
                                      context.go('/login');
                                    }
                                  },
                                );
                            },
                          );
                        },
                      ),
                      Gap(20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
