sealed class AuthenticationEvents {
  const AuthenticationEvents();
}

class AuthenticationSubscriptionRequested extends AuthenticationEvents {}

class AuthenticationLogoutPressed extends AuthenticationEvents {}
