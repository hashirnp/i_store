import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/theme/app_theme.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Product/ui/pages/product_detail_page.dart';
import 'package:i_store/features/Product/ui/widgets/product_card.dart';
import 'package:i_store/features/Wishlist/bloc/wish_bloc.dart';
import 'package:i_store/features/Wishlist/bloc/wish_state.dart';
import 'package:i_store/l10n/l10n.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  static const double _checkoutBarHeight = 175;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context)!.wishList),
        leading: IconButton(
          onPressed: () => getIt<NavigationService>().pop(),
          icon: Icon(Icons.chevron_left_rounded, size: 32),
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<WishListBloc, WishListState>(
          builder: (context, state) {
            if (state.items.isEmpty) {
              return const _EmptyWishList();
            }

            return Stack(
              children: [
                ListView.separated(
                  padding: const EdgeInsets.fromLTRB(
                    16,
                    16,
                    16,
                    _checkoutBarHeight + 16, // 🔥 KEY FIX
                  ),
                  itemCount: state.items.length,
                  separatorBuilder: (_, _) => verticalSpace(8),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () => getIt<NavigationService>().push(
                        ProductDetailPage(product: state.items[index]),
                      ),
                      child: ProductCard(
                        item: state.items[index],
                        index: index,
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _EmptyWishList extends StatelessWidget {
  const _EmptyWishList();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              size: 64,
              color: AppTheme.textSecondary,
            ),
            verticalSpace(16),
            Text(
              S.of(context)!.wishlistEmptyTitle,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            verticalSpace(8),
            Text(
              S.of(context)!.wishlistEmptySubtitle,
              textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
