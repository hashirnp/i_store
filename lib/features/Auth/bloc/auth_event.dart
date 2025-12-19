sealed class AuthEvent {}

class AuthFormInitialized extends AuthEvent {}

class EmailChanged extends AuthEvent {
  final String email;
  EmailChanged(this.email);
}

class PasswordChanged extends AuthEvent {
  final String password;
  PasswordChanged(this.password);
}

class NameChanged extends AuthEvent {
  final String name;
  NameChanged(this.name);
}

class LoginSubmitted extends AuthEvent {}

class RegisterSubmitted extends AuthEvent {}

class ResetPasswordSubmitted extends AuthEvent {
  final String email;
  ResetPasswordSubmitted(this.email);
}

class ProfileImageSelected extends AuthEvent {
  final String imagePath; // keep it simple
  ProfileImageSelected(this.imagePath);
}


class LogOut extends AuthEvent {}