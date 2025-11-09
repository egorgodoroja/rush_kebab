import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:rush_kebab/core/bloc/auth_bloc/auth_bloc.dart";
import "package:rush_kebab/core/utils/utils.dart";

import "onboarding_page.dart";

class FirstPage extends StatefulWidget{
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage>{

  @override
  void initState(){
    super.initState();

    context.read<AuthBloc>().add(InitAuth());
  }

  bool _navigated = false;

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.red,
      body: Center(
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state){
            if(state is AuthLoading){
              return const LoadingWidget();
            }
            if(state is UserEnteringPhoneNumber && !_navigated){
              _navigated = true;
              WidgetsBinding.instance.addPostFrameCallback((_) => goTo(context, const OnboardingPage(), clearAllPreviousRoutes: true));
            }
            return const SizedBox();
          }
        )
      )
    );
  }
}