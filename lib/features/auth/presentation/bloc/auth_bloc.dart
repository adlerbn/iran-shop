import 'package:injectable/injectable.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:iran_shop_hub/core/analytics/crash_reporting_service.dart';
import 'package:iran_shop_hub/features/auth/domain/entities/user_profile.dart';
import 'package:iran_shop_hub/features/auth/domain/repositories/auth_repository.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

final class AuthSessionChecked extends AuthEvent {
  const AuthSessionChecked();
}

final class AuthLoginRequested extends AuthEvent {
  const AuthLoginRequested({required this.email, required this.password});

  final String email;
  final String password;

  @override
  List<Object?> get props => [email, password];
}

final class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

enum AuthStatus { initial, loading, authenticated, unauthenticated }

class AuthState extends Equatable {
  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.errorMessage,
  });

  final AuthStatus status;
  final UserProfile? user;
  final String? errorMessage;

  AuthState copyWith({
    AuthStatus? status,
    UserProfile? Function()? user,
    String? Function()? errorMessage,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user != null ? user() : this.user,
      errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, user, errorMessage];
}

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required this._repository,
    required this._analytics,
    required this._crashReporting,
  })  : super(const AuthState()) {
    on<AuthSessionChecked>(_onSessionChecked);
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
  }

  final AuthRepository _repository;
  final AnalyticsService _analytics;
  final CrashReportingService _crashReporting;

  List<DemoCredential> get demoCredentials => _repository.demoCredentials;

  Future<void> _onSessionChecked(
    AuthSessionChecked event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final user = await _repository.getCurrentUser();
      if (user != null) {
        emit(state.copyWith(status: AuthStatus.authenticated, user: () => user));
      } else {
        emit(state.copyWith(status: AuthStatus.unauthenticated, user: () => null));
      }
    } catch (e, st) {
      await _crashReporting.recordError(e, st, reason: 'AuthSessionChecked');
      emit(state.copyWith(status: AuthStatus.unauthenticated, user: () => null));
    }
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading, errorMessage: () => null));
    try {
      final user = await _repository.login(
        email: event.email,
        password: event.password,
      );
      await _analytics.logAuthEvent(isLogin: true, userId: user.id);
      emit(
        state.copyWith(
          status: AuthStatus.authenticated,
          user: () => user,
          errorMessage: () => null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          errorMessage: e.toString,
        ),
      );
    }
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    final userId = state.user?.id ?? 'unknown';
    await _repository.logout();
    await _analytics.logAuthEvent(isLogin: false, userId: userId);
    emit(
      state.copyWith(
        status: AuthStatus.unauthenticated,
        user: () => null,
        errorMessage: () => null,
      ),
    );
  }
}
