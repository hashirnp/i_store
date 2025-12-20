import 'package:equatable/equatable.dart';
import 'package:i_store/core/utils/extensions.dart';

class AuthState extends Equatable {
  final AuthFormState form;
  final AuthSubmissionState submission;

  const AuthState({
    this.form = const AuthFormState(),
    this.submission = const AuthSubmissionState(),
  });

  AuthState copyWith({AuthFormState? form, AuthSubmissionState? submission}) {
    return AuthState(
      form: form ?? this.form,
      submission: submission ?? this.submission,
    );
  }

  @override
  List<Object?> get props => [form, submission];
}

enum AuthStatus {
  initial,
  loading,
  success,
  failure,
  unauthenticated,
  authenticated,
}

class AuthSubmissionState extends Equatable {
  final AuthStatus status;
  final String? error;

  const AuthSubmissionState({this.status = AuthStatus.initial, this.error});

  AuthSubmissionState copyWith({AuthStatus? status, String? error}) {
    return AuthSubmissionState(status: status ?? this.status, error: error);
  }

  @override
  List<Object?> get props => [status, error];
}

class AuthFormState extends Equatable {
  final String name;
  final String email;
  final PasswordState password;
  final String? profileImage;

  const AuthFormState({
    this.name = '',
    this.email = '',
    this.password = const PasswordState(''),
    this.profileImage,
  });

  bool get isLoginValid => email.isValidEmail() && password.isValid;

  bool get isRegisterValid => name.isNotEmpty && isLoginValid;

  AuthFormState copyWith({
    String? name,
    String? email,
    PasswordState? password,
    String? profileImage,
  }) {
    return AuthFormState(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      profileImage: profileImage ?? this.profileImage,
    );
  }

  @override
  List<Object?> get props => [name, email, password, profileImage];
}

class PasswordState {
  final String value;

  const PasswordState(this.value);

  bool get hasUpperCase => value.hasUpperCase;
  bool get hasLowerCase => value.hasLowerCase;
  bool get hasDigit => value.hasDigit;
  bool get hasMinLength => value.hasMinLength;
  bool get isValid => value.isValidPassword;
}
