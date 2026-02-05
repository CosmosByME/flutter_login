import 'package:authentication_repository/authentication_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_login/authentication/bloc/authentication_events.dart';
import 'package:flutter_login/authentication/bloc/authentication_state.dart';
import 'package:user_repository/user_repository.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvents, AuthenticationState> {
  final UserRepository _userRepository;
  final AuthenticationRepository _authenticationRepository;

  AuthenticationBloc(
    UserRepository userRepository,
    AuthenticationRepository authenticationRepository,
  ) : _authenticationRepository = authenticationRepository,
      _userRepository = userRepository,
      super(AuthenticationState.unknown()){
        on<AuthenticationSubscriptionRequested>(_onSubscriptionRequested);
        on<AuthenticationLogoutPressed>(_onLogoutPressed);
      }

  Future<void> _onSubscriptionRequested(
    AuthenticationEvents event,
    Emitter<AuthenticationState> emit,
  ) async {
    return emit.onEach(
      _authenticationRepository.status,
      onData: (status) async {
        switch (status) {
          case AuthenticationStatus.unauthenticated:
            return emit(AuthenticationState.unauthenticated());
          case AuthenticationStatus.authenticated:
            final user = await _getUser();
            return user != null
                ? emit(AuthenticationState.authenticated(user))
                : emit(const AuthenticationState.unauthenticated());
          case AuthenticationStatus.unknown:
            return emit(AuthenticationState.unknown());
        }
      },
      onError: addError,
    );
  }

  void _onLogoutPressed(
    AuthenticationEvents event,
    Emitter<AuthenticationState> emit,
  ) {
    _authenticationRepository.logOut();
  }

  Future<User?> _getUser() async {
    try {
      final user = await _userRepository.getUser();
      return user;
    } catch (e) {
      return null;
    }
  }
}
