// // // ignore_for_file: prefer_const_constructors

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ramadan4/auth/application/auth_notifier_provider.dart';
import 'package:ramadan4/core/screens/athkar/adhia.dart';
import 'package:ramadan4/core/screens/athkar/athkar_alsalah_.dart'
    show AdhkarScreenalsalah;
import 'package:ramadan4/core/screens/athkar/athkar_from_qurain.dart'
    show QuranDuasPage;
import 'package:ramadan4/core/screens/athkar/evining.dart'
    show EveningAthkarPage;
import 'package:ramadan4/core/screens/athkar/morning_screen.dart';
import 'package:ramadan4/core/screens/athkar/nawawi40.dart';
import 'package:ramadan4/core/screens/azaan_screen.dart';
import 'package:ramadan4/core/screens/azkar_screen.dart' show AzkarScreen;
import 'package:ramadan4/core/screens/qurain/alkahf.dart';
import 'package:ramadan4/core/screens/qurain/alkoraan_souer.dart';
import 'package:ramadan4/core/screens/qurain/juz_scrren.dart';
import 'package:ramadan4/core/screens/login.dart';
import 'package:ramadan4/core/screens/word_day_screen.dart' show WordDayScreen;
import 'core/screens/sign_up_screen.dart';

final router = Provider(
  (ref) => GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: "/", name: "/", builder: (context, state) => AzzanScreen()),

      GoRoute(
        path: "/login",
        name: "/login",
        builder: (context, state) {
          return Login();
        },
      ),
      GoRoute(
        path: "/signup",
        name: "/signup",
        builder: (context, state) {
          return SignUpScreen();
        },
      ),
      GoRoute(
        path: "/azan",
        name: "/azan",
        builder: (context, state) {
          return AzzanScreen();
        },
      ),
      GoRoute(
        path: "/azkar",
        name: "/azkar",
        builder: (context, state) {
          return AzkarScreen();
        },
      ),
      GoRoute(
        path: "/wordday",
        name: "/wordday",
        builder: (context, state) {
          return WordDayScreen();
        },
      ),
      GoRoute(
        path: "/juze",
        name: "/juze",
        builder: (context, state) {
          return JuzScreen();
        },
      ),

      GoRoute(
        path: "/Adiah",
        name: "/Adiah",
        builder: (context, state) {
          return AdiahScreen();
        },
      ),
      GoRoute(
        path: "/AdhkarScreenalsalah",
        name: "/AdhkarScreenalsalah",
        builder: (context, state) {
          return AdhkarScreenalsalah();
        },
      ),
      GoRoute(
        path: "/QuranDuasPage",
        name: "/QuranDuasPage",
        builder: (context, state) {
          return QuranDuasPage();
        },
      ),
      GoRoute(
        path: "/EveningAthkarPage",
        name: "/EveningAthkarPage",
        builder: (context, state) {
          return EveningAthkarPage();
        },
      ),
      GoRoute(
        path: "/AthkarPage",
        name: "/AthkarPage",
        builder: (context, state) {
          return AthkarPage();
        },
      ),
      GoRoute(
        path: "/Nawawi40Screen",
        name: "/Nawawi40Screen",
        builder: (context, state) {
          return Nawawi40Screen();
        },
      ),
        GoRoute(
        path: "/AlkahfScrren",
        name: "/AlkahfScrren",
        builder: (context, state) {
          return AlkahfScreen();
        },
      ),

       GoRoute(
        path: "/SurahScreen",
        name: "/SurahScreen",
        builder: (context, state) {
          return SurahScreen();
        },
      ),

    ],
    redirect: (context, state) {
      String? userId = ref.watch(authNotifierProvider)?.id;
      if (state.fullPath == "/login") {
        if (userId == null) {
          return "/login";
        } else {
          return "/";
        }
      } else {
        if (userId == null) {
          if (state.fullPath == "/signup") {
            return null;
          }
          return "/login";
        } else {
          return null;
        }
      }
    },
  ),
);