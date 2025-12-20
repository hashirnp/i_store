import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/features/Auth/bloc/auth_event.dart';
import 'package:i_store/features/Auth/bloc/auth_state.dart';
import 'package:i_store/features/Auth/domain/usecases/forgot_password_usecase.dart';
import 'package:i_store/features/Auth/domain/usecases/login_usecase.dart';
import 'package:i_store/features/Auth/domain/usecases/register_usecase.dart';
import 'package:i_store/features/Splash/domain/usecases/logout_usecase.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUsecase loginUseCase;
  final RegisterUsecase registerUseCase;
  final LogoutUsecase logoutUsecase;
  final ForgotPasswordUsecase forgotPasswordUsecase;

  AuthBloc(
    this.loginUseCase,
    this.registerUseCase,
    this.logoutUsecase,
    this.forgotPasswordUsecase,
  ) : super(const AuthState()) {
    /// Form initialized
    on<AuthFormInitialized>((event, emit) {
      emit(
        state.copyWith(
          form: state.form.copyWith(email: "", password: PasswordState("")),
          submission: const AuthSubmissionState(),
        ),
      );
    });

    /// Email change
    on<EmailChanged>((e, emit) {
      emit(state.copyWith(form: state.form.copyWith(email: e.email)));
    });

    /// Password change
    on<PasswordChanged>((e, emit) {
      emit(
        state.copyWith(
          form: state.form.copyWith(password: PasswordState(e.password)),
        ),
      );
    });

    /// Name change (for register)
    on<NameChanged>((e, emit) {
      emit(state.copyWith(form: state.form.copyWith(name: e.name)));
    });

    /// Profile image selection
    on<ProfileImageSelected>((e, emit) {
      emit(
        state.copyWith(form: state.form.copyWith(profileImage: e.imagePath)),
      );
    });

    /// Login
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

    /// Register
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
        profileImage: state.form.profileImage,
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
            submission: const AuthSubmissionState(status: AuthStatus.success),
          ),
        ),
      );
    });

    /// Reset password (UI triggers this)
    on<ResetPasswordSubmitted>((e, emit) async {
      emit(
        state.copyWith(
          submission: const AuthSubmissionState(status: AuthStatus.loading),
        ),
      );
      // optional: call usecase later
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

    /// Logout
    on<LogOut>((e, emit) async {
      emit(
        state.copyWith(
          submission: const AuthSubmissionState(status: AuthStatus.loading),
        ),
      );
      await Future.delayed(const Duration(seconds: 3));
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
            state.copyWith(
              submission: const AuthSubmissionState(
                status: AuthStatus.unauthenticated,
              ),
            ),
          );
        },
      );
      // Handle logout logic if needed
      emit(const AuthState());
    });
  }
}
