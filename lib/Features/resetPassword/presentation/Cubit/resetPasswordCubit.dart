import 'package:Admez/Features/resetPassword/presentation/Cubit/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/DioSetup.dart';


class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  late final DioClient _client;
  ResetPasswordCubit(this._client) : super(ResetPasswordInitial());

  Future<void> resetPassword(String email) async {
    emit(ResetPasswordLoading());

    try {

      final response = await sendResetPasswordRequest(email);

      if (response) {
        emit(ResetPasswordSuccess(true));
      } else {
        emit(ResetPasswordFailure("Failed to reset password"));
      }
    } catch (e) {
      emit(ResetPasswordFailure(e.toString()));
    }
  }


  Future<bool> sendResetPasswordRequest(String email) async {
  try {
    final response = await _client.dio.post("/account/forgot-password",
      data: {
        'email': email,
      },
    );

    if (response.statusCode == 200) {
      final data = response.data;
      return data['success'] ?? false;
    } else {
      final errorMessage = response.data['message'] ?? 'Failed sending you an email, try again later';
      throw errorMessage;
    }
  }
    catch (e) {
    throw e.toString();
    }
  }
}