// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:rawaquh/core/constant/custom_modal_bottom_sheet.dart';
// import 'package:rawaquh/core/constant/custom_svg_image.dart';
// import 'package:rawaquh/core/helpers/specing.dart';
// import 'package:rawaquh/core/utils/app_colors.dart';
//
// import '../../gen/assets.gen.dart';
// import 'language_cubit.dart';
//
// class LanguageSelectorWidget extends StatelessWidget {
//   const LanguageSelectorWidget({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<LanguageCubit, Locale>(
//       builder: (context, currentLocale) {
//         final isArabic = currentLocale.languageCode == 'ar';
//
//         return InkWell(
//           borderRadius: BorderRadius.circular(24.r),
//           onTap: () => showLanguageBottomSheet(context),
//           child: Container(
//             padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 10.h),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(24.r),
//               border: Border.all(
//                 color: AppColors.primaryColor.withValues(alpha: 0.15),
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withValues(alpha: 0.04),
//                   blurRadius: 12,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Row(
//               children: [
//                 CustomSvgImage(
//                   path: isArabic ? Assets.svg.ar : Assets.svg.en,
//                   width: 24.w,
//                   height: 24.h,
//                   fit: BoxFit.cover,
//                 ),
//
//                 horizontalSpace(10),
//
//                 Text(
//                   isArabic ? 'العربية' : 'English',
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     fontWeight: FontWeight.w600,
//                     color: AppColors.primaryColor,
//                   ),
//                 ),
//
//                 horizontalSpace(10),
//
//                 Icon(
//                   Icons.keyboard_arrow_down_rounded,
//                   color: AppColors.primaryColor,
//                   size: 20.sp,
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   static Future<void> showLanguageBottomSheet(BuildContext context) {
//     final currentLocale = context.read<LanguageCubit>().state;
//
//     return CustomModalBottomSheet.show(
//       context,
//       radius: 28,
//       child: BlocProvider.value(
//         value: context.read<LanguageCubit>(),
//         child: LanguageBottomSheetContent(currentLocale: currentLocale),
//       ),
//     );
//   }
// }
//
// class LanguageBottomSheetContent extends StatelessWidget {
//   final Locale currentLocale;
//
//   const LanguageBottomSheetContent({super.key, required this.currentLocale});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 20.h),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 40.w,
//             height: 4.h,
//             margin: EdgeInsets.only(top: 8.h, bottom: 24.h),
//             decoration: BoxDecoration(
//               color: Colors.grey.shade300,
//               borderRadius: BorderRadius.circular(10.r),
//             ),
//           ),
//
//           _buildLanguageOption(
//             context,
//             locale: const Locale('en', 'US'),
//             title: 'English (United States)',
//             flagPath: Assets.svg.en,
//           ),
//
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 12.w),
//             child: Divider(
//               height: 1.h,
//               thickness: 1,
//               color: Colors.grey.shade200,
//             ),
//           ),
//
//           _buildLanguageOption(
//             context,
//             locale: const Locale('ar', 'SA'),
//             title: 'العربية (المملكة العربية السعودية)',
//             flagPath: Assets.svg.ar,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildLanguageOption(
//     BuildContext context, {
//     required Locale locale,
//     required String title,
//     required String flagPath,
//   }) {
//     final isSelected = currentLocale.languageCode == locale.languageCode;
//
//     return Container(
//       margin: EdgeInsets.symmetric(vertical: 6.h),
//       decoration: BoxDecoration(
//         color: isSelected
//             ? AppColors.primaryColor.withValues(alpha: 0.06)
//             : Colors.transparent,
//         borderRadius: BorderRadius.circular(16.r),
//       ),
//       child: InkWell(
//         borderRadius: BorderRadius.circular(16.r),
//         onTap: () async {
//           final cubit = context.read<LanguageCubit>();
//           Navigator.pop(context);
//           await cubit.changeLanguage(locale);
//         },
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//           child: Row(
//             children: [
//               Container(
//                 width: 22.w,
//                 height: 22.h,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   border: Border.all(
//                     width: 2,
//                     color: isSelected
//                         ? AppColors.primaryColor
//                         : Colors.grey.shade400,
//                   ),
//                 ),
//                 child: Center(
//                   child: AnimatedContainer(
//                     duration: const Duration(milliseconds: 200),
//                     width: isSelected ? 10.w : 0,
//                     height: isSelected ? 10.h : 0,
//                     decoration: const BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: AppColors.primaryColor,
//                     ),
//                   ),
//                 ),
//               ),
//
//               horizontalSpace(12),
//
//               Expanded(
//                 child: Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 15.sp,
//                     fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
//                     color: AppColors.primaryColor,
//                   ),
//                 ),
//               ),
//
//               Container(
//                 width: 36.w,
//                 height: 36.h,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   border: Border.all(color: Colors.grey.shade200),
//                 ),
//                 child: ClipOval(
//                   child: CustomSvgImage(path: flagPath, fit: BoxFit.cover),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
