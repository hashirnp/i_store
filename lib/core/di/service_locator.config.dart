// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:firebase_storage/firebase_storage.dart' as _i457;
import 'package:get_it/get_it.dart' as _i174;
import 'package:i_store/core/config/app_config.dart' as _i518;
import 'package:i_store/core/di/di_modules.dart' as _i193;
import 'package:i_store/core/navigation/navigation_service.dart' as _i8;
import 'package:i_store/core/network/dio_client.dart' as _i503;
import 'package:i_store/features/Auth/bloc/auth_bloc.dart' as _i1031;
import 'package:i_store/features/Auth/data/models/repositories/auth_repository_impl.dart'
    as _i31;
import 'package:i_store/features/Auth/domain/repositories/auth_repository.dart'
    as _i548;
import 'package:i_store/features/Auth/domain/usecases/checkuser_usecase.dart'
    as _i1017;
import 'package:i_store/features/Auth/domain/usecases/login_usecase.dart'
    as _i1055;
import 'package:i_store/features/Auth/domain/usecases/logout_usecase.dart'
    as _i746;
import 'package:i_store/features/Auth/domain/usecases/register_usecase.dart'
    as _i480;
import 'package:i_store/features/Cart/bloc/cart_bloc.dart' as _i228;
import 'package:i_store/features/Home/bloc/home_bloc.dart' as _i295;
import 'package:i_store/features/Product/bloc/product_bloc.dart' as _i798;
import 'package:i_store/features/Product/data/repositories/product_repository_impl.dart'
    as _i1056;
import 'package:i_store/features/Product/domain/repositories/product_repository.dart'
    as _i871;
import 'package:i_store/features/Product/domain/usecases/login_usecase.dart'
    as _i237;
import 'package:i_store/features/Splash/bloc/splash_bloc.dart' as _i423;
import 'package:i_store/features/Splash/data/repositories/splash_repository_impl.dart'
    as _i680;
import 'package:i_store/features/Splash/domain/repositories/splash_repository.dart'
    as _i69;
import 'package:i_store/features/Splash/domain/usecases/login_usecase.dart'
    as _i880;
import 'package:i_store/features/Splash/domain/usecases/logout_usecase.dart'
    as _i158;
import 'package:i_store/features/Splash/domain/usecases/register_usecase.dart'
    as _i148;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final firebaseModule = _$FirebaseModule();
    gh.factory<_i228.CartBloc>(() => _i228.CartBloc());
    gh.factory<_i295.HomeBloc>(() => _i295.HomeBloc());
    gh.singleton<_i518.AppConfig>(() => _i518.AppConfig());
    gh.lazySingleton<_i59.FirebaseAuth>(() => firebaseModule.firebaseAuth);
    gh.lazySingleton<_i974.FirebaseFirestore>(
      () => firebaseModule.firebaseFirestore,
    );
    gh.lazySingleton<_i457.FirebaseStorage>(
      () => firebaseModule.firebaseStorage,
    );
    gh.lazySingleton<_i8.NavigationService>(() => _i8.NavigationService());
    gh.lazySingleton<_i503.DioClient>(() => _i503.DioClient());
    gh.lazySingleton<_i871.ProductRepository>(
      () => _i1056.ProductRepositoryImpl(gh<_i503.DioClient>()),
    );
    gh.lazySingleton<_i69.SplashRepository>(
      () => _i680.SplashRepositoryImpl(gh<_i503.DioClient>()),
    );
    gh.factory<_i237.LoadProductsUsecase>(
      () => _i237.LoadProductsUsecase(gh<_i871.ProductRepository>()),
    );
    gh.factory<_i798.ProductBloc>(
      () => _i798.ProductBloc(gh<_i237.LoadProductsUsecase>()),
    );
    gh.lazySingleton<_i548.AuthRepository>(
      () => _i31.AuthRepositoryImpl(
        gh<_i59.FirebaseAuth>(),
        gh<_i457.FirebaseStorage>(),
        gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.factory<_i1055.LoginUsecase>(
      () => _i1055.LoginUsecase(gh<_i548.AuthRepository>()),
    );
    gh.factory<_i746.LogoutUsecase>(
      () => _i746.LogoutUsecase(gh<_i548.AuthRepository>()),
    );
    gh.factory<_i480.RegisterUsecase>(
      () => _i480.RegisterUsecase(gh<_i548.AuthRepository>()),
    );
    gh.factory<_i880.LoginUsecase>(
      () => _i880.LoginUsecase(gh<_i548.AuthRepository>()),
    );
    gh.factory<_i158.LogoutUsecase>(
      () => _i158.LogoutUsecase(gh<_i548.AuthRepository>()),
    );
    gh.factory<_i148.RegisterUsecase>(
      () => _i148.RegisterUsecase(gh<_i548.AuthRepository>()),
    );
    gh.factory<_i1031.AuthBloc>(
      () => _i1031.AuthBloc(
        gh<_i1055.LoginUsecase>(),
        gh<_i480.RegisterUsecase>(),
      ),
    );
    gh.factory<_i1017.CheckuserUsecase>(
      () => _i1017.CheckuserUsecase(gh<_i548.AuthRepository>()),
    );
    gh.factory<_i423.SplashBloc>(
      () => _i423.SplashBloc(
        gh<_i518.AppConfig>(),
        gh<_i1017.CheckuserUsecase>(),
      ),
    );
    return this;
  }
}

class _$FirebaseModule extends _i193.FirebaseModule {}
