// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../data/datasources/local/app_database.dart' as _i483;
import '../../data/datasources/remote/api_client.dart' as _i388;
import '../../data/repositories/post_repository_impl.dart' as _i704;
import '../../domain/repositories/post_repository.dart' as _i856;
import '../../domain/usecases/get_posts.dart' as _i582;
import '../../presentation/bloc/post_bloc.dart' as _i616;
import 'injection.dart' as _i464;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i483.AppDatabase>(() => _i483.AppDatabase());
    gh.lazySingleton<_i388.ApiClient>(
      () => _i388.ApiClientImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i856.IPostRepository>(
      () => _i704.PostRepositoryImpl(
        gh<_i388.ApiClient>(),
        gh<_i483.AppDatabase>(),
      ),
    );
    gh.factory<_i582.GetPostsUseCase>(
      () => _i582.GetPostsUseCase(gh<_i856.IPostRepository>()),
    );
    gh.factory<_i616.PostBloc>(
      () => _i616.PostBloc(gh<_i582.GetPostsUseCase>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i464.RegisterModule {}
