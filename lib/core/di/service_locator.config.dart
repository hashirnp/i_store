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
import 'package:i_store/core/config/payment_config.dart' as _i56;
import 'package:i_store/core/di/di_modules.dart' as _i193;
import 'package:i_store/core/navigation/navigation_service.dart' as _i8;
import 'package:i_store/core/network/dio_client.dart' as _i503;
import 'package:i_store/core/notification/local_notification_service.dart'
    as _i377;
import 'package:i_store/core/payment/payment_service.dart' as _i147;
import 'package:i_store/features/Auth/bloc/auth_bloc.dart' as _i1031;
import 'package:i_store/features/Auth/data/repositories/auth_repository_impl.dart'
    as _i93;
import 'package:i_store/features/Auth/domain/repositories/auth_repository.dart'
    as _i548;
import 'package:i_store/features/Auth/domain/usecases/checkuser_usecase.dart'
    as _i1017;
import 'package:i_store/features/Auth/domain/usecases/complete_profile_usecase.dart'
    as _i567;
import 'package:i_store/features/Auth/domain/usecases/forgot_password_usecase.dart'
    as _i302;
import 'package:i_store/features/Auth/domain/usecases/login_usecase.dart'
    as _i1055;
import 'package:i_store/features/Auth/domain/usecases/logout_usecase.dart'
    as _i746;
import 'package:i_store/features/Auth/domain/usecases/register_usecase.dart'
    as _i480;
import 'package:i_store/features/Cart/bloc/cart_bloc.dart' as _i228;
import 'package:i_store/features/Cart/data/repositories/cart_repo_imple.dart'
    as _i902;
import 'package:i_store/features/Cart/domain/repositories/cart_repository.dart'
    as _i601;
import 'package:i_store/features/Cart/domain/usecase/add_to_cart_usecase.dart'
    as _i1002;
import 'package:i_store/features/Cart/domain/usecase/clear_cart_usecase.dart'
    as _i30;
import 'package:i_store/features/Cart/domain/usecase/get_cart_items_usecase.dart'
    as _i919;
import 'package:i_store/features/Cart/domain/usecase/remove_from_cart_usecase.dart'
    as _i1055;
import 'package:i_store/features/Cart/domain/usecase/update_cart_item_quantity.dart'
    as _i452;
import 'package:i_store/features/Checkout/bloc/check_out_bloc.dart' as _i128;
import 'package:i_store/features/Checkout/domain/repositories/payment_repository.dart'
    as _i570;
import 'package:i_store/features/Checkout/domain/usecases/create_order_usecase.dart'
    as _i895;
import 'package:i_store/features/Checkout/domain/usecases/open_checkout_usecase.dart'
    as _i661;
import 'package:i_store/features/Checkout/domain/usecases/start_payment_usecase.dart'
    as _i551;
import 'package:i_store/features/Home/bloc/home_bloc.dart' as _i295;
import 'package:i_store/features/Locale/bloc/locale_bloc.dart' as _i313;
import 'package:i_store/features/Locale/data/repositories/locale_repository_impl.dart'
    as _i443;
import 'package:i_store/features/Locale/domain/repositories/locale_repository.dart'
    as _i834;
import 'package:i_store/features/Locale/domain/usecases/change_locale_usecase.dart'
    as _i775;
import 'package:i_store/features/Locale/domain/usecases/get_locale_usecase.dart'
    as _i318;
import 'package:i_store/features/Order/bloc/order_bloc.dart' as _i679;
import 'package:i_store/features/Order/Data/repositories/order_repository_imple.dart'
    as _i16;
import 'package:i_store/features/Order/Domain/repositories/order_repository.dart'
    as _i359;
import 'package:i_store/features/Order/Domain/usecase/add_order_usecase.dart'
    as _i134;
import 'package:i_store/features/Order/Domain/usecase/get_orders_usecase.dart'
    as _i108;
import 'package:i_store/features/Order/Domain/usecase/update_order_usecase.dart'
    as _i987;
import 'package:i_store/features/Product/bloc/product_bloc.dart' as _i798;
import 'package:i_store/features/Product/data/repositories/product_repository_impl.dart'
    as _i1056;
import 'package:i_store/features/Product/domain/repositories/product_repository.dart'
    as _i871;
import 'package:i_store/features/Product/domain/usecases/load_products_usecase.dart'
    as _i1072;
import 'package:i_store/features/Splash/bloc/splash_bloc.dart' as _i423;
import 'package:i_store/features/Splash/data/repositories/splash_repository_impl.dart'
    as _i680;
import 'package:i_store/features/Splash/domain/repositories/splash_repository.dart'
    as _i69;
