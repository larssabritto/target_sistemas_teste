import 'package:flutter_desafio_login_grid_stats/data/datasources/grid_local_datasource.dart';
import 'package:flutter_desafio_login_grid_stats/data/repositories/grid_repository_impl.dart';
import 'package:flutter_desafio_login_grid_stats/domain/repositories/grid_repository.dart';
import 'package:flutter_desafio_login_grid_stats/domain/usecases/add_grid_item_usecase.dart';
import 'package:flutter_desafio_login_grid_stats/domain/usecases/delete_grid_item_usecase.dart';
import 'package:flutter_desafio_login_grid_stats/domain/usecases/get_grid_items_usecase.dart';
import 'package:flutter_desafio_login_grid_stats/domain/usecases/update_grid_item_usecase.dart';
import 'package:flutter_desafio_login_grid_stats/presentation/stores/grid_store.dart';
import 'package:flutter_desafio_login_grid_stats/presentation/stores/login_store.dart';
import 'package:get_it/get_it.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  sl
    ..registerLazySingleton<GridLocalDataSource>(GridLocalDataSourceImpl.new)
    ..registerLazySingleton<GridRepository>(
      () => GridRepositoryImpl(sl()),
    )
    ..registerLazySingleton<GetGridItemsUseCase>(
      () => GetGridItemsUseCase(sl()),
    )
    ..registerLazySingleton<AddGridItemUseCase>(
      () => AddGridItemUseCase(sl()),
    )
    ..registerLazySingleton<UpdateGridItemUseCase>(
      () => UpdateGridItemUseCase(sl()),
    )
    ..registerLazySingleton<DeleteGridItemUseCase>(
      () => DeleteGridItemUseCase(sl()),
    )
    ..registerFactory<LoginStore>(LoginStore.new)
    ..registerLazySingleton<GridStore>(
      () => GridStore(
        getItems: sl(),
        addItem: sl(),
        updateItem: sl(),
        deleteItem: sl(),
      ),
    );
}
