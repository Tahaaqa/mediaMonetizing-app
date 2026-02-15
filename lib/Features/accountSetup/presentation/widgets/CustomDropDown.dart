import 'package:flutter/material.dart';
import 'package:country_picker_pro/country_picker_pro.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/countries/COUNTRIES_WITH_NO_IBANS.dart';

class CustomCountryDropdown extends StatefulWidget {
  final Country? selectedCountry;
  final Function(Country?) onCountrySelected;

  const CustomCountryDropdown({
    super.key,
    required this.selectedCountry,
    required this.onCountrySelected,
  });

  @override
  State<CustomCountryDropdown> createState() => _CustomCountryDropdownState();
}

class _CustomCountryDropdownState extends State<CustomCountryDropdown> {
  @override
  Widget build(BuildContext context) {
    final hasValue = widget.selectedCountry != null;

    return GestureDetector(
      onTap: _showCountryPicker,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color:
                hasValue
                    ? AppColors.mainBlue.withOpacity(0.3)
                    : Colors.grey[300]!,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color:
                    hasValue
                        ? AppColors.mainBlue.withOpacity(0.1)
                        : Colors.grey[100],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.public_rounded,
                color: hasValue ? AppColors.mainBlue : Colors.grey[600],
                size: 20,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Country',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (hasValue) ...[
                    Row(
                      children: [
                        Text(
                          widget.selectedCountry!.flagEmoji,
                          style: const TextStyle(fontSize: 18),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            widget.selectedCountry!.name,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey[800],
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ] else ...[
                    Text(
                      'Select your country',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[500],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Icon(
              hasValue
                  ? Icons.check_circle_rounded
                  : Icons.arrow_forward_ios_rounded,
              color: hasValue ? AppColors.mainBlue : Colors.grey[400],
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _showCountryPicker() {
    CountrySelector(
      context: context,
      remove: COUNTRIES_WITH_NO_IBANS,
      onSelect: (Country country) {
        setState(() {
          widget.onCountrySelected(country);
        });
      },
      borderRadius: 20,
      viewType: ViewType.bottomsheet,
      appBarBackgroundColour: Colors.white,
      appBarFontSize: 18,
      appBarFontWeight: FontWeight.w600,
      appBarTextColour: Colors.grey[800]!,
      appBarTextCenterAlign: true,
      backgroundColour: Colors.white,
      backIcon: Icons.arrow_back_rounded,
      backIconColour: Colors.grey[700]!,
      countryFontWeight: FontWeight.w500,
      countryTextColour: Colors.grey[800]!,
      countryTitleSize: 16,
      dividerColour: Colors.grey[200]!,
      alphabetScrollEnabledWidget: true,
      searchBarHintColor: Colors.black,
      searchBarTextColor: Colors.black26,
      showDragBar: true,
      showSearchBox: true,
    );
  }
}
