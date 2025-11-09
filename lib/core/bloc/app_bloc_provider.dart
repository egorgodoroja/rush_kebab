import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:rush_kebab/core/bloc/auth_bloc/auth_bloc.dart";
import "language_bloc/language_bloc.dart";

class AppBlocProvider extends StatelessWidget{
  final Widget child;

  const AppBlocProvider({
    required this.child,
    super.key
  });

  @override
  Widget build(BuildContext context){
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => LanguageBloc()),
        BlocProvider(create: (_) => AuthBloc())
      ],
      child: child
    );
  }
}