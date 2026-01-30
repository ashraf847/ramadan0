import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ramadan4/auth/application/app_user_service.dart';
import 'package:ramadan4/auth/application/auth_notifier_provider.dart';
import 'package:ramadan4/core/notifications/requst_notification.dart';
import 'package:ramadan4/core/presentation/Providers/log_in_form_provider.dart';
import 'package:ramadan4/core/presentation/Providers/masseg_provider.dart';
import 'package:ramadan4/auth/application/sign_in_with_google.dart';
import 'package:ramadan4/core/presentation/widgets/buttom_widget.dart';
import 'package:ramadan4/core/presentation/widgets/reactiv_text_input.dart';
import 'package:ramadan4/core/presentation/widgets/reactive_password_input.dart';
import 'package:ramadan4/core/presentation/widgets/text_button_widget.dart';
import 'package:reactive_forms/reactive_forms.dart';
class Login extends ConsumerWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showNotificationPermissionDialog(context);
    });

    var form = ref.read(logInFormProvider);
    final googleService = ref.read(googleServiceProvider);
    final appUserService = ref.read(appUserServiceProvider);

    return Scaffold(
      resizeToAvoidBottomInset: false,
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
              padding: const EdgeInsets.symmetric(horizontal: 50),
              child: ReactiveForm(
                formGroup: form,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ReactiveTextInputWidget(
                      hint: 'الايميل',
                      controllerName: 'email',
                      textInputAction: TextInputAction.next,
                    ),
                    SizedBox(height: 40),
                    ReactivePasswordInputWidget(
                      hint: "كلمة السر",
                      controllerName: "password",
                      showEye: true,
                      textInputAction: TextInputAction.done,
                    ),
                    SizedBox(height: 40),
                    ReactiveFormConsumer(
                      builder: (context, formGroup, child) {
                        return ButtonWidget(
                          text: "تسجيل دخول",
                          onTap: () async {
                            ref.read(massegProvider.notifier).state = true;
                            var email = formGroup.control("email").value;
                            var password = formGroup.control("password").value;
                            try {
                              await ref
                                  .read(authNotifierProvider.notifier)
                                  .signInWithEmailAndPassword(email, password);

                              formGroup.control("email").reset();
                              formGroup.control("password").reset();
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("خطأ في تسجيل الدخول: $e"),
                                ),
                              );
                            }
                          },
                        );
                      },
                    ),
                    SizedBox(height: 20),
                    ButtonWidget(
                      text: "المتابعة باستخدام Google",
                      onTap: () async {
                        try {
                          final user = await googleService.signInWithGoogle();
                          if (user != null) {
                            await appUserService.saveUserIfNotExists(user);
                            context.push("/azan");
                            BotToast.showText(
                              text: "مرحبا بك ${googleService.currentUser?.displayName} في تطبيق مساعد رمضان",
                              contentColor: Theme.of(context).colorScheme.primary,
                              textStyle: TextStyle(
                                color: Theme.of(context).colorScheme.secondary,
                                fontSize: 20,
                              ),
                              duration: Duration(seconds: 5),
                              borderRadius: BorderRadius.all(
                                Radius.circular(25),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("تم إلغاء تسجيل الدخول")),
                            );
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("خطأ في تسجيل الدخول باستخدام Google: $e"),
                            ),
                          );
                        }
                      },
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "ليس لديك حساب؟",
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                        TextButtonWidget(
                          text: "تسجيل",
                          onTap: () {
                            context.push("/signup");
                          },
                          foregroundColor: Theme.of(context).colorScheme.scrim,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

}