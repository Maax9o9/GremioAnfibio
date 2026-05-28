import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../routes/login_routes.dart';
import '../../../publications/routes/publications_routes.dart';
import '../../../sigin/routes/sigin_routes.dart';
import '../providers/login_provider.dart';
import '../widgets/login_form_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    final provider = context.read<LoginProvider>();
    await provider.login(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    if (provider.user != null && mounted) {
      Navigator.of(context).pushReplacementNamed(
        PublicationsRoutes.publications,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Consumer<LoginProvider>(
            builder: (context, provider, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: SvgPicture.asset(
                      'lib/Resources/GremioAnfibio.svg',
                      height: 300,
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (provider.errorMessage != null)
                    Text(
                      provider.errorMessage!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  const SizedBox(height: 8),
                  LoginFormWidget(
                    emailController: _emailController,
                    passwordController: _passwordController,
                    onSubmit: _handleLogin,
                    isLoading: provider.isLoading,
                  ),
                  const SizedBox(height: 24),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(SiginRoutes.sigin);
                    },
                    child: const Text('Crear cuenta'),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
