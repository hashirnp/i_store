import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/theme/app_theme.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Auth/bloc/auth_bloc.dart';
import 'package:i_store/features/Auth/bloc/auth_event.dart';
import 'package:i_store/features/Auth/bloc/auth_state.dart';
import 'package:i_store/features/Auth/ui/pages/login_page.dart';
import 'package:i_store/features/Locale/bloc/locale_bloc.dart';
import 'package:i_store/features/Order/ui/my_orders_page.dart';
import 'package:i_store/features/Wishlist/bloc/wish_bloc.dart';
import 'package:i_store/features/Wishlist/bloc/wish_event.dart';
import 'package:i_store/features/Wishlist/ui/wishlist_page.dart';
import 'package:i_store/l10n/l10n.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const _ProfileHeader(),
              verticalSpace(20),
              const _ProfileActions(),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    final user = getIt<FirebaseAuth>().currentUser;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor.withValues(alpha: .95),
            AppTheme.primaryColor,
          ],
        ),
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .15),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.white.withValues(alpha: .3),
            backgroundImage: user?.photoURL != null
                ? NetworkImage(user!.photoURL!)
                : const AssetImage("assets/images/default_profile.jpg")
                      as ImageProvider,
          ),
          horizontalSpace(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user?.displayName ?? "Guest User",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                verticalSpace(4),
                Text(
                  user?.email ?? "",
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: .85),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileActions extends StatelessWidget {
  const _ProfileActions();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .06),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          _ActionTile(
            icon: Icons.language_outlined,
            title: S.of(context)!.changeLanguage,
            onTap: () => _showLanguageBottomSheet(context),
          ),
          _divider(),
          _ActionTile(
            icon: Icons.favorite_border,
            title: S.of(context)!.wishList,
            onTap: () => getIt<NavigationService>().push(WishlistPage()),
          ),
          _divider(),
          _ActionTile(
            icon: Icons.shopping_bag_outlined,
            title: S.of(context)!.myOrders,
            onTap: () => getIt<NavigationService>().push(MyOrdersPage()),
          ),
          _divider(),
          BlocConsumer<AuthBloc, AuthState>(
            listenWhen: (p, c) => p.submission.status != c.submission.status,
            listener: (context, state) {
              if (state.submission.status == AuthStatus.unauthenticated) {
                getIt<WishListBloc>().add(ClearWishListLocal());
                getIt<NavigationService>().pushReplacement(LoginPage());
              }
            },
            builder: (context, state) {
              return _ActionTile(
                icon: Icons.logout,
                title: S.of(context)!.logout,
                isDestructive: true,
                isLoading: state.submission.status == AuthStatus.loading,
                onTap: () {
                  context.read<AuthBloc>().add(LogOut());
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _divider() => const Divider(height: 1, thickness: .2);
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDestructive;
  final bool isLoading;

  const _ActionTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.isDestructive = false,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? AppTheme.error : AppTheme.textPrimary;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Icon(icon, color: color),
      title: isLoading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(
              title,
              style: TextStyle(color: color, fontWeight: FontWeight.w500),
            ),
      trailing: isLoading ? null : const Icon(Icons.chevron_right),
      onTap: isLoading ? null : onTap,
    );
  }
}

void _showLanguageBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppTheme.radiusLarge),
      ),
    ),
    builder: (_) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              verticalSpace(16),
              Text(
                S.of(context)!.changeLanguage,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              verticalSpace(12),
              _LanguageTile("English", "en"),
              _LanguageTile("Malayalam", "ml"),
            ],
          ),
        ),
      );
    },
  );
}

class _LanguageTile extends StatelessWidget {
  final String title;
  final String code;

  const _LanguageTile(this.title, this.code);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      onTap: () {
        context.read<LocaleBloc>().add(ChangeLocale(localeCode: code));
        Navigator.pop(context);
      },
    );
  }
}
