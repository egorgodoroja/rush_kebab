import "dart:io";

import "package:flutter_bloc/flutter_bloc.dart";
import "package:get_it/get_it.dart";
import "package:rush_kebab/core/client/client.dart";
import "package:rush_kebab/core/storage/hive_storage.dart";

part "auth_event.dart";
part "auth_state.dart";

class AuthBloc extends Bloc<AuthEvent, AuthState>{

  final _client = GetIt.I.get<Client>();

  AuthBloc():super(AuthLoading()){
    on<InitAuth>(_onInitAuth);
    on<SignIn>(_onSignIn);
    on<ConfirmCode>(_onConfirmCode);
  }

  Future<void> _onInitAuth(InitAuth event, Emitter<AuthState> emit) async {
    String? rt = HiveStorage.I.getRefreshToken();
    if(rt==null){
      emit(UserEnteringPhoneNumber());
      return;
    }
    try{
      Map<String, dynamic> newTokenPair = await _client.getPairOfTokensByRefresh(rt);
      GetIt.I.registerLazySingleton<String>(() => newTokenPair["jwt"]);
      await HiveStorage.I.setRefreshToken(newTokenPair["rt"]);
      emit(UserLoggedIn());
    } on OSError {
      emit(NoInternet());
    } catch(e){
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onSignIn(SignIn event, Emitter<AuthState> emit) async {
    try{
      await _client.signIn(event.phoneNumber);
      emit(UserEnteringConfirmationCode());
    } catch(e){
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onConfirmCode(ConfirmCode event, Emitter<AuthState> emit) async {

  }
}