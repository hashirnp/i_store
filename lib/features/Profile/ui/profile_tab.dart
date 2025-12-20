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
import 'package:i_store/features/Wishlist/ui/wishlist_page.dart';
import 'package:i_store/l10n/l10n.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const _ProfileHeader(),
            verticalSpace(24),
            const _ProfileActions(),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    final name = getIt<FirebaseAuth>().currentUser?.displayName ?? "Hashir";
    final email = getIt<FirebaseAuth>().currentUser?.email ?? "Hashir";
    final imageUrl =
        getIt<FirebaseAuth>().currentUser?.photoURL ??
        "assets/images/default_profile.jpg";

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: AppTheme.borderColor,
            backgroundImage: getIt<FirebaseAuth>().currentUser?.photoURL == null
                ? AssetImage(imageUrl)
                : NetworkImage(imageUrl),
          ),
          horizontalSpace(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                verticalSpace(4),
                Text(email, style: TextStyle(color: AppTheme.textSecondary)),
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
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _ActionTile(
            icon: Icons.language_outlined,
            title: S.of(context)!.changeLanguage,
            onTap: () {
              _showLanguageBottomSheet(context);
            },
          ),
          const Divider(height: 0, thickness: 0.2),
          _ActionTile(
            icon: Icons.shop,
            title: S.of(context)!.wishList,
            onTap: () {
              getIt<NavigationService>().push(WishlistPage());
            },
          ),
          const Divider(height: 0, thickness: 0.2),
          _ActionTile(
            icon: Icons.refresh,
            title: S.of(context)!.myOrders,
            onTap: () {
              getIt<NavigationService>().push(MyOrdersPage());
            },
          ),
          const Divider(height: 0, thickness: 0.2),
          BlocConsumer<AuthBloc, AuthState>(
            listenWhen: (previous, current) =>
                previous.submission.status != current.submission.status,
            listener: (context, state) {
              if (state.submission.status == AuthStatus.unauthenticated) {
                
                getIt<NavigationService>().pushReplacement(LoginPage());
              }
            },
            builder: (context, state) {
              return _ActionTile(
                icon: Icons.logout,
                isLoading: state.submission.status == AuthStatus.loading,
                title: S.of(context)!.logout,
                isDestructive: true,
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
      leading: Icon(icon, color: color),

      title: isLoading
          ? const Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(child: CircularProgressIndicator(strokeWidth: 2)),
            )
          : Text(
              title,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),

      trailing: isLoading ? null : const Icon(Icons.chevron_right),

      onTap: isLoading ? null : onTap,
    );
  }
}

void _showLanguageBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    useSafeArea: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
    ),
    builder: (_) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                S.of(context)!.changeLanguage,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              verticalSpace(16),
              ListTile(
                title: const Text("English"),
                onTap: () {
                  context.read<LocaleBloc>().add(
                    ChangeLocale(localeCode: "en"),
                  );
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text("Malayalam"),
                onTap: () {
                  context.read<LocaleBloc>().add(
                    ChangeLocale(localeCode: "ml"),
                  );
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}
