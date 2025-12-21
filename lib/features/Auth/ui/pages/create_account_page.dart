import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Auth/bloc/auth_bloc.dart';
import 'package:i_store/features/Auth/bloc/auth_event.dart';
import 'package:i_store/features/Auth/bloc/auth_state.dart';
import 'package:i_store/features/Auth/ui/widgets/create_account_form.dart';
import 'package:i_store/features/Auth/ui/widgets/profile_image_picker.dart';
import 'package:i_store/features/Home/bloc/home_bloc.dart';
import 'package:i_store/features/Home/ui/pages/home_page.dart';
import 'package:i_store/l10n/l10n.dart';
import 'package:image_picker/image_picker.dart';

class CreateAccountPage extends StatelessWidget {
  const CreateAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (p, c) => p.submission.status != c.submission.status,
      listener: (context, state) {
        if (state.submission.status == AuthStatus.success) {
          context.read<HomeBloc>().add(NavigateToPage(index: 0));
          getIt<NavigationService>().pushAndRemoveUntil(const HomePage());
        }
      },
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () => getIt<NavigationService>().pop(),
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                ),

                verticalSpace(16),

                Text(
                  S.of(context)!.createAccount,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),

                verticalSpace(8),

                Text(
                  S.of(context)!.createAccountToContinueShopping,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey.shade600,
                  ),
                ),

                verticalSpace(32),

                Center(
                  child: BlocBuilder<AuthBloc, AuthState>(
                    buildWhen: (p, c) =>
                        p.form.profileImage != c.form.profileImage,
                    builder: (context, state) {
                      return ProfileImagePicker(
                        image: state.form.profileImage != null
                            ? FileImage(File(state.form.profileImage!))
                            : null,
                        onTap: () async {
                          final path = await pickImage();
                          // ignore: use_build_context_synchronously
                          context.read<AuthBloc>().add(
                            ProfileImageSelected(path!),
                          );
                        },
                      );
                    },
                  ),
                ),

                verticalSpace(32),

                CreateAccountForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<String?> pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    return image?.path;
  }
}
