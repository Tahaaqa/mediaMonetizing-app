import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_custom_tabs/flutter_custom_tabs.dart' as custom_tabs;

import '../../../../core/utils/textStyles/textStyles.dart';

class PrivacyAndTerms extends StatelessWidget {
  const PrivacyAndTerms({super.key});

  Future<void> _launchWithCustomTabs(String url) async {
    try {
      await custom_tabs.launchUrl(
        Uri.parse(url),
        customTabsOptions: custom_tabs.CustomTabsOptions(
          colorSchemes: custom_tabs.CustomTabsColorSchemes.defaults(),
          urlBarHidingEnabled: true,
          showTitle: true,
        ),
      );
    } on PlatformException catch (e) {
      debugPrint('Custom Tabs failed, falling back to browser: $e');
      //await _launchWithBrowser();
    } catch (e) {
      debugPrint('Custom Tabs error: $e');
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: 'By logging in, you agree to our ',
        style: AppTextStyles.caption.copyWith(fontSize: 12),
        children: [
          TextSpan(
            text: 'Terms of Service',
            style: AppTextStyles.bottomLoginTextUrls,
            recognizer:
                TapGestureRecognizer()
                  ..onTap = () {
                    _launchWithCustomTabs("https://www.duckie.im/terms-of-use");
                  },
          ),
          const TextSpan(text: ' and '),
          TextSpan(
            text: 'Privacy Policy',
            style: AppTextStyles.bottomLoginTextUrls,
            recognizer:
                TapGestureRecognizer()
                  ..onTap = () {
                    _launchWithCustomTabs(
                      "https://www.duckie.im/privacy-policies",
                    );
                  },
          ),
          const TextSpan(text: '.'),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
