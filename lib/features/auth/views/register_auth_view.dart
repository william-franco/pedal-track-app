import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pedal_track_app/common/design/theme_design.dart';
import 'package:pedal_track_app/common/states/state.dart';
import 'package:pedal_track_app/features/auth/models/response/user_registered_model.dart';
import 'package:pedal_track_app/features/auth/routes/auth_routes.dart';
import 'package:pedal_track_app/features/auth/view_models/auth_view_model.dart';
import 'package:pedal_track_app/features/auth/models/request/register_auth_model.dart';

class RegisterAuthView extends StatefulWidget {
  final AuthViewModel authViewModel;

  const RegisterAuthView({super.key, required this.authViewModel});

  @override
  State<RegisterAuthView> createState() => _RegisterAuthViewState();
}

class _RegisterAuthViewState extends State<RegisterAuthView> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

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
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Botão de voltar
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: theme.brightness == Brightness.dark
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),

                    // Título centralizado
                    Expanded(
                      child: Text(
                        'Criar conta',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.brightness == Brightness.dark
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),

                    // Espaço para balancear layout
                    const SizedBox(width: 48),
                  ],
                ),
              ),

              // Conteúdo principal
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 24),

                        // Campos de formulário
                        _buildTextField(
                          controller: _nameController,
                          hintText: 'Nome',
                          theme: theme,
                          colorScheme: colorScheme,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _emailController,
                          hintText: 'Email',
                          theme: theme,
                          colorScheme: colorScheme,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _passwordController,
                          hintText: 'Senha',
                          obscureText: true,
                          theme: theme,
                          colorScheme: colorScheme,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _confirmPasswordController,
                          hintText: 'Confirmar senha',
                          obscureText: true,
                          theme: theme,
                          colorScheme: colorScheme,
                        ),

                        const SizedBox(height: 32),

                        // Botão Criar conta
                        ListenableBuilder(
                          listenable: widget.authViewModel,
                          builder: (context, child) {
                            final state = widget.authViewModel.registerState;

                            final bool isLoading = state is LoadingState;

                            return ElevatedButton(
                              onPressed: isLoading
                                  ? null
                                  : () async {
                                      final firstPassword =
                                          _passwordController.text;
                                      final secondPassword =
                                          _confirmPasswordController.text;

                                      if (_formKey.currentState!.validate() &&
                                          firstPassword == secondPassword) {
                                        final register = RegisterAuthModel(
                                          name: _nameController.text,
                                          email: _emailController.text,
                                          password:
                                              _confirmPasswordController.text,
                                        );

                                        await widget.authViewModel.register(
                                          register,
                                        );

                                        // Após finalizar o login, trate o novo estado
                                        final newState =
                                            widget.authViewModel.registerState;

                                        if (newState
                                            is SuccessState<
                                              UserRegisteredModel
                                            >) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Usuario criado com sucesso',
                                              ),
                                              duration: Duration(seconds: 2),
                                            ),
                                          );

                                          await Future.delayed(
                                            Duration(seconds: 2),
                                          );

                                          context.go(AuthRoutes.auth);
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
                                foregroundColor: ThemeDesign.backgroundDark,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 18,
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
                                      'Criar conta',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                            );
                          },
                        ),

                        const SizedBox(height: 48),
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

  // 🔧 Campo customizado
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required ThemeData theme,
    required ColorScheme colorScheme,
    bool obscureText = false,
  }) {
    // final isDark = theme.brightness == Brightness.dark;
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hintText,
        // hintStyle: TextStyle(color: isDark ? Colors.white54 : Colors.black54),
        filled: true,
        fillColor: colorScheme.surface.withOpacity(0.5),
        // fillColor: isDark
        //     ? Colors.white.withOpacity(0.1)
        //     : Colors.black.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        // contentPadding: const EdgeInsets.symmetric(
        //   horizontal: 16,
        //   vertical: 18,
        // ),
      ),
      // style: TextStyle(
      //   color: isDark ? Colors.white : Colors.black,
      //   fontSize: 16,
      // ),
    );
  }
}
