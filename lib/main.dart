import 'package:flutter/material.dart';
import 'package:lessons3month/route/auto_router.dart';

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  static final _appRouter = AutoRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Профиль',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      routerConfig: _appRouter.config(),
    );
  }
}
