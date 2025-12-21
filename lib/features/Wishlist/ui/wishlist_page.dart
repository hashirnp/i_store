import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/theme/app_theme.dart';
import 'package:i_store/features/Product/ui/pages/product_detail_page.dart';
import 'package:i_store/features/Wishlist/bloc/wish_bloc.dart';
import 'package:i_store/features/Wishlist/bloc/wish_state.dart';
import 'package:i_store/features/Wishlist/ui/widgets/wishlist_item.dart';
import 'package:i_store/features/Wishlist/ui/widgets/wishlist_state_widgets.dart';
import 'package:i_store/l10n/l10n.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text(
          S.of(context)!.wishList,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        leading: IconButton(
          onPressed: () => getIt<NavigationService>().pop(),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<WishListBloc, WishListState>(
          builder: (context, state) {
            if (state.items.isEmpty) {
              return const EmptyWishlist();
            }

            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              itemCount: state.items.length,
              separatorBuilder: (c, i) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final product = state.items[index];

                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => getIt<NavigationService>().push(
                    ProductDetailPage(product: product),
                  ),
                  child: WishlistItem(item: product),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
