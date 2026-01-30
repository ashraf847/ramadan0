import 'package:bot_toast/bot_toast.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ramadan4/auth/application/app_user_service.dart' show AppUserService, appUserServiceProvider;
import 'package:ramadan4/auth/application/auth_service.dart' show AuthService, authServiceProvider;
import 'package:ramadan4/auth/domin/app_user.dart' show AppUser;
import 'package:shared_preferences/shared_preferences.dart';


class AuthNotifier extends StateNotifier<AppUser?> {
  final AuthService authService;
  final AppUserService appUserServices;

  AuthNotifier(this.authService, this.appUserServices) : super(null) {
    authService.authStateChanges.listen(
      (user) async {
        if (user == null) {
          state = null;
        } else {
          state = await appUserServices.getAccountByEmail(user.email ?? "-");
        }
 
      },
    );
  }

  Future<UserCredential?> createUserWithEmailAndPassword(
    String email,
    String password,
    AppUser appUser,
  ) async {
    try {
      BotToast.showLoading();
      final credentials = await authService.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await appUserServices.createAccount(
        appUser.copyWith(id: credentials?.user?.uid ?? ""),
      );
      BotToast.closeAllLoading();

      return credentials;
    } catch (e) {
      BotToast.closeAllLoading();
      if (e
          .toString()
          .contains("The email address is already in use by another account")) {
        BotToast.showText(text: "Email already in use");
      } else {
        BotToast.showText(text: "Error");
      }
      return null;
    }
  }

  Future<void> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      BotToast.showLoading();
      await authService.signInWIthEmailANdPass(
        email: email,
        password: password,
      );

        state = await appUserServices.getAccountByEmail(email);
        final prefs = SharedPreferencesAsync();
        await prefs.setString("userId", state?.id ?? "");
        await authService.saveFCMToken(state?.id ?? "");
        BotToast.closeAllLoading();
    } catch (e) {
      BotToast.closeAllLoading();
      BotToast.showText(text: "Email or password are wrong");
    }
  }

  Future<void> logOut() async {
    await authService.signOut();
  }

  Future<void> resetPassword(
    String email,
  ) async {
    try {
      BotToast.showLoading();
      await authService.resetPassword(
        email: email,
      );
      BotToast.showText(text: "Password changing email has been sent");
      BotToast.closeAllLoading();
    } catch (e) {
      BotToast.closeAllLoading();
      BotToast.showText(text: "Something went wrong");
    }
  }

  Future<void> resendEmailVerification() async {
    try {
      BotToast.showLoading();
      if (authService.currenUser == null) {
        BotToast.closeAllLoading();
        BotToast.showText(text: "Sign in first");
      } else {
        await authService.resendVerificationEmail();
        BotToast.showText(text: "Verification email has been sent");
        BotToast.closeAllLoading();
      }
    } catch (e) {
      BotToast.closeAllLoading();
      BotToast.showText(text: "Something went wrong");
    }
  }
}

final authNotifierProvider = StateNotifierProvider<AuthNotifier, AppUser?>(
  (ref) {
    final authService = ref.read(authServiceProvider);
    final appUserService = ref.read(appUserServiceProvider);
    return AuthNotifier(authService, appUserService);
  },
);
