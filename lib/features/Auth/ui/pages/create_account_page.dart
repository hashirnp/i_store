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
    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (p, c) => p.submission.status != c.submission.status,

      listener: (context, state) {
        if (state.submission.status == AuthStatus.success) {
          context.read<HomeBloc>().add(NavigateToPage(index: 0));
          getIt<NavigationService>().pushAndRemoveUntil(HomePage());
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                verticalSpace(24),

                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () => getIt<NavigationService>().pop(),
                      icon: Icon(Icons.chevron_left, size: 32),
                    ),

                    Text(
                      S.of(context)!.createAccount,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(),
                  ],
                ),

                verticalSpace(24),

                BlocBuilder<AuthBloc, AuthState>(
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
                          ProfileImageSelected(path),
                        );
                      },
                    );
                  },
                ),

                verticalSpace(24),
                const CreateAccountForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<dynamic> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    return image?.path;
  }
}
