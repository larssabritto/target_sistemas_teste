import 'package:flutter/material.dart';
import 'package:flutter_desafio_login_grid_stats/core/di/injection_container.dart';
import 'package:flutter_desafio_login_grid_stats/core/routes/app_routes.dart';
import 'package:flutter_desafio_login_grid_stats/core/theme/ds_spacing.dart';
import 'package:flutter_desafio_login_grid_stats/presentation/stores/login_store.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, LoginStore? store}) : _store = store;

  final LoginStore? _store;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final LoginStore _store;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _store = widget._store ?? sl<LoginStore>();
  }

  Future<void> _onSubmit() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final String? error = await _store.submit();
    if (!mounted) {
      return;
    }
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
      return;
    }
    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(DsSpacing.lg),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const SizedBox(height: DsSpacing.xl),
                Text(
                  'Login',
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: DsSpacing.xl),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'E-mail'),
                  keyboardType: TextInputType.emailAddress,
                  onChanged: _store.setEmail,
                  validator: (String? v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Obrigatório';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: DsSpacing.md),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Senha'),
                  obscureText: true,
                  onChanged: _store.setPassword,
                  validator: (String? v) {
                    if (v == null || v.isEmpty) {
                      return 'Obrigatório';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: DsSpacing.lg),
                Observer(
                  builder: (_) {
                    final ColorScheme scheme = Theme.of(context).colorScheme;
                    return FilledButton(
                      onPressed: _store.isLoading ? null : _onSubmit,
                      child: _store.isLoading
                          ? SizedBox(
                              height: 22,
                              width: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: scheme.onPrimary,
                              ),
                            )
                          : const Text('Entrar'),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
