import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pedal_track_app/common/design/theme_design.dart';
import 'package:pedal_track_app/features/auth/routes/auth_routes.dart';
import 'package:pedal_track_app/features/auth/view_models/auth_view_model.dart';
import 'package:pedal_track_app/features/bottom/bottom_routes.dart';

class AuthView extends StatefulWidget {
  final AuthViewModel authViewModel;

  const AuthView({super.key, required this.authViewModel});

  @override
  State<AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<AuthView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // await Future.delayed(const Duration(milliseconds: 500));
      await widget.authViewModel.checkToken();
      _navigate(widget.authViewModel.hasToken);
    });
  }

  void _navigate(bool hasToken) {
    if (hasToken) {
      context.go(BottomRoutes.bottom);
    } else {
      context.go(AuthRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: ThemeDesign.backgroundDark,
      body: Center(child: FlutterLogo()),
    );
  }
}
