import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter/material.dart";
import "package:rush_kebab/core/storage/hive_storage.dart";

part "language_event.dart";

class LanguageBloc extends Bloc<LanguageEvent, Locale>{
  LanguageBloc():super(Locale('ro')){
    on<CheckLocale>(_onCheckLocale);
    on<ChangeLanguage>(_onChangeLanguage);
  }

  Future<void> _onCheckLocale(CheckLocale event , Emitter<Locale> emit) async {
    String? lang = HiveStorage.I.getLang();
    emit(Locale(lang ?? 'ro'));
    if(lang==null){
      await HiveStorage.I.setLang('ro');
    }
  }

  Future<void> _onChangeLanguage(ChangeLanguage event, Emitter<Locale> emit) async {
    await HiveStorage.I.setLang(event.lang);
    emit(Locale(event.lang));
  }
}