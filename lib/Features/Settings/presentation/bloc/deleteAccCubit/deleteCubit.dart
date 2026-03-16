import 'package:Lumio/Features/Settings/presentation/bloc/deleteAccCubit/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/SharedPref/SharedPrefService.dart';
import '../../../../../core/network/DioSetup.dart';

class DeleteAccountCubit extends Cubit<DeleteAccountState> {
  late DioClient _client;
  late SharedPrefrenceServices _pref ;

  DeleteAccountCubit( this._client ,  this._pref ) : super(DeleteAccountInitial());

  Future<void> deleteAccount( ) async {
    emit(DeleteAccountInProgress());

    try {

      final response = await _client.dio.delete(
        '/account/delete',
      );

      if (response.statusCode == 200) {
        await _pref.clearSharedPref();
        emit(DeleteAccountSuccess());
      }else {
        final errorMessage = response.data['message'] ?? 'Failed fetching funds details';
        emit(DeleteAccountFailure(error: errorMessage ));

      }



    } catch (e) {
      emit(DeleteAccountFailure(error: e.toString()));
    }
  }
}