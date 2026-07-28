// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../gen/assets.gen.dart';
// import '../utils/app_colors.dart';
// import '../utils/app_styles.dart';
// import '../utils/app_texts.dart';
// import 'custom_button.dart';
// import 'custom_svg_image.dart';
//
// class AppErrorWidget extends StatelessWidget {
//   const AppErrorWidget({
//     super.key,
//     this.onRetry,
//     this.showBackButton = false,
//   });
//
//   final VoidCallback? onRetry;
//
//   final bool showBackButton;
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 24.w),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             CustomSvgImage(
//               path: Assets.svg.errorIllustration,
//               height: 200.h,
//               width: 200.w,
//             ),
//             SizedBox(height: 28.h),
//             Text(
//               context.tr(AppTexts.errorTitle),
//               textAlign: TextAlign.center,
//               style: getBoldStyle(fontSize: 20.sp, color: AppColors.black),
//             ),
//             SizedBox(height: 10.h),
//             Text(
//               context.tr(AppTexts.errorMessage),
//               textAlign: TextAlign.center,
//               style: getRegularStyle(
//                 fontSize: 14.sp,
//                 color: AppColors.grey3,
//                 height: 1.5,
//               ),
//             ),
//             if (onRetry != null) ...[
//               SizedBox(height: 32.h),
//               CustomButton(
//                 width: double.infinity,
//                 height: 52.h,
//                 fontSize: 16.sp,
//                 useGradient: false,
//                 color: AppColors.primaryColor,
//                 txtcolor: AppColors.white,
//                 data: context.tr(AppTexts.tryAgain),
//                 onTap: onRetry,
//               ),
//             ],
//             if (showBackButton) ...[
//               SizedBox(height: 12.h),
//               TextButton(
//                 onPressed: () => Navigator.maybePop(context),
//                 child: Text(
//                   context.tr(AppTexts.profileDrawerCancel),
//                   style: getMediumStyle(
//                     fontSize: 14.sp,
//                     color: AppColors.primaryColor,
//                   ),
//                 ),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }
