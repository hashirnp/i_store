import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Auth/bloc/auth_bloc.dart';
import 'package:i_store/features/Auth/bloc/auth_event.dart';
import 'package:i_store/features/Auth/bloc/auth_state.dart';
import 'package:i_store/features/Auth/ui/widgets/create_account_form.dart';
import 'package:i_store/features/Auth/ui/widgets/profile_image_picker.dart';
import 'package:i_store/l10n/l10n.dart';
import 'package:image_picker/image_picker.dart';

class CreateAccountPage extends StatelessWidget {
  const CreateAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 24),

              Text(
                S.of(context)!.createAccount,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500),
              ),

              verticalSpace(24),

              BlocBuilder<AuthBloc, AuthState>(
                buildWhen: (p, c) => p.form.profileImage != c.form.profileImage,
                builder: (context, state) {
                  return ProfileImagePicker(
                    image: state.form.profileImage != null
                        ? FileImage(File(state.form.profileImage!))
                        : null,
                    onTap: () async {
                      final path = await pickImage();
                      // ignore: use_build_context_synchronously
                      context.read<AuthBloc>().add(ProfileImageSelected(path));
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
    );
  }

  Future<dynamic> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    return image?.path;
  }
}
