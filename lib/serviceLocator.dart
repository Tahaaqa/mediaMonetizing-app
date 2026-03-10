import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'AppStartCubit/cubit/appStartCubit.dart';
import 'Features/Funds/data/fundsRemote/fundsRemote.dart';
import 'Features/Funds/data/repoImpl/repoImpl.dart';
import 'Features/Funds/domain/repo/repoFunds.dart';
import 'Features/Funds/domain/useCases/getFundsDataUseCase.dart';
import 'Features/Funds/domain/useCases/requestPayoutUseCase.dart';
import 'Features/Funds/presentation/bloc/fundsDetailsBloc/bloc.dart';
import 'Features/Funds/presentation/bloc/withdrawBloc/bloc.dart';
import 'Features/LinksPreview/data/remoteDataSource/remoteDataSource.dart';
import 'Features/LinksPreview/data/repoImpl/repoImpl.dart';
import 'Features/LinksPreview/domain/repository/linkRepo.dart';
import 'Features/LinksPreview/domain/useCase/getLinksUseCase.dart';
import 'Features/LinksPreview/presentation/bloc/LinksBloc.dart';
import 'Features/Settings/data/remoetDataSource/remoteDataSourceSettings.dart';
import 'Features/Settings/data/repoImpl/repoImplSettings.dart';
import 'Features/Settings/domain/SettingRepo/repo.dart';
import 'Features/Settings/domain/useCase/settingsUseCase.dart';
import 'Features/Settings/presentation/bloc/SettingsBloc/bloc.dart';
import 'Features/Settings/presentation/bloc/deleteAccCubit/deleteCubit.dart';
import 'Features/accountSetup/data/remoteDataSource/remoteDataSourceSetup.dart';
import 'Features/accountSetup/data/repoImpl/SetupRepoImpl.dart';
import 'Features/accountSetup/domain/Repository/SetupRepository.dart';
import 'Features/accountSetup/domain/UseCases/SetupSubmitUseCase.dart';
import 'Features/accountSetup/presentation/bloc/SetupBloc.dart';
import 'Features/bankAccountSetup/data/remoteDataSource/bankRemoteDataSource.dart';
import 'Features/bankAccountSetup/data/repoImpl/bankRepoImpl.dart';
import 'Features/bankAccountSetup/domain/repo/bankingRepo.dart';
import 'Features/bankAccountSetup/domain/useCases/bankDetailsUseCase.dart';
import 'Features/bankAccountSetup/domain/useCases/postBankDetailsUseCase.dart';
import 'Features/bankAccountSetup/presentation/bloc/bankingBloc.dart';
import 'Features/createLink/data/remoteData/remoteDataSource.dart';
import 'Features/createLink/data/repoImpl/MediaCreationRepoImpl.dart';
import 'Features/createLink/domain/repository/MeidaCreationRepo.dart';
import 'Features/createLink/domain/useCases/FileCreationUseCase.dart';
import 'Features/createLink/domain/useCases/MediaCreationUseCase.dart';
import 'Features/createLink/presentation/bloc/CreateMediaBloc.dart';
import 'Features/linkDetails/data/remoteDataSource/remoteDataSource.dart';
import 'Features/linkDetails/data/repoImpl/repoImpl.dart';
import 'Features/linkDetails/domain/repo/linkDetRepo.dart';
import 'Features/linkDetails/domain/useCase/expireLinkUseCase.dart';
import 'Features/linkDetails/domain/useCase/linkDetUseCase.dart';
import 'Features/linkDetails/presentation/bloc/ExpiryBloc/ExpiryBloc.dart';
import 'Features/linkDetails/presentation/bloc/detailsBloc/detailBloc.dart';
import 'Features/register&login/data/remoteData/remoteDataSource.dart';
import 'Features/register&login/data/repoImpl/repositoryImpl.dart';
import 'Features/register&login/domain/repository/repository.dart';
import 'Features/register&login/domain/useCase/login&regUseCase.dart';
import 'Features/register&login/presentation/bloc/logInBloc/loginBloc.dart';
import 'Features/resetPassword/presentation/Cubit/resetPasswordCubit.dart';
import 'core/SharedPref/SharedPrefService.dart';
import 'core/network/DioSetup.dart';
import 'core/utils/routes/routes.dart';



