import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/theme/app_colors.dart';
import 'package:i_store/features/Cart/bloc/cart_bloc.dart';
import 'package:i_store/features/Cart/bloc/cart_event.dart';
import 'package:i_store/features/Home/bloc/home_bloc.dart';
import 'package:i_store/features/Home/bloc/home_state.dart';
import 'package:i_store/features/Cart/ui/cart_tab.dart';
import 'package:i_store/features/Home/ui/pages/tabs/home_tab.dart';
import 'package:i_store/features/Profile/ui/profile_tab.dart';
import 'package:i_store/features/Home/ui/pages/tabs/search_tab.dart';
import 'package:i_store/l10n/l10n.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const _pages = [HomeTab(), SearchTab(), CartPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return Scaffold(
          extendBody: true,

          backgroundColor: AppColors.white,
          appBar: AppBar(
            title: Text(_title(context, state.selectedIndex)),
            surfaceTintColor: AppColors.white,
            scrolledUnderElevation: 0,
            actions: [
              if (state.selectedIndex == 2 &&
                  context.read<CartBloc>().state.items.isNotEmpty)
                IconButton(
                  icon: const Icon(CupertinoIcons.clear),
                  onPressed: () => context.read<CartBloc>().add(ClearCart()),
                ),
            ],
          ),
          body: _pages[state.selectedIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: state.selectedIndex,
            type: BottomNavigationBarType.fixed,
            backgroundColor: AppColors.white,
            onTap: (value) {
              context.read<HomeBloc>().add(NavigateToPage(index: value));
            },
            items: [
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.house),
                activeIcon: Icon(CupertinoIcons.house),
                label: S.of(context)!.home,
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.search),
                label: S.of(context)!.search,
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.cart),
                label: S.of(context)!.cart,
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.profile_circled),
                label: S.of(context)!.profile,
              ),
            ],
          ),
        );
      },
    );
  }

  String _title(BuildContext context, int index) {
    final l10n = S.of(context)!;
    return switch (index) {
      0 => l10n.home,
      1 => l10n.search,
      2 => l10n.cart,
      3 => l10n.profile,
      _ => l10n.products,
    };
  }
}
