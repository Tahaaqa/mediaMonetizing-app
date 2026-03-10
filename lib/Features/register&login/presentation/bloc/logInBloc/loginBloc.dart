import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/FCM/NotificationsInit.dart';
import '../../../../../core/SharedPref/SharedPrefService.dart';
import '../../../domain/useCase/login&regUseCase.dart';
import '../event/events.dart';
import '../state/states.dart';

class loginBloc extends Bloc<AuthEvent, LoginState> {
  final Login login;
  final Register register;
  final VerifyOtp verifyOtp;
  final ResendOtp resendOtp;
  final SharedPrefrenceServices _pref;

  loginBloc(this.login, this.register, this.verifyOtp, this.resendOtp, this._pref)
      : super(AuthInitial()) {
    on<AuthLoginEvent>(_onLogin);
    on<AuthRegisterEvent>(_onRegister);
    on<AuthVerifyOtpEvent>(_onVerifyOtp);
    on<AuthResendOtpEvent>(_onResendOtp);
  }

  // ─── Login ─────────────────────────────────────────────────────────────────
  Future<void> _onLogin(AuthLoginEvent event, Emitter<LoginState> emit) async {
    try {
      print('before loading');
      emit(AuthLoading());
      print('after loading');
      final userTokens = await login(LoginParams(mail: event.email, password: event.password));
      print('after userToken ');

      await userTokens.fold(
        (left) {
          emit(AuthError(left.message));
        },
        (right) async {
          await _saveTokens(right.accessToken, right.refreshToken);
          if (right.setupComplete) {
            await FCMHandler.initialize();
            emit(AuthLoggedInWithSetup());
          } else {
            emit(AuthLoggedInWithNoSetup());
          }
        },
      );
    } catch (e) {
      emit(AuthError("Failed logging you in!"));
    }
  }

  // ─── Register ——————————————————————————————————————————————————————————────
  Future<void> _onRegister(AuthRegisterEvent event, Emitter<LoginState> emit) async {
    try {
      emit(AuthLoading());
      final result = await register(event.email, event.password);
      result.fold(
        (left) => emit(AuthError(left.message)),
        (_) => emit(OtpSentState(event.email)),
      );
    } catch (e) {
      emit(AuthError("Registration failed. Please try again."));
    }
  }

  // ─── Verify OTP ———————————————————————————————————————————————————————————
  Future<void> _onVerifyOtp(AuthVerifyOtpEvent event, Emitter<LoginState> emit) async {
    try {
      emit(OtpVerifyingState());
      final result = await verifyOtp(event.email, event.otp);
      await result.fold(
        (left) async => emit(AuthError(left.message)),
        (right) async {
          await _saveTokens(right.accessToken, right.refreshToken);
          await FCMHandler.initialize();
          emit(AuthLoggedInWithNoSetup()); // New accounts always go to setup
        },
      );
    } catch (e) {
      emit(AuthError("Verification failed. Please try again."));
    }
  }

  // ─── Resend OTP ———————————————————————————————————————————————————————————
  Future<void> _onResendOtp(AuthResendOtpEvent event, Emitter<LoginState> emit) async {
    try {
      emit(AuthLoading());
      final result = await resendOtp(event.email);
      result.fold(
        (left) => emit(AuthError(left.message)),
        (_) => emit(OtpResentState(event.email)),
      );
    } catch (e) {
      emit(AuthError("Failed to resend code. Please try again."));
    }
  }

  // ─── Helpers ———————————————————————————————————————————————————————————————
  Future<void> _saveTokens(String access, String refresh) async {
    await _pref.setAccessToken(access);
    await _pref.setRefreshToken(refresh);
    print("tokens saved");
  }
}
