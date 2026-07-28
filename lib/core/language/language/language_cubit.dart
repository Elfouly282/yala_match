import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

class LanguageCubit extends Cubit<Locale> {
  LanguageCubit(super.initialLocale);

  void changeLanguage(Locale locale, BuildContext context) async {
    await context.setLocale(locale);
    emit(locale);
  }
}
