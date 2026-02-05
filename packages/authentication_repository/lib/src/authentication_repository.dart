import 'dart:async';

enum AuthenticationStatus { unknown, authenticated, unauthenticated }

class AuthenticationRepository {
  final controller = StreamController<AuthenticationStatus>();

  Stream<AuthenticationStatus> get status async* {
    yield AuthenticationStatus.unauthenticated;
    yield* controller.stream;
  }

  Future<void> logIn({required String userName, required String password}) async {
    Future.delayed(const Duration(seconds: 1), () {
      controller.add(AuthenticationStatus.authenticated);
    });
  }

  Future<void> logOut() async {
    controller.add(AuthenticationStatus.unauthenticated);
  }

  void dispose() => controller.close();
}
