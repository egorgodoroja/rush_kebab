import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:rush_kebab/core/bloc/app_bloc_provider.dart";
import "package:rush_kebab/core/bloc/language_bloc/language_bloc.dart";
import "package:rush_kebab/core/localization/app_localizations_setup.dart";
import "presentation/onboarding/first_page.dart";

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return AppBlocProvider(
      child: BlocBuilder<LanguageBloc, Locale>(
        builder: (context, locale){
          return MaterialApp(
            supportedLocales: AppLocalizationsSetup.supportedLocales,
            localizationsDelegates: AppLocalizationsSetup.supportedDelegates,
            locale: locale,
            home: const FirstPage(),
          );
        }
      )
    );
  }
}