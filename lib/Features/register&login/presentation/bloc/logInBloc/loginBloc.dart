import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/FCM/NotificationsInit.dart';
import '../../../../../core/SharedPref/SharedPrefService.dart';
import '../../../domain/useCase/login&regUseCase.dart';
import '../event/events.dart';
import '../state/states.dart';



class loginBloc extends Bloc<AuthEvent, LoginState> {
  final Login login;
  final SharedPrefrenceServices _pref;

  loginBloc(this.login, this._pref) : super(AuthInitial()) {
    on<AuthLoginEvent>(submitedLogInForm);
  }

  Future<void> submitedLogInForm(AuthLoginEvent event, Emitter<LoginState> emit) async {


    try {
      print('before loading');
      emit(AuthLoading());
      print('after loading');
      // Get user tokens
      final userTokens = await login(LoginParams(
        mail: event.email,
        password: event.password,
      ));
      print('after userToken ');

      await userTokens.fold(
            (left) {
          emit(AuthError(left.message));
        },
            (right)  async {
          await setUpTokens(right.accessToken , right.refreshToken);



          if (right.setupComplete) {
            await FCMHandler.initialize();
            emit(AuthLoggedInWithSetup());
          } else {
            emit(AuthLoggedInWithNoSetup());
          }
        },
      );
    }
    catch(e){
      emit(AuthError("Failed logging you in!"));
    }
  }


  Future<void> setUpTokens ( String acces , String refresh) async {
    await _pref.setAccessToken(acces);
    print("completed seting acess token in shared preference");
    await _pref.setRefreshToken(refresh);
    print("completed seting refresh token in shared preference");

  }



}
