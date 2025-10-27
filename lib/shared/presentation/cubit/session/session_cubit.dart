import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../features/auth/domain/usecases/get_tokens.dart';

part 'session_state.dart';
part 'session_cubit.freezed.dart';

class SessionCubit extends Cubit<SessionState> {
  final GetTokens _getTokens;

  SessionCubit({required GetTokens getTokens})
    : _getTokens = getTokens,
      super(const SessionState.initial());

  // Called once on app start (ShellRoute)
  Future<void> init() async {
    final token = await _getTokens.accessToken();
    if (token == null || token.isEmpty) {
      if (isClosed) return;

      emit(SessionState.unauthenticated());
      return;
    }
  }

  // Call on logout
  Future<void> onLoggedOut() async {
    emit(const SessionState.unauthenticated());
  }

  void onAvatarUpdated(String? avatarUrl) {
    state.maybeWhen(
      authenticated: (fullName, _) {
        emit(
          SessionState.authenticated(fullName: fullName, avatarUrl: avatarUrl),
        );
      },
      orElse: () {},
    );
  }

  Future<String?> getAccessToken() {
    return _getTokens.accessToken();
  }
}
