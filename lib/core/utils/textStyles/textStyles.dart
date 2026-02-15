import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../colors/appColors.dart';

class AppTextStyles {
  // Headline Text Styles
  static  TextStyle header =  GoogleFonts.roboto(
      textStyle:
      const TextStyle(
        fontSize: 32.0,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
        letterSpacing: 0
      ));



  // Body Text Styles
  static  TextStyle bodyText1 = GoogleFonts.roboto(
      textStyle:
      const TextStyle(
        fontSize: 18.0,
        fontWeight: FontWeight.normal,
        color: AppColors.textPrimary,
        letterSpacing: 0
      ));

  static  TextStyle AvailableBalance = GoogleFonts.raleway (
      textStyle:
      const TextStyle(
        fontSize: 12.0,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
        letterSpacing:  1.5,
      ));

  static  TextStyle pendingBalance = GoogleFonts.raleway(
      textStyle:
      const TextStyle(
        fontSize: 12.0,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
        letterSpacing:  1.5,
      ));




  // payouts page designs
  static  TextStyle balanceTitles =   GoogleFonts.roboto(
      textStyle:
      const TextStyle(
        fontSize: 16.0,
        fontWeight: FontWeight.normal,
        color: AppColors.mainBlue,
        letterSpacing:  1.5,
      ));

  static  TextStyle balance =   GoogleFonts.roboto(
      textStyle:
      const TextStyle(
        fontSize: 32.0,
        fontWeight: FontWeight.normal,
        color: AppColors.mainBlue,
        letterSpacing: 0
      ));


// settings page design

  static  TextStyle btnTextSettings =   GoogleFonts.roboto(
      textStyle:
      const TextStyle(
        fontSize: 20.0,
        fontWeight: FontWeight.normal,
        color: AppColors.mainBlue,
        letterSpacing: 0
      ));


  //TEXT FIELDS DESIGNS
  static  TextStyle textFieldTitle =   GoogleFonts.roboto(
      textStyle:
      const TextStyle(
        fontSize: 16.0,
        fontWeight: FontWeight.bold,
        color: AppColors.mainBlue,
        letterSpacing:  0,
      ));


  static  TextStyle blackRegularText =   GoogleFonts.roboto(
      textStyle:
      const TextStyle(
        fontSize: 24.0,
        fontWeight: FontWeight.normal,
        color: AppColors.textPrimary,
        letterSpacing:  0
      ));


  static  TextStyle blackRegularTitle =   GoogleFonts.roboto(
      textStyle:
      const TextStyle(
        fontSize: 32.0,
        fontWeight: FontWeight.normal,
        color: AppColors.textPrimary,
        letterSpacing: 0
      ));

  static  TextStyle blueBoldTitle =   GoogleFonts.roboto(
      textStyle:
      const TextStyle(
        fontSize: 32.0,
        fontWeight: FontWeight.bold,
        color: AppColors.mainBlue,
        letterSpacing:  0,
      ));


// link text outside and inside

  static  TextStyle blackBoldTxtLink =   GoogleFonts.roboto(
      textStyle:
      const TextStyle(
        fontSize: 12.0,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
        letterSpacing:  0,
      ));


  static  TextStyle greyRegularTxtLink =   GoogleFonts.roboto(
      textStyle:
      const TextStyle(
        fontSize: 16.0,
        fontWeight: FontWeight.normal,
        color: AppColors.deepGreyTxt,
        letterSpacing:  0,
      ));



  // Caption Text Style
  static  TextStyle caption =  GoogleFonts.roboto(
      textStyle:
      const TextStyle(
        fontSize: 16.0,
        fontWeight: FontWeight.normal,
        color: AppColors.textSecondary,
        letterSpacing: 0
      ));


  static TextStyle bottomLoginTextUrls = GoogleFonts.roboto(
    textStyle: const TextStyle(
      fontWeight: FontWeight.normal,
      color: AppColors.primary,
      decoration: TextDecoration.underline,  // This adds the underline
      decorationStyle: TextDecorationStyle.solid,  // Style of the underline
      decorationColor: AppColors.primary,  // Color of the underline (optional)
      decorationThickness: 1.0,  // Thickness of the underline (optional)
      letterSpacing: 0,
    ),
  );



  static  TextStyle placeHolder =  GoogleFonts.roboto(
      textStyle:
      const TextStyle(
        fontSize: 24.0,
        fontWeight: FontWeight.normal,
        color: AppColors.textSecondary,
      ));



  // Button Text Style
  static  TextStyle buttonText =  GoogleFonts.roboto(
        textStyle:
        const TextStyle(
        fontSize: 32.0,
        fontWeight:FontWeight.w600,
        color: AppColors.mainBlue,
  ));



  // Error Text Style
  static  TextStyle errorText = GoogleFonts.roboto(
      textStyle:
      const TextStyle(
      fontSize:  14.0,
      fontWeight: FontWeight.normal,
      color: AppColors.error,
  ));




  // Success Text Style
  static  TextStyle successText =  GoogleFonts.roboto(
        textStyle:
        const TextStyle(
          fontSize:  14.0,
          fontWeight: FontWeight.normal,
          color: AppColors.success,
      ));
}
