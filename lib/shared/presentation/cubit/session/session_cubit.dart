import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../features/auth/domain/values/logout_type.dart';
import '../../../../features/auth/domain/entities/user/user.dart';
import '../../../../features/auth/domain/usecases/get_tokens.dart';
import '../../../../features/auth/domain/usecases/get_user.dart';
import '../../../../features/auth/domain/usecases/logout_user.dart';

part 'session_state.dart';
part 'session_cubit.freezed.dart';

class SessionCubit extends Cubit<SessionState> {
  final GetTokens _getTokens;
  final GetUser _getUser;
  final LogoutUser _logoutUser;

  SessionCubit({
    required GetTokens getTokens,
    required GetUser getUser,
    required LogoutUser logoutUser,
  }) : _getTokens = getTokens,
       _getUser = getUser,
       _logoutUser = logoutUser,
       super(const SessionState.initial());

  // Called once on app start (ShellRoute)
  Future<void> init() async {
    final token = await _getTokens.accessToken();

    if (isClosed) return;

    if (token == null || token.isEmpty) {
      emit(SessionState.unauthenticated());
      return;
    }

    // Token exists, try to get user
    final user = await _getUser();

    if (isClosed) return;

    if (user != null) {
      emit(SessionState.authenticated(user: user));
    } else {
      emit(SessionState.unauthenticated());
    }
  }

  Future<void> logout({LogoutType type = LogoutType.currentDevice}) async {
    final result = await _logoutUser(type).run();

    result.fold(
      (failure) {
        // Handle failure if needed
      },
      (_) async {
        if (isClosed) return;
        emit(const SessionState.unauthenticated());
      },
    );
  }

  void onAvatarUpdated(String? avatarUrl) {
    state.maybeWhen(
      authenticated: (user) {
        emit(SessionState.authenticated(user: user));
      },
      orElse: () {},
    );
  }

  Future<String?> getAccessToken() {
    return _getTokens.accessToken();
  }
}
