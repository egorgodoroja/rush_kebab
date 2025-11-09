import "package:flutter_bloc/flutter_bloc.dart";

class AppBlocObserver extends BlocObserver{
  @override
  void onTransition(Bloc bloc, Transition transition){
    super.onTransition(bloc, transition);
    print('Transition in Bloc $bloc from ${transition.currentState} to ${transition.nextState}');
  }
}