final GetIt getIt = GetIt.instance;

Future<void> SetupServiceLocator () async {

  //shared pref instance and shared prefService ...$
  //SharedPreferences.setMockInitialValues({});
  final SharedPreferences prefInstance = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(prefInstance);
  getIt.registerLazySingleton<SharedPrefrenceServices>(()=> SharedPrefrenceServices(getIt()));


  //networking instances [Dio , DioInterceptors] ...
  getIt.registerSingleton<DioClient>(DioClient(getIt()));

  //App Routing for all app and initializing the initial route
  getIt.registerSingleton<Routing>(Routing());


  //                    BLOCS HERE                                        //
  //app Started Cubit for authenticated and unauthenticated users to be redirected to the right screen


  //app start cubit form authorization *** HERE ***-----------------------------------------------------------------
  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt<SharedPrefrenceServices>(), getIt<DioClient>()));





  // login register --------------------------------------------------------------------------------------------------
  getIt.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(getIt<DioClient>()));
  getIt.registerLazySingleton<LoginRepository>(() => loginRepoImpl(repo: getIt<AuthRemoteDataSource>()));
  getIt.registerFactory<Login>( ()=>  Login(getIt<LoginRepository>()));
  getIt.registerFactory<Register>( ()=>  Register(getIt<LoginRepository>()));
  getIt.registerFactory<VerifyOtp>( ()=>  VerifyOtp(getIt<LoginRepository>()));
  getIt.registerFactory<ResendOtp>( ()=>  ResendOtp(getIt<LoginRepository>()));
  getIt.registerFactory<loginBloc>( ()=>  loginBloc(
    getIt<Login>(),
    getIt<Register>(),
    getIt<VerifyOtp>(),
    getIt<ResendOtp>(),
    getIt<SharedPrefrenceServices>(),
  ));



  // Setup Account  ---------------------------------------------------------------------------------------------------

  getIt.registerLazySingleton<SetupRemoteDataSource>(() => SetupRemoteDataSourceImpl(getIt<DioClient>()));
  getIt.registerLazySingleton<SetupRepository>(() => SetupRepoImpl(remote: getIt<SetupRemoteDataSource>()));
  getIt.registerFactory<SetupUseCase>( ()=> SetupUseCase(getIt<SetupRepository>()));
  getIt.registerFactory<SetupBloc>(()=>  SetupBloc(getIt<SetupUseCase>() ));



  // Create media  ---------------------------------------------------------------------------------------------------

  getIt.registerLazySingleton<MediaRemoteDataSource>(() => MediaRemoteDataSourceImpl(getIt<DioClient>()));
  getIt.registerLazySingleton<MediaCreationRepository>(() => MediaCreationRepoImpl(remote: getIt<MediaRemoteDataSource>()));
  getIt.registerFactory<UploadMediasUseCase>( ()=> UploadMediasUseCase(getIt<MediaCreationRepository>()));
  getIt.registerFactory<UploadFilesUseCase>( ()=> UploadFilesUseCase(getIt<MediaCreationRepository>()));
  getIt.registerFactory<MediaCreationBloc>(()=>  MediaCreationBloc(getIt<UploadMediasUseCase>() , getIt<UploadFilesUseCase>()));




  // All media data  ---------------------------------------------------------------------------------------------------

  getIt.registerLazySingleton<LinkRemote>(() => linksremoteImpl(getIt<DioClient>()));
  getIt.registerLazySingleton<FectLinks>(() => fetchLinksImpl(remote: getIt<LinkRemote>()));
  getIt.registerFactory<GetLinksUseCase>( ()=> GetLinksUseCase(getIt<FectLinks>()));
  getIt.registerFactory<LinksBloc>(()=>  LinksBloc(getIt<GetLinksUseCase>() ));



  // Get media details  ---------------------------------------------------------------------------------------------------

  getIt.registerLazySingleton<remoteDataSource>(() => remoteDataSourceImpl(getIt<DioClient>()));
  getIt.registerLazySingleton<linkDetRepo>(() => linkDetRepoImpl(remote : getIt<remoteDataSource>()));
  getIt.registerFactory<linkDetUseCase>( ()=> linkDetUseCase(getIt<linkDetRepo>()));
  getIt.registerFactory<DetailsBloc>(()=>  DetailsBloc(getIt<linkDetUseCase>() ));


  // expire media link  ---------------------------------------------------------------------------------------------------

      //getIt.registerLazySingleton<remoteDataSource>(() => remoteDataSourceImpl(getIt<DioClient>()));
      //getIt.registerLazySingleton<linkDetRepo>(() => linkDetRepoImpl(remote : getIt<remoteDataSource>()));
  getIt.registerFactory<linkExpiryUseCase>( ()=> linkExpiryUseCase(getIt<linkDetRepo>()));
  getIt.registerFactory<ExpireBloc>(()=>  ExpireBloc(getIt<linkExpiryUseCase>() ));



  // delete account cubit  ---------------------------------------------------------------------------------------------------
  getIt.registerFactory<DeleteAccountCubit>(() => DeleteAccountCubit(getIt<DioClient>() , getIt<SharedPrefrenceServices>()));


  // Banking details  ---------------------------------------------------------------------------------------------------

  getIt.registerLazySingleton<BankremoteDataSource>(() => BankremoteDataSourceImpl(getIt<DioClient>()));
  getIt.registerLazySingleton<BankingRepo>(() => BankRepoImpl(remote : getIt<BankremoteDataSource>()));
  getIt.registerFactory<BankDetailsUseCase>( ()=> BankDetailsUseCase(getIt<BankingRepo>()));
  getIt.registerFactory<BankSubmitUseCase>( ()=> BankSubmitUseCase(getIt<BankingRepo>()));
  getIt.registerFactory<BankingBloc>(()=>  BankingBloc(getIt<BankDetailsUseCase>()  , getIt<BankSubmitUseCase>() ));



  // Get Funds details  ---------------------------------------------------------------------------------------------------

  getIt.registerLazySingleton<fundsRemoteDataSource>(() => FundsRemoteDataSourceImpl(getIt<DioClient>()));
  getIt.registerLazySingleton<FundsRepo>(() => FundsRepoImpl(remote : getIt<fundsRemoteDataSource>()));
  getIt.registerFactory<FundsUseCase>( ()=> FundsUseCase(getIt<FundsRepo>()));
  getIt.registerFactory<FundsDetailsBloc>(()=>  FundsDetailsBloc(getIt<FundsUseCase>() ));







  // Request withdraw  ---------------------------------------------------------------------------------------------------

  getIt.registerFactory<WithdrawUseCase>( ()=> WithdrawUseCase(getIt<FundsRepo>()));
  getIt.registerFactory<WithdrawBloc>(()=>  WithdrawBloc(getIt<WithdrawUseCase>() ));


  // Get Settings details  ---------------------------------------------------------------------------------------------------

  getIt.registerLazySingleton<remoteDataSourceSettings>(() => remoteDataSourceImplSettings(getIt<DioClient>()));
  getIt.registerLazySingleton<SettingsRepo>(() => SettingsRepoImpl(remote : getIt<remoteDataSourceSettings>()));
  getIt.registerFactory<SettingsUseCase>( ()=> SettingsUseCase(getIt<SettingsRepo>()));
  getIt.registerFactory<SettingsBloc>(()=>  SettingsBloc(getIt<SettingsUseCase>() ));


  // Reset Password Cubit  ---------------------------------------------------------------------------------------------------


  getIt.registerFactory<ResetPasswordCubit>( ()=> ResetPasswordCubit(getIt<DioClient>()));




}





