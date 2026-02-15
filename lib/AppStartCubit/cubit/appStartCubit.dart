import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import '../../core/SharedPref/SharedPrefService.dart';
import '../../core/network/Connectivity.dart';
import '../../core/network/DioSetup.dart';
import '../state/appStartStates.dart';

class AuthCubit extends Cubit<AuthState> {
  late final SharedPrefrenceServices _pref;
  late final DioClient _client;
  AuthCubit(this._pref, this._client) : super(AuthInitial());

  Future<void> checkUserAuthentication() async {
    try {
      if (!await isInternetAvailable()) {
        emit(NotAuthenticated());
      }

      String? token = _pref.getAccessToken();

      if (token == null) {
        print("NO token to start app");
        emit(NotAuthenticated());
      } else {
        print("has token to start app");
        print("before route validfate");
        final response = await _client.dio.post(
          "/account/validate",
          options: Options(headers: {'authorization': 'Bearer $token'}),
        );
        print("after route validfate");
        print(response.statusCode);
        if (response.statusCode == 200 &&
            response.data["message"] == "Token is valid") {
          print("token is valid after verification in route");
          bool setup = response.data["stripeSetup"];
          if (setup) {
            emit(AuthorizedWithSetupComplete());
          } else {
            emit(AuthorizedWithSetupNotComplete());
          }
        } else {
          print("token is NOOOOOOOOT valid after verification in route");
          emit(NotAuthenticated());
        }
      }
    } catch (e) {
      print("error in appStartCubit with : $e");
    }
  }
}
