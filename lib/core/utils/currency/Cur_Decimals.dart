import 'dart:math';

import 'package:intl/intl.dart';

class CurrencyFormatter {
  static final Map<String, int> _currencyDecimalPlaces = {
    // Europe
    'EUR': 2,  // Euro (Austria, Belgium, Finland, France, Germany, etc.)
    'BGN': 2,  // Bulgarian Lev
    'HRK': 2,  // Croatian Kuna
    'CZK': 2,  // Czech Koruna
    'DKK': 2,  // Danish Krone
    'HUF': 2,  // Hungarian Forint
    'ISK': 0,  // Icelandic Króna (no decimals)
    'CHF': 2,  // Swiss Franc
    'GBP': 2,  // British Pound
    'NOK': 2,  // Norwegian Krone
    'PLN': 2,  // Polish Złoty
    'RON': 2,  // Romanian Leu
    'SEK': 2,  // Swedish Krona
    'TRY': 2,  // Turkish Lira

    // Americas
    'USD': 2,  // US Dollar
    'CAD': 2,  // Canadian Dollar
    'BRL': 2,  // Brazilian Real
    'MXN': 2,  // Mexican Peso
    'COP': 2,  // Colombian Peso
    'ARS': 2,  // Argentine Peso
    'CLP': 0,  // Chilean Peso (no decimals)
    'PEN': 2,  // Peruvian Sol

    // Asia
    'JPY': 0,  // Japanese Yen (no decimals)
    'CNY': 2,  // Chinese Yuan
    'INR': 2,  // Indian Rupee
    'KRW': 0,  // South Korean Won (no decimals)
    'SGD': 2,  // Singapore Dollar
    'THB': 2,  // Thai Baht
    'TWD': 2,  // New Taiwan Dollar
    'HKD': 2,  // Hong Kong Dollar
    'MYR': 2,  // Malaysian Ringgit
    'PHP': 2,  // Philippine Peso
    'IDR': 0,  // Indonesian Rupiah (no decimals)
    'VND': 0,  // Vietnamese Đồng (no decimals)

    // Middle East
    'AED': 2,  // UAE Dirham
    'SAR': 2,  // Saudi Riyal
    'QAR': 2,  // Qatari Riyal
    'KWD': 3,  // Kuwaiti Dinar (3 decimals)
    'OMR': 3,  // Omani Rial (3 decimals)
    'BHD': 3,  // Bahraini Dinar (3 decimals)
    'JOD': 3,  // Jordanian Dinar (3 decimals)
    'ILS': 2,  // Israeli New Shekel

    // Africa
    'ZAR': 2,  // South African Rand
    'EGP': 2,  // Egyptian Pound
    'NGN': 2,  // Nigerian Naira
    'KES': 2,  // Kenyan Shilling
    'ETB': 2,  // Ethiopian Birr
    'GHS': 2,  // Ghanaian Cedi
    'MAD': 2,  // Moroccan Dirham
    'TND': 3,  // Tunisian Dinar (3 decimals)

    // Oceania
    'AUD': 2,  // Australian Dollar
    'NZD': 2,  // New Zealand Dollar

    // Special cases from your list
    'DZD': 2,  // Algerian Dinar
    'AOA': 2,  // Angolan Kwanza
    'XCD': 2,  // East Caribbean Dollar (Antigua)
    'AMD': 2,  // Armenian Dram
    'BSD': 2,  // Bahamian Dollar
    'BBD': 2,  // Barbadian Dollar
    'BYN': 2,  // Belarusian Ruble
    'BZD': 2,  // Belize Dollar
    'BMD': 2,  // Bermudian Dollar
    'BOB': 2,  // Bolivian Boliviano
    'BAM': 2,  // Bosnia-Herzegovina Convertible Mark
    'BWP': 2,  // Botswana Pula
    'BND': 2,  // Brunei Dollar
    'KHR': 2,  // Cambodian Riel
    'CVE': 2,  // Cape Verdean Escudo
    'KYD': 2,  // Cayman Islands Dollar
    'XAF': 0,  // CFA Franc BEAC (no decimals)
    'XPF': 0,  // CFP Franc (no decimals)
    'CRC': 2,  // Costa Rican Colón
    'CUP': 2,  // Cuban Peso
    'DJF': 0,  // Djiboutian Franc (no decimals)
    'DOP': 2,  // Dominican Peso
    'XCD': 2,  // East Caribbean Dollar
    'SVC': 2,  // Salvadoran Colón
    'ERN': 2,  // Eritrean Nakfa
    'FKP': 2,  // Falkland Islands Pound
    'FJD': 2,  // Fijian Dollar
    'GMD': 2,  // Gambian Dalasi
    'GEL': 2,  // Georgian Lari
    'GIP': 2,  // Gibraltar Pound
    'GTQ': 2,  // Guatemalan Quetzal
    'GNF': 0,  // Guinean Franc (no decimals)
    'GYD': 2,  // Guyanese Dollar
    'HTG': 2,  // Haitian Gourde
    'HNL': 2,  // Honduran Lempira
    'IRR': 0,  // Iranian Rial (no decimals)
    'IQD': 3,  // Iraqi Dinar (3 decimals)
    'JMD': 2,  // Jamaican Dollar
    'KZT': 2,  // Kazakhstani Tenge
    'KGS': 2,  // Kyrgyzstani Som
    'LAK': 2,  // Lao Kip
    'LBP': 2,  // Lebanese Pound
    'LSL': 2,  // Lesotho Loti
    'LRD': 2,  // Liberian Dollar
    'LYD': 3,  // Libyan Dinar (3 decimals)
    'MOP': 2,  // Macanese Pataca
    'MKD': 2,  // Macedonian Denar
    'MGA': 2,  // Malagasy Ariary
    'MWK': 2,  // Malawian Kwacha
    'MVR': 2,  // Maldivian Rufiyaa
    'MRO': 2,  // Mauritanian Ouguiya
    'MUR': 2,  // Mauritian Rupee
    'MDL': 2,  // Moldovan Leu
    'MNT': 2,  // Mongolian Tögrög
    'MZN': 2,  // Mozambican Metical
    'MMK': 2,  // Myanmar Kyat
    'NAD': 2,  // Namibian Dollar
    'NPR': 2,  // Nepalese Rupee
    'NIO': 2,  // Nicaraguan Córdoba
    'PKR': 2,  // Pakistani Rupee
    'PGK': 2,  // Papua New Guinean Kina
    'PYG': 0,  // Paraguayan Guaraní (no decimals)
    'RUB': 2,  // Russian Ruble
    'RWF': 0,  // Rwandan Franc (no decimals)
    'SHP': 2,  // Saint Helena Pound
    'WST': 2,  // Samoan Tala
    'STD': 2,  // São Tomé and Príncipe Dobra
    'RSD': 2,  // Serbian Dinar
    'SCR': 2,  // Seychellois Rupee
    'SLL': 2,  // Sierra Leonean Leone
    'SBD': 2,  // Solomon Islands Dollar
    'SOS': 2,  // Somali Shilling
    'SSP': 2,  // South Sudanese Pound
    'LKR': 2,  // Sri Lankan Rupee
    'SRD': 2,  // Surinamese Dollar
    'SZL': 2,  // Swazi Lilangeni
    'SYP': 2,  // Syrian Pound
    'TJS': 2,  // Tajikistani Somoni
    'TZS': 2,  // Tanzanian Shilling
    'TOP': 2,  // Tongan Paʻanga
    'TTD': 2,  // Trinidad and Tobago Dollar
    'UGX': 0,  // Ugandan Shilling (no decimals)
    'UAH': 2,  // Ukrainian Hryvnia
    'UYU': 2,  // Uruguayan Peso
    'UZS': 2,  // Uzbekistani Som
    'VUV': 0,  // Vanuatu Vatu (no decimals)
    'YER': 2,  // Yemeni Rial
    'ZMW': 2,  // Zambian Kwacha
    'ZWL': 2,  // Zimbabwean Dollar
  };

  static String formatAmount(int amount, String currencyCode) {
    // Get decimal places for this currency (default to 2 if not specified)
    final decimalPlaces = _currencyDecimalPlaces[currencyCode.toUpperCase()] ?? 2;

    // Calculate divisor based on decimal places (10^decimalPlaces)
    final divisor = pow(10, decimalPlaces);

    // Format with proper decimal places
    final formatter = NumberFormat.currency(
      symbol: '',
      decimalDigits: decimalPlaces,
    );

    return '${formatter.format(amount / divisor)} ${currencyCode.toUpperCase()}';
  }

  static int getDecimalDigits(String currencyCode) {
    return _currencyDecimalPlaces[currencyCode.toUpperCase()] ?? 2;
  }

}