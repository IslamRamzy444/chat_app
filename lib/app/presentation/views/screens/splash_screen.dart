import 'package:chat_app/app/presentation/view_model/app_events.dart';
import 'package:chat_app/app/presentation/view_model/app_states.dart';
import 'package:chat_app/app/presentation/view_model/app_view_model.dart';
import 'package:chat_app/config/di/di.dart';
import 'package:chat_app/core/resources/app_colors.dart';
import 'package:chat_app/core/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final AppViewModel viewModel = getIt<AppViewModel>();

  @override
  void initState() {
    super.initState();
    viewModel.doIntent(CheckAuthEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AppViewModel>(
      create: (_) => viewModel,
      child: BlocListener<AppViewModel, AppStates>(
        listener: (context, state) {
          if (state.status == AppStatus.authenticated) {
            Navigator.pushNamedAndRemoveUntil(
              context, AppRoutes.home, (route) => false,
            );
          } else if (state.status == AppStatus.unauthenticated) {
            Navigator.pushNamedAndRemoveUntil(
              context, AppRoutes.login, (route) => false,
            );
          }
        },
        child: const Scaffold(
          body: Center(
            child: CircularProgressIndicator(
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ),
    );
  }
}