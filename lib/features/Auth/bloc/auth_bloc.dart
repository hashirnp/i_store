import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/features/Auth/bloc/auth_event.dart';
import 'package:i_store/features/Auth/bloc/auth_state.dart';
import 'package:i_store/features/Auth/domain/usecases/complete_profile_usecase.dart';
import 'package:i_store/features/Auth/domain/usecases/forgot_password_usecase.dart';
import 'package:i_store/features/Auth/domain/usecases/login_usecase.dart';
import 'package:i_store/features/Auth/domain/usecases/logout_usecase.dart';
import 'package:i_store/features/Auth/domain/usecases/register_usecase.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUsecase loginUseCase;
  final RegisterUserUsecase registerUseCase;
  final CompleteProfileUsecase completeProfileUsecase;
  final LogoutUsecase logoutUsecase;
  final ForgotPasswordUsecase forgotPasswordUsecase;

  AuthBloc(
    this.loginUseCase,
    this.registerUseCase,
    this.completeProfileUsecase,
    this.logoutUsecase,
    this.forgotPasswordUsecase,
  ) : super(const AuthState()) {
    on<AuthFormInitialized>((event, emit) {
      emit(
        state.copyWith(
          form: state.form.copyWith(email: "", password: PasswordState("")),
          submission: const AuthSubmissionState(),
        ),
      );
    });

    on<EmailChanged>((e, emit) {
      emit(state.copyWith(form: state.form.copyWith(email: e.email)));
    });

    on<PasswordChanged>((e, emit) {
      emit(
        state.copyWith(
          form: state.form.copyWith(password: PasswordState(e.password)),
        ),
      );
    });

    on<NameChanged>((e, emit) {
      emit(state.copyWith(form: state.form.copyWith(name: e.name)));
    });

    on<ProfileImageSelected>((e, emit) {
      emit(
        state.copyWith(form: state.form.copyWith(profileImage: e.imagePath)),
      );
    });

    on<LoginSubmitted>((e, emit) async {
      if (!state.form.isLoginValid) return;

      emit(
        state.copyWith(
          submission: const AuthSubmissionState(status: AuthStatus.loading),
        ),
      );

      final result = await loginUseCase(
        email: state.form.email,
        password: state.form.password.value,
      );

      result.fold(
        (failure) => emit(
          state.copyWith(
            submission: AuthSubmissionState(
              status: AuthStatus.failure,
              error: failure.message,
            ),
          ),
        ),
        (_) => emit(
          state.copyWith(
            submission: AuthSubmissionState(status: AuthStatus.authenticated),
          ),
        ),
      );
    });

    on<RegisterSubmitted>((e, emit) async {
      if (!state.form.isRegisterValid) return;

      emit(
        state.copyWith(
          submission: const AuthSubmissionState(status: AuthStatus.loading),
        ),
      );

      final result = await registerUseCase(
        name: state.form.name,
        email: state.form.email,
        password: state.form.password.value,
      );

      result.fold(
        (failure) => emit(
          state.copyWith(
            submission: AuthSubmissionState(
              status: AuthStatus.failure,
              error: failure.message,
            ),
          ),
        ),
        (user) {
          emit(
            state.copyWith(
              submission: const AuthSubmissionState(
                status: AuthStatus.authenticated,
              ),
            ),
          );

          unawaited(
            completeProfileUsecase(
              uid: user.id!,
              profileImage: state.form.profileImage,
            ),
          );
        },
      );
    });

    on<ResetPasswordSubmitted>((e, emit) async {
      emit(
        state.copyWith(
          submission: const AuthSubmissionState(status: AuthStatus.loading),
        ),
      );

      final status = await forgotPasswordUsecase(email: state.form.email);
      status.fold(
        (failure) => emit(
          state.copyWith(
            submission: AuthSubmissionState(
              status: AuthStatus.failure,
              error: failure.message,
            ),
          ),
        ),
        (_) => emit(
          state.copyWith(
            submission: const AuthSubmissionState(status: AuthStatus.success),
          ),
        ),
      );
    });

    on<LogOut>((e, emit) async {
      emit(
        state.copyWith(
          submission: const AuthSubmissionState(status: AuthStatus.loading),
        ),
      );

      final result = await logoutUsecase();

      result.fold(
        (failure) => emit(
          state.copyWith(
            submission: AuthSubmissionState(
              status: AuthStatus.failure,
              error: failure.message,
            ),
          ),
        ),
        (_) {
          emit(
            const AuthState(
              submission: AuthSubmissionState(
                status: AuthStatus.unauthenticated,
              ),
            ),
          );
        },
      );
    });
  }
}
