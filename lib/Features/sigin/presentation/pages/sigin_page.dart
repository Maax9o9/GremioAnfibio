import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../login/routes/login_routes.dart';
import '../providers/sigin_provider.dart';
import '../widgets/sigin_form_widget.dart';

class SiginPage extends StatefulWidget {
  const SiginPage({super.key});

  @override
  State<SiginPage> createState() => _SiginPageState();
}

class _SiginPageState extends State<SiginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    final provider = context.read<SiginProvider>();
    await provider.register(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    if (provider.user != null && mounted) {
      Navigator.of(context).pushReplacementNamed(LoginRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Consumer<SiginProvider>(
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
                  SiginFormWidget(
                    emailController: _emailController,
                    passwordController: _passwordController,
                    onSubmit: _handleRegister,
                    isLoading: provider.isLoading,
                  ),
                  const SizedBox(height: 24),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacementNamed(LoginRoutes.login);
                    },
                    child: const Text('Volver a login'),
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
