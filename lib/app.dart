import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/theme/app_theme.dart';
import 'package:i_store/features/Auth/bloc/auth_bloc.dart';
import 'package:i_store/features/Cart/bloc/cart_event.dart';
import 'package:i_store/features/Checkout/bloc/check_out_bloc.dart';
import 'package:i_store/features/Home/bloc/home_bloc.dart';
import 'package:i_store/features/Locale/bloc/locale_bloc.dart';
import 'package:i_store/features/Order/bloc/order_bloc.dart';
import 'package:i_store/features/Product/bloc/product_bloc.dart';
import 'package:i_store/features/Splash/bloc/splash_bloc.dart';
import 'package:i_store/features/Splash/ui/pages/splash_page.dart';
import 'package:i_store/features/Cart/bloc/cart_bloc.dart';
import 'package:i_store/features/Wishlist/bloc/wish_bloc.dart';
import 'package:i_store/features/Wishlist/bloc/wish_event.dart';
import 'package:i_store/l10n/l10n.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      key: ValueKey(FirebaseAuth.instance.currentUser?.uid),
      providers: [
        BlocProvider(
          create: (ctx) => getIt<SplashBloc>()..add(CheckAppStart()),
        ),
        BlocProvider(create: (ctx) => getIt<AuthBloc>()),
        BlocProvider(create: (ctx) => getIt<CartBloc>()..add(LoadCartItems())),
        BlocProvider(
          create: (ctx) => getIt<ProductBloc>()..add(LoadProducts()),
        ),
        BlocProvider(create: (ctx) => getIt<HomeBloc>()),
        BlocProvider(create: (ctx) => getIt<LocaleBloc>()..add(LoadLocale())),
        BlocProvider(
          create: (ctx) => getIt<WishListBloc>()..add(LoadWishList()),
        ),
        BlocProvider(create: (ctx) => getIt<CheckoutBloc>()),
        BlocProvider(create: (ctx) => getIt<OrderBloc>()),
      ],
      child: BlocBuilder<LocaleBloc, LocaleState>(
        buildWhen: (previous, current) {
          return previous.localeCode != current.localeCode;
        },
        builder: (context, state) {
          return MaterialApp(
            title: "I Store",
            navigatorKey: getIt<NavigationService>().navigatorKey,
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            locale: Locale(state.localeCode),
            supportedLocales: S.supportedLocales,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            home: SplashPage(),
          );
        },
      ),
    );
  }
}
