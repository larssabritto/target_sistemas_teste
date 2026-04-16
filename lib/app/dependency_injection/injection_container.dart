import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:prova_conceito_target_sistemas/data/datasources/grid_local_datasource.dart';
import 'package:prova_conceito_target_sistemas/data/repositories/auth_repository_impl.dart';
import 'package:prova_conceito_target_sistemas/data/repositories/grid_repository_impl.dart';
import 'package:prova_conceito_target_sistemas/data/services/grid_persistence_service.dart';
import 'package:prova_conceito_target_sistemas/domain/repositories/auth_repository.dart';
import 'package:prova_conceito_target_sistemas/domain/repositories/grid_repository.dart';
import 'package:prova_conceito_target_sistemas/domain/usecases/add_grid_item_usecase.dart';
import 'package:prova_conceito_target_sistemas/domain/usecases/delete_grid_item_usecase.dart';
import 'package:prova_conceito_target_sistemas/domain/usecases/get_grid_items_usecase.dart';
import 'package:prova_conceito_target_sistemas/domain/usecases/sign_in_usecase.dart';
import 'package:prova_conceito_target_sistemas/domain/usecases/update_grid_item_usecase.dart';
import 'package:prova_conceito_target_sistemas/presentation/stores/grid_store.dart';
import 'package:prova_conceito_target_sistemas/presentation/stores/login_store.dart';
import 'package:prova_conceito_target_sistemas/presentation/viewmodels/grid_view_model.dart';
import 'package:prova_conceito_target_sistemas/presentation/viewmodels/login_view_model.dart';

final GetIt serviceLocator = GetIt.instance;

Future<void> initDependencies({AuthRepository? authRepositoryOverride}) async {
  // Data sources
  serviceLocator
    ..registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance)
    ..registerLazySingleton<ServicoPersistenciaGrade>(
      ServicoPersistenciaGradeSharedPrefs.new,
    )
    ..registerLazySingleton<GridLocalDataSource>(
      () => GridLocalDataSourceImpl(serviceLocator()),
    );

  // Repositories
  serviceLocator
    ..registerLazySingleton<AuthRepository>(
      () => authRepositoryOverride ?? AuthRepositoryImpl(serviceLocator()),
    )
    ..registerLazySingleton<GridRepository>(() => GridRepositoryImpl(serviceLocator()));

  // Use cases
  serviceLocator
    ..registerLazySingleton<SignInUseCase>(() => SignInUseCase(serviceLocator()))
    ..registerLazySingleton<ObterItensGradeUseCase>(
      () => ObterItensGradeUseCase(serviceLocator()),
    )
    ..registerLazySingleton<AdicionarItemGradeUseCase>(
      () => AdicionarItemGradeUseCase(serviceLocator()),
    )
    ..registerLazySingleton<AtualizarItemGradeUseCase>(
      () => AtualizarItemGradeUseCase(serviceLocator()),
    )
    ..registerLazySingleton<RemoverItemGradeUseCase>(
      () => RemoverItemGradeUseCase(serviceLocator()),
    );

  // Stores and view models
  serviceLocator
    ..registerFactory<LoginStore>(() => LoginStore(serviceLocator()))
    ..registerLazySingleton<GridStore>(
      () => GridStore(
        obterItens: serviceLocator(),
        adicionarItem: serviceLocator(),
        atualizarItem: serviceLocator(),
        removerItem: serviceLocator(),
      ),
    )
    ..registerFactory<LoginViewModel>(() => LoginViewModel(serviceLocator()))
    ..registerFactory<GridViewModel>(() => GridViewModel(serviceLocator()));
}

