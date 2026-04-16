import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/app/dependency_injection/injection_container.dart';
import 'package:prova_conceito_target_sistemas/core/routes/app_routes.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_theme.dart';
import 'package:prova_conceito_target_sistemas/firebase_options.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/dashboard/dashboard_page.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/details/details_screen.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/home/home_screen.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/login/login_screen.dart';
import 'package:prova_conceito_target_sistemas/presentation/viewmodels/grid_view_model.dart';
import 'package:prova_conceito_target_sistemas/presentation/viewmodels/login_view_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await initDependencies();
  runApp(const AppTeste());
}

class AppTeste extends StatelessWidget {
  const AppTeste({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Target Sistemas',
      theme: buildAppTheme(),
      initialRoute: AppRoutes.login,
      routes: {
        AppRoutes.login: (_) =>
            LoginScreen(viewModel: serviceLocator<LoginViewModel>()),
        AppRoutes.home: (_) =>
            HomeScreen(viewModel: serviceLocator<GridViewModel>()),
        AppRoutes.dashboard: (_) => const DashboardPage(),
        AppRoutes.details: (_) =>
            DetailsScreen(viewModel: serviceLocator<GridViewModel>()),
      },
    );
  }
}
