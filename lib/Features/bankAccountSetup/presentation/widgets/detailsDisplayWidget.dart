import 'package:flutter/material.dart';
import '../../../../core/utils/textStyles/textStyles.dart';

class CustomDataDisplayWidget extends StatelessWidget {
  final String displayText;
  final bool autoFormatText;
  final int? maxLines;
  final TextAlign? textAlign;

  const CustomDataDisplayWidget({
    super.key,
    required this.displayText,
    this.autoFormatText = true,
    this.maxLines,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(.1),
        // border: Border.all(color: Colors.grey.withOpacity(.3)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        autoFormatText ? _formatText(displayText) : displayText,
        style: AppTextStyles.blackRegularText.copyWith(
          fontSize: 18,
          color: Colors.black.withOpacity(.7),
          letterSpacing: 0,
        ),
        overflow: TextOverflow.ellipsis,
        maxLines: maxLines,
        softWrap: false,
        textAlign: textAlign,
      ),
    );
  }

  String _formatText(String text) {
    if (text.isEmpty) return text;

    // Handle all caps text (like "LA POSTE")
    if (text == text.toUpperCase()) {
      return text
          .toLowerCase()
          .split(' ')
          .map(
            (word) =>
                word.isNotEmpty
                    ? word[0].toUpperCase() + word.substring(1)
                    : '',
          )
          .join(' ');
    }

    // Handle other cases (optional)
    // You can add more formatting rules here if needed

    return text;
  }
}
