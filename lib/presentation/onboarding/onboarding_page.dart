import "package:flutter/material.dart";
import "package:rush_kebab/core/utils/utils.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:rush_kebab/core/bloc/language_bloc/language_bloc.dart";
import "package:rush_kebab/presentation/auth/phone_enter_page.dart";

class OnboardingPage extends StatefulWidget{
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage>{

  bool _active = false;

  @override
  Widget build(BuildContext context){
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.red,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: size.height*0.1),
          const ChooseLanguageWidget(),
          SizedBox(height: size.height*0.1),
          Text(
            trans(context, key: "welcome_to_rush"),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontFamily: "Vag",
              fontSize: 30
            )
          ),
          const SizedBox(height: 20),
          Text(
            trans(context, key: "combine_taste"),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontFamily: "Geologica",
              fontWeight: FontWeight.w600
            )
          ),
          SizedBox(height: size.height*0.1),
          NextButton(
            active: _active,
            onPressed: () => goTo(context, const PhoneEnterPage()),
          ),
          SizedBox(height: size.height*0.1),
          _buildAcceptTermsWidget(),

        ]
      )
    );
  }

  Widget _buildAcceptTermsWidget(){
    return Row(
      children: [
        Checkbox(
          value: _active,
          fillColor: WidgetStateProperty.all<Color>(Colors.orange),
          checkColor: Colors.white,
          onChanged: (value) => setState(() {
            _active = value!;
          }),
        ),
        Text(
          trans(context, key: "i_accept"),
          style: TextStyle(
            color: Colors.white,
            fontFamily: "Geologica"
          )
        ),
        const SizedBox(width: 5),
        InkWell(
          child: Text(
            trans(context, key: "terms_of_use"),
            style: TextStyle(color: Colors.blue, fontFamily: "Geologica", decoration: TextDecoration.underline)
          )
        ),
        const SizedBox(width: 5),
        Text(
          trans(context, key: "of_this_application"),
          style: TextStyle(
            color: Colors.white,
            fontFamily: "Geologica"
          )
        )
      ]
    );
  }
}

class ChooseLanguageWidget extends StatelessWidget {
  const ChooseLanguageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageBloc, Locale>(
      builder: (context, locale) {
        final imageFlagPath = switch (locale.languageCode) {
          'en' => 'assets/images/gb_flag.png',
          'ru' => 'assets/images/ru_flag.png',
          'ro' => 'assets/images/ro_flag.png',
          _ => 'assets/images/gb_flag.png', // fallback
        };

        return GestureDetector(
          onTap: () {
            // Пример: показать bottom sheet для выбора языка
            showModalBottomSheet(
              context: context,
              builder: (_) => _buildLanguagePicker(context),
            );
          },
          child: Image.asset(
            imageFlagPath,
            width: 36,
            height: 24,
            fit: BoxFit.cover,
          ),
        );
      },
    );
  }

  Widget _buildLanguagePicker(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          leading: Image.asset('assets/images/gb_flag.png', width: 32),
          title: const Text('English'),
          onTap: () => context.read<LanguageBloc>().add(ChangeLanguage('en')),
        ),
        ListTile(
          leading: Image.asset('assets/images/ro_flag.png', width: 32),
          title: const Text('Română'),
          onTap: () => context.read<LanguageBloc>().add(ChangeLanguage('ro')),
        ),
        ListTile(
          leading: Image.asset('assets/images/ru_flag.png', width: 32),
          title: const Text('Русский'),
          onTap: () => context.read<LanguageBloc>().add(ChangeLanguage('ru')),
        ),
      ],
    );
  }
}
