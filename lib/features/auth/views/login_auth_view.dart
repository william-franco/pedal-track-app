import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pedal_track_app/common/design/theme_design.dart';
import 'package:pedal_track_app/common/states/state.dart';
import 'package:pedal_track_app/features/auth/routes/auth_routes.dart';
import 'package:pedal_track_app/features/auth/view_models/auth_view_model.dart';
import 'package:pedal_track_app/features/auth/models/response/auth_model.dart';
import 'package:pedal_track_app/features/auth/models/request/login_auth_model.dart';
import 'package:pedal_track_app/features/bottom/bottom_routes.dart';

class LoginAuthView extends StatefulWidget {
  final AuthViewModel authViewModel;

  const LoginAuthView({super.key, required this.authViewModel});

  @override
  State<LoginAuthView> createState() => _LoginAuthViewState();
}

class _LoginAuthViewState extends State<LoginAuthView> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: ThemeDesign.backgroundDark,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Cabeçalho com "Cadastre-se"
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      context.push(AuthRoutes.register);
                    },
                    child: Text(
                      'Cadastre-se',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: theme.brightness == Brightness.dark
                            ? Colors.grey[300]
                            : Colors.grey[700],
                      ),
                    ),
                  ),
                ),
              ),

              // Conteúdo principal
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.mail_outline,
                          size: 60,
                          color: ThemeDesign.primary,
                        ),

                        const SizedBox(height: 24),
                        Text(
                          'Bem-vindo de volta',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.brightness == Brightness.dark
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Entre para continuar',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.brightness == Brightness.dark
                                ? Colors.grey[400]
                                : Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 32),

                        // Campo de email
                        TextField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            hintText: 'Email',
                            filled: true,
                            fillColor: colorScheme.surface.withOpacity(0.5),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: ThemeDesign.primary,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Campo de senha
                        TextField(
                          controller: _passwordController,
                          obscureText: true,
                          decoration: InputDecoration(
                            hintText: 'Senha',
                            filled: true,
                            fillColor: colorScheme.surface.withOpacity(0.5),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: ThemeDesign.primary,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Esqueceu a senha
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            child: Text(
                              'Esqueceu a senha?',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: theme.brightness == Brightness.dark
                                    ? Colors.grey[300]
                                    : Colors.grey[700],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Botão "Entrar"
                        SizedBox(
                          width: double.infinity,
                          child: ListenableBuilder(
                            listenable: widget.authViewModel,
                            builder: (context, child) {
                              final state = widget.authViewModel.loginState;

                              final bool isLoading = state is LoadingState;

                              return ElevatedButton(
                                onPressed: isLoading
                                    ? null
                                    : () async {
                                        if (_formKey.currentState!.validate()) {
                                          final login = LoginAuthModel(
                                            email: _emailController.text,
                                            password: _passwordController.text,
                                          );

                                          await widget.authViewModel.login(
                                            login,
                                          );

                                          // Após finalizar o login, trate o novo estado
                                          final newState =
                                              widget.authViewModel.loginState;

                                          if (newState
                                              is SuccessState<AuthModel>) {
                                            context.go(BottomRoutes.bottom);
                                          } else if (newState is ErrorState) {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                // content: Text(newState.message),
                                                content: Text('Erro'),
                                              ),
                                            );
                                          }
                                        }
                                      },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: ThemeDesign.primary,
                                  foregroundColor: colorScheme.surface,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: isLoading
                                    ? const SizedBox(
                                        height: 22,
                                        width: 22,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : const Text(
                                        'Entrar',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                              );
                            },
                          ),
                        ),
                        // SizedBox(
                        //   width: double.infinity,
                        //   child: ElevatedButton(
                        //     onPressed: () {
                        //       if (_formKey.currentState!.validate()) {
                        //         final login = LoginAuthModel(
                        //           email: _emailController.text,
                        //           password: _passwordController.text,
                        //         );
                        //         widget.authViewModel.login(login);
                        //       }
                        //       // context.go(BottomRoutes.bottom);
                        //     },
                        //     style: ElevatedButton.styleFrom(
                        //       backgroundColor: ThemeDesign.primary,
                        //       foregroundColor: colorScheme.surface,
                        //       padding: const EdgeInsets.symmetric(vertical: 16),
                        //       shape: RoundedRectangleBorder(
                        //         borderRadius: BorderRadius.circular(12),
                        //       ),
                        //     ),
                        //     child: const Text(
                        //       'Entrar',
                        //       style: TextStyle(
                        //         fontWeight: FontWeight.bold,
                        //         fontSize: 16,
                        //       ),
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
