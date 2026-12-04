import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:lessons3month/profile/edit_profile_page.dart';
import 'package:lessons3month/profile/profile_page.dart';

part 'auto_router.gr.dart';

@AutoRouterConfig()
class AutoRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: ProfileRoute.page, initial: true),
        AutoRoute(page: EditProfileRoute.page),
      ];
}
