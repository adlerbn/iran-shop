import 'package:iran_shop_hub/features/auth/domain/usecases/logout_use_case.dart';
import 'package:iran_shop_hub/features/auth/domain/usecases/login_use_case.dart';
import 'package:iran_shop_hub/features/auth/domain/usecases/restore_session_use_case.dart';
import 'package:iran_shop_hub/features/auth/domain/usecases/get_demo_credentials_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:bloc/bloc.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/core/analytics/crash_reporting_service.dart';
import 'package:iran_shop_hub/features/auth/domain/entities/user_profile.dart';
import 'package:iran_shop_hub/features/auth/domain/entities/demo_credential.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part 'events/auth_session_checked.dart';
part 'events/auth_login_requested.dart';
part 'events/auth_logout_requested.dart';
part 'auth_status.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required this._getDemoCredentials,
    required this._restoreSession,
    required this._login,
    required this._logout,
    required this._crashReporting,
  }) : super(const AuthState()) {
    on<AuthSessionChecked>(_onSessionChecked);
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
  }

  final GetDemoCredentialsUseCase _getDemoCredentials;
  final RestoreSessionUseCase _restoreSession;
  final LoginUseCase _login;
  final LogoutUseCase _logout;
  final CrashReportingService _crashReporting;

  List<DemoCredential> get demoCredentials => _getDemoCredentials();

  Future<void> _onSessionChecked(
    AuthSessionChecked event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final user = await _restoreSession();
      if (user != null) {
        emit(
          state.copyWith(status: AuthStatus.authenticated, user: () => user),
        );
      } else {
        emit(
          state.copyWith(status: AuthStatus.unauthenticated, user: () => null),
        );
      }
    } catch (e, st) {
      await _crashReporting.recordError(e, st, reason: 'AuthSessionChecked');
      emit(
        state.copyWith(status: AuthStatus.unauthenticated, user: () => null),
      );
    }
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading, errorMessage: () => null));
    try {
      final user = await _login(email: event.email, password: event.password);
      if (user == null) {
        emit(
          AuthState(
            status: AuthStatus.unauthenticated,
            errorMessage: appLanguage.strings.invalidCredentials,
          ),
        );
        return;
      }
      emit(
        state.copyWith(
          status: AuthStatus.authenticated,
          user: () => user,
          errorMessage: () => null,
        ),
      );
    } catch (e, st) {
      await _crashReporting.recordError(e, st, reason: 'AuthLoginRequested');
      emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          errorMessage: () => appLanguage.strings.tryAgain,
        ),
      );
    }
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    final userId = state.user?.id ?? 'unknown';
    await _logout(userId);
    emit(
      state.copyWith(
        status: AuthStatus.unauthenticated,
        user: () => null,
        errorMessage: () => null,
      ),
    );
  }
}