import 'package:i_store/features/Wishlist/bloc/wish_bloc.dart' as _i84;
import 'package:i_store/features/Wishlist/data/repositories/wishlist_repo_imple.dart'
    as _i106;
import 'package:i_store/features/Wishlist/domain/repositories/wishlist_repository.dart'
    as _i0;
import 'package:i_store/features/Wishlist/domain/usecase/add_to_wishlist_usecase.dart'
    as _i1065;
import 'package:i_store/features/Wishlist/domain/usecase/get_wishlist_items_usecase.dart'
    as _i557;
import 'package:i_store/features/Wishlist/domain/usecase/remove_from_wishlist_usecase.dart'
    as _i30;
import 'package:injectable/injectable.dart' as _i526;
import 'package:razorpay_flutter/razorpay_flutter.dart' as _i135;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final customModule = _$CustomModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => customModule.sharedPreferences,
      preResolve: true,
    );
    gh.factory<_i295.HomeBloc>(() => _i295.HomeBloc());
    gh.singleton<_i56.PaymentConfig>(() => _i56.PaymentConfig());
    gh.lazySingleton<_i59.FirebaseAuth>(() => customModule.firebaseAuth);
    gh.lazySingleton<_i974.FirebaseFirestore>(
      () => customModule.firebaseFirestore,
    );
    gh.lazySingleton<_i457.FirebaseStorage>(() => customModule.firebaseStorage);
    gh.lazySingleton<_i135.Razorpay>(() => customModule.razorpay);
    gh.lazySingleton<_i8.NavigationService>(() => _i8.NavigationService());
    gh.lazySingleton<_i503.DioClient>(() => _i503.DioClient());
    gh.factory<_i895.CreateOrderUsecase>(
      () => _i895.CreateOrderUsecase(gh<_i570.PaymentRepository>()),
    );
    gh.lazySingleton<_i871.ProductRepository>(
      () => _i1056.ProductRepositoryImpl(gh<_i503.DioClient>()),
    );
    gh.lazySingleton<_i0.WishlistRepository>(
      () => _i106.WishlistRepoImple(
        auth: gh<_i59.FirebaseAuth>(),
        firestore: gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.lazySingleton<_i69.SplashRepository>(() => _i680.SplashRepositoryImpl());
    gh.singleton<_i518.AppConfig>(
      () => _i518.AppConfig(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i1072.LoadProductsUsecase>(
      () => _i1072.LoadProductsUsecase(gh<_i871.ProductRepository>()),
    );
    gh.lazySingleton<_i834.LocaleRepository>(
      () => _i443.LocaleRepositoryImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i601.CartRepository>(
      () => _i902.CartRepoImple(
        auth: gh<_i59.FirebaseAuth>(),
        firestore: gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.factory<_i1065.AddToWishListUseCase>(
      () => _i1065.AddToWishListUseCase(gh<_i0.WishlistRepository>()),
    );
    gh.factory<_i557.GetWishListItemsUseCase>(
      () => _i557.GetWishListItemsUseCase(gh<_i0.WishlistRepository>()),
    );
    gh.factory<_i30.RemoveFromWishListUsecase>(
      () => _i30.RemoveFromWishListUsecase(gh<_i0.WishlistRepository>()),
    );
    gh.lazySingleton<_i377.LocalNotificationService>(
      () => _i377.LocalNotificationService(gh<_i503.DioClient>()),
    );
    gh.factory<_i798.ProductBloc>(
      () => _i798.ProductBloc(gh<_i1072.LoadProductsUsecase>()),
    );
    gh.lazySingleton<_i359.OrderRepository>(
      () => _i16.OrderRepositoryImpl(
        gh<_i59.FirebaseAuth>(),
        gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.lazySingleton<_i147.PaymentService>(
      () => _i147.PaymentService(
        gh<_i135.Razorpay>(),
        gh<_i503.DioClient>(),
        gh<_i56.PaymentConfig>(),
      ),
      dispose: (i) => i.dispose(),
    );
    gh.factory<_i452.UpdateCartItemQuantityUsecase>(
      () => _i452.UpdateCartItemQuantityUsecase(gh<_i601.CartRepository>()),
    );
    gh.lazySingleton<_i548.AuthRepository>(
      () => _i93.AuthRepositoryImpl(
        gh<_i59.FirebaseAuth>(),
        gh<_i457.FirebaseStorage>(),
        gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.factory<_i775.ChangeLocaleUsecase>(
      () => _i775.ChangeLocaleUsecase(gh<_i834.LocaleRepository>()),
    );
    gh.factory<_i318.GetLocaleUsecase>(
      () => _i318.GetLocaleUsecase(gh<_i834.LocaleRepository>()),
    );
    gh.factory<_i84.WishListBloc>(
      () => _i84.WishListBloc(
        gh<_i557.GetWishListItemsUseCase>(),
        gh<_i1065.AddToWishListUseCase>(),
        gh<_i30.RemoveFromWishListUsecase>(),
      ),
    );
    gh.factory<_i1002.Addtocartusecase>(
      () => _i1002.Addtocartusecase(gh<_i601.CartRepository>()),
    );
    gh.factory<_i30.ClearCartUsecase>(
      () => _i30.ClearCartUsecase(gh<_i601.CartRepository>()),
    );
    gh.factory<_i919.GetCartItemsUsecase>(
      () => _i919.GetCartItemsUsecase(gh<_i601.CartRepository>()),
    );
    gh.factory<_i1055.RemoveFromCartUsecase>(
      () => _i1055.RemoveFromCartUsecase(gh<_i601.CartRepository>()),
    );
    gh.factory<_i134.AddOrderUsecase>(
      () => _i134.AddOrderUsecase(gh<_i359.OrderRepository>()),
    );
    gh.factory<_i108.GetOrdersUsecase>(
      () => _i108.GetOrdersUsecase(gh<_i359.OrderRepository>()),
    );
    gh.factory<_i987.UpdateOrderUsecase>(
      () => _i987.UpdateOrderUsecase(gh<_i359.OrderRepository>()),
    );
    gh.lazySingleton<_i302.ForgotPasswordUsecase>(
      () => _i302.ForgotPasswordUsecase(gh<_i548.AuthRepository>()),
    );
    gh.factory<_i1017.CheckuserUsecase>(
      () => _i1017.CheckuserUsecase(gh<_i548.AuthRepository>()),
    );
    gh.factory<_i1055.LoginUsecase>(
      () => _i1055.LoginUsecase(gh<_i548.AuthRepository>()),
    );
    gh.factory<_i746.LogoutUsecase>(
      () => _i746.LogoutUsecase(gh<_i548.AuthRepository>()),
    );
    gh.factory<_i567.CompleteProfileUsecase>(
      () => _i567.CompleteProfileUsecase(gh<_i548.AuthRepository>()),
    );
    gh.factory<_i480.RegisterUserUsecase>(
      () => _i480.RegisterUserUsecase(gh<_i548.AuthRepository>()),
    );
    gh.factory<_i661.OpenCheckoutUsecase>(
      () => _i661.OpenCheckoutUsecase(gh<_i147.PaymentService>()),
    );
    gh.factory<_i551.StartPaymentUsecase>(
      () => _i551.StartPaymentUsecase(gh<_i147.PaymentService>()),
    );
    gh.factory<_i313.LocaleBloc>(
      () => _i313.LocaleBloc(
        gh<_i318.GetLocaleUsecase>(),
        gh<_i775.ChangeLocaleUsecase>(),
      ),
    );
    gh.factory<_i1031.AuthBloc>(
      () => _i1031.AuthBloc(
        gh<_i1055.LoginUsecase>(),
        gh<_i480.RegisterUserUsecase>(),
        gh<_i567.CompleteProfileUsecase>(),
        gh<_i746.LogoutUsecase>(),
        gh<_i302.ForgotPasswordUsecase>(),
      ),
    );
    gh.factory<_i128.CheckoutBloc>(
      () => _i128.CheckoutBloc(
        gh<_i551.StartPaymentUsecase>(),
        gh<_i134.AddOrderUsecase>(),
        gh<_i59.FirebaseAuth>(),
      ),
    );
    gh.factory<_i423.SplashBloc>(
      () => _i423.SplashBloc(
        gh<_i518.AppConfig>(),
        gh<_i1017.CheckuserUsecase>(),
        gh<_i518.AppConfig>(),
      ),
    );
    gh.factory<_i228.CartBloc>(
      () => _i228.CartBloc(
        gh<_i1002.Addtocartusecase>(),
        gh<_i30.ClearCartUsecase>(),
        gh<_i919.GetCartItemsUsecase>(),
        gh<_i1055.RemoveFromCartUsecase>(),
        gh<_i452.UpdateCartItemQuantityUsecase>(),
      ),
    );
    gh.factory<_i679.OrderBloc>(
      () => _i679.OrderBloc(
        gh<_i134.AddOrderUsecase>(),
        gh<_i987.UpdateOrderUsecase>(),
        gh<_i108.GetOrdersUsecase>(),
      ),
    );
    return this;
  }
}

class _$CustomModule extends _i193.CustomModule {}
