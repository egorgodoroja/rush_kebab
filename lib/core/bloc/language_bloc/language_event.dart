part of "language_bloc.dart";

abstract class LanguageEvent{}

class CheckLocale extends LanguageEvent{}

class ChangeLanguage extends LanguageEvent{
  final String lang;

  ChangeLanguage(this.lang);

  @override
  String toString() => "Changing language to '$lang'";
}