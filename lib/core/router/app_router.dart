import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:untitled16/core/router/app_router.gr.dart';

@AutoRouterConfig()
class  AppRouter extends RootStackRouter{
  @override
  List<AutoRoute> get routes => [
    AutoRoute(initial: true, page:SplashPageRoute.page ),
    AutoRoute(page: DashboardPageRoute.page),
  ];
}