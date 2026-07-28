// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:rawaquh/core/app/app_start_screen.dart';
// import 'package:rawaquh/core/deep linking/navigation.dart';
// import 'package:rawaquh/core/di.dart';
// import 'package:rawaquh/core/funcations/app_functions.dart';
// import 'package:rawaquh/core/security/security_helper.dart';
// import 'package:rawaquh/features/onboarding/presentation/cubit/onboarding_cubit.dart';
// import 'package:rawaquh/features/profile/domain/usecases/change_language_usecase.dart';
//
// class LanguageCubit extends Cubit<Locale> {
//   LanguageCubit(super.initialLocale);
//
//   Future<void> changeLanguage(Locale locale) async {
//     final context = appNavigatorKey.currentContext!;
//
//     await context.setLocale(locale);
//     emit(locale);
//
//     if (!getIt<AuthStorage>().isAuthenticated) {
//       getIt<OnboardingCubit>().load();
//       return;
//     }
//
//     try {
//       await getIt<ChangeLanguageUsecase>()(locale.languageCode);
//     } catch (_) {}
//
//     AppFunctions.navigateToAndFinish(context, const AppStartScreen());
//   }
// }
