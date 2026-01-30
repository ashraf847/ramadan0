import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ramadan4/auth/domin/app_user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/firestore_app_user_repository.dart';

part 'app_user_service.g.dart';

@riverpod
AppUserService appUserService(Ref ref) => AppUserService(
      firestoreAppUserRepository: ref.read(firestoreAppUserRepositoryProvider),
    );

class AppUserService {
  final FirestoreAppUserRepository firestoreAppUserRepository;
  AppUserService({required this.firestoreAppUserRepository});

  Future<AppUser> createAccount(AppUser user) {
    return firestoreAppUserRepository.createUser(appUser: user);
  }

  Future<AppUser?> getAccountByEmail(String email) {
    return firestoreAppUserRepository.getUserByEmail(email: email);
  }

  Future<void> saveUserIfNotExists(User user) async {
    final email = user.email;
    if (email == null) {
      throw Exception("البريد الإلكتروني للمستخدم غير موجود");
    }

    final existingUser = await getAccountByEmail(email);
    if (existingUser == null) {
      final newUser = AppUser(
        id: user.uid,
        email: email,
        name: user.displayName ?? "مستخدم جديد",
      );
      await createAccount(newUser);
    }
  }
}