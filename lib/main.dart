import 'package:flutter/material.dart';
import 'package:flutter_desafio_login_grid_stats/core/di/injection_container.dart';
import 'package:flutter_desafio_login_grid_stats/core/routes/app_routes.dart';
import 'package:flutter_desafio_login_grid_stats/core/theme/app_theme.dart';
import 'package:flutter_desafio_login_grid_stats/presentation/screens/details/details_screen.dart';
import 'package:flutter_desafio_login_grid_stats/presentation/screens/home/home_screen.dart';
import 'package:flutter_desafio_login_grid_stats/presentation/screens/login/login_screen.dart';
import 'package:flutter_desafio_login_grid_stats/presentation/stores/grid_store.dart';
import 'package:flutter_desafio_login_grid_stats/presentation/stores/login_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login, Grade e Estatísticas',
      theme: buildAppTheme(),
      initialRoute: AppRoutes.login,
      routes: <String, WidgetBuilder>{
        AppRoutes.login: (_) => LoginScreen(store: sl<LoginStore>()),
        AppRoutes.home: (_) => HomeScreen(store: sl<GridStore>()),
        AppRoutes.details: (_) => DetailsScreen(store: sl<GridStore>()),
      },
    );
  }
}
