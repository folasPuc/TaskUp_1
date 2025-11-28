import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:taskup/screens/home_screen.dart';
import 'package:taskup/screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:taskup/screens/test_screen.dart';

/// The route configuration.
final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const LoginScreen();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'home',
          builder: (BuildContext context, GoRouterState state) {
            return const HomeScreen();
          },
        ),

        GoRoute(
          path: 'test',
          builder: (context, state) {
            return const TestScreen();
          },
        ),
      ],
    ),
  ],

  redirect: (context, state) async {
    final isLoggedIn = FirebaseAuth.instance.currentUser != null;
    final currentRoute = state.matchedLocation;

    if (!isLoggedIn && currentRoute != '/') {
      return '/'; 
    }

    if (isLoggedIn && currentRoute == '/') {
      return '/home'; 
    }

    return null; 
  },
);
