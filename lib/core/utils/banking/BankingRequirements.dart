import 'package:flutter/cupertino.dart';
import '../validators/accountNumber.dart';
import '../validators/branchCodeValidator.dart';
import '../validators/canadaValidators.dart';
import '../validators/cbuValidator.dart';
import '../validators/cciValidator.dart';
import '../validators/clabeValidator.dart';
import '../validators/clearingCodeHongKong.dart';
import '../validators/ibanValidator.dart';
import '../validators/routingNUmberValidator.dart';
import '../validators/swiftValidator.dart';

class CountryBankingRequirements {
  static final Map<String, CountryBankingConfig> _countryConfigs = {




// ============================================================================================
    'AL': CountryBankingConfig(
      countryName: 'Albania',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'AL35202111090000000001234567',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAALTXXXX',
          validator: validateSwift,
        ),
      ],
    ),
    'DZ': CountryBankingConfig(
      countryName: 'Algeria',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '00001234567890123456',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAADZDZXXX',
          validator: validateSwift,
        ),
      ],
    ),
    'AO': CountryBankingConfig(
      countryName: 'Angola',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'AO06004400006729503010102',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAAOAOXXX',
          validator: validateSwift,
        ),
      ],
    ),
    'AG': CountryBankingConfig(
      countryName: 'Antigua and Barduda',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account number',
          hint: '000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAAGAGXYZ',
          validator: validateSwift,
        ),
      ],
    ),
    'AM': CountryBankingConfig(
      countryName: 'Armenia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account number',
          hint: '00001234567',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAAMNNXXX',
          validator: validateSwift,
        ),
      ],
    ),
    'AT': CountryBankingConfig(
      countryName: 'Austria',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'AT611904300234573201',
          validator: validateIban,
        ),

      ],
    ),
    'BS': CountryBankingConfig(
      countryName: 'Bahamas',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account number',
          hint: '0001234',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAABSNSXXX',
          validator: validateSwift,
        ),
      ],
    ),
    'BH': CountryBankingConfig(
      countryName: 'Bahrain',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'BH29BMAG1299123456BH00',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAABHBMXYZ',
          validator: validateSwift,
        ),
      ],
    ),
    'BD': CountryBankingConfig(
      countryName: 'Bangladesh',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '0000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'bank_code',
          label: 'Bank code',
          hint: '110000000',
          validator: validateSwift,
        ),
      ],
    ),
    'BE': CountryBankingConfig(
      countryName: 'Belgium',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'BE12345678912345',
          validator: validateIban,
        ),

      ],
    ),
    'BJ': CountryBankingConfig(
      countryName: 'Benin',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'BJ66BJ0610100100144390000769',
          validator: validateIban,
        ),

      ],
    ),
    'BT': CountryBankingConfig(
      countryName: 'Bhutan',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account number',
          hint: '0000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAABTBTXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'BO': CountryBankingConfig(
      countryName: 'Bolivia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account number',
          hint: '000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'bank_code',
          label: 'Bank code',
          hint: '040',
          validator: validateSwift,
        ),

      ],
    ),
    'BA': CountryBankingConfig(
      countryName: 'Bosnia and Herzegovina',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'BA095520001234567812',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAABABAXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'BW': CountryBankingConfig(
      countryName: 'Botswana',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAABWBWXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'BN': CountryBankingConfig(
      countryName: 'Brunei',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '0000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAABNBBXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'BG': CountryBankingConfig(
      countryName: 'Bulgaria',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'BG80BNBG96611020345678',
          validator: validateIban,
        ),

      ],
    ),
    'CR': CountryBankingConfig(
      countryName: 'Costa Rica',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'CR04010212367856709123',
          validator: validateIban,
        ),

      ],
    ),
    'CI': CountryBankingConfig(
      countryName: 'Cote dIvoire',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'CI93CI0080111301134291200589',
          validator: validateIban,
        ),

      ],
    ),
    'HR': CountryBankingConfig(
      countryName: 'Croatia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'HR1210010051863000160',
          validator: validateIban,
        ),

      ],
    ),
    'CY': CountryBankingConfig(
      countryName: 'Cyprus',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'CY17002001280000001200527600',
          validator: validateIban,
        ),

      ],
    ),
    'CZ': CountryBankingConfig(
      countryName: 'Czech Republic',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'CZ6508000000192000145399',
          validator: validateIban,
        ),

      ],
    ),
    'DK': CountryBankingConfig(
      countryName: 'Denmark',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'DK500040044011624',
          validator: validateIban,
        ),

      ],
    ),
    'EC': CountryBankingConfig(
      countryName: 'Ecuador',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAECE1XXX',
          validator: validateSwift,
        ),

      ],
    ),
    'EG': CountryBankingConfig(
      countryName: 'Egypt',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'EG573456789012345678901111111',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'NBEGEGCX331',
          validator: validateSwift,
        ),

      ],
    ),
    'SV': CountryBankingConfig(
      countryName: 'El Salvador',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'SV44BCIE12345678901234567890',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAASVS1XXX',
          validator: validateSwift,
        ),

      ],
    ),
    'EE': CountryBankingConfig(
      countryName: 'Estonia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'EE382200221020145685',
          validator: validateIban,
        ),

      ],
    ),
    'ET': CountryBankingConfig(
      countryName: 'Ethiopia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '0000000012345',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAETETXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'FI': CountryBankingConfig(
      countryName: 'Finland',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'FI2112345600000785',
          validator: validateIban,
        ),

      ],
    ),
    'FR': CountryBankingConfig(
      countryName: 'France',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'FR1420041010050500013M02606',
          validator: validateIban,
        ),

      ],
    ),
    'GA': CountryBankingConfig(
      countryName: 'Gabon',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '00001234567890123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAGAGAXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'GM': CountryBankingConfig(
      countryName: 'Gambia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '000123000456000789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AGIXGMGM',
          validator: validateSwift,
        ),

      ],
    ),
    'DE': CountryBankingConfig(
      countryName: 'Germany',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'DE89370400440532013000',
          validator: validateIban,
        ),

      ],
    ),
    'GH': CountryBankingConfig(
      countryName: 'Ghana',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'sort_code',
          label: 'Bank sort code',
          hint: '022112',
          validator: validateSortCode,
        ),

      ],
    ),
    'GR': CountryBankingConfig(
      countryName: 'Greece',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'GR1601101250000000012300695',
          validator: validateIban,
        ),

      ],
    ),
    'GT': CountryBankingConfig(
      countryName: 'Guatemala',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'GT20AGRO00000000001234567890',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAGTGCXYZ',
          validator: validateSwift,
        ),

      ],
    ),
    'GY': CountryBankingConfig(
      countryName: 'Guyana',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAGYGGXYZ',
          validator: validateSwift,
        ),

      ],
    ),
    'HU': CountryBankingConfig(
      countryName: 'Hungary',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'HU42117730161111101800000000',
          validator: validateIban,
        ),

      ],
    ),
    'IS': CountryBankingConfig(
      countryName: 'Iceland',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'IS140159260076545510730339',
          validator: validateIban,
        ),

      ],
    ),
    'IE': CountryBankingConfig(
      countryName: 'Ireland',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'IE29AIBK93115212345678',
          validator: validateIban,
        ),

      ],
    ),
    'IT': CountryBankingConfig(
      countryName: 'Italy',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'IT60X0542811101000000123456',
          validator: validateIban,
        ),

      ],
    ),
    'JO': CountryBankingConfig(
      countryName: 'Jordan',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'JO32ABCJ0010123456789012345678',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAJOJOXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'KZ': CountryBankingConfig(
      countryName: 'Kazakhstan',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'KZ221251234567890123',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAKZKZXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'KE': CountryBankingConfig(
      countryName: 'Kenya',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '0123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'BARCKENXMDR',
          validator: validateSwift,
        ),

      ],
    ),
    'KW': CountryBankingConfig(
      countryName: 'Kuwait',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'KW81CBKU0000000000001234560101',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAKWKWXYZ',
          validator: validateSwift,
        ),

      ],
    ),
    'LA': CountryBankingConfig(
      countryName: 'Laos',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAALALAXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'LV': CountryBankingConfig(
      countryName: 'Latvia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'LV80BANK0000435195001',
          validator: validateIban,
        ),

      ],
    ),
    'LI': CountryBankingConfig(
      countryName: 'liechtenstein',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'LI21088100002324013AA',
          validator: validateIban,
        ),

      ],
    ),
    'LT': CountryBankingConfig(
      countryName: 'Lithuania',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'LT121000011101001000',
          validator: validateIban,
        ),

      ],
    ),
    'LU': CountryBankingConfig(
      countryName: 'Luxembourg',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'LU280019400644750000',
          validator: validateIban,
        ),

      ],
    ),
    'MO': CountryBankingConfig(
      countryName: 'Macau',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '0000000001234567897',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAMOMXXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'MG': CountryBankingConfig(
      countryName: 'Madagascar',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'MG4800005000011234567890123',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAMGMGXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'MT': CountryBankingConfig(
      countryName: 'Malta',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'MT84MALT011000012345MTLCAST001S',
          validator: validateIban,
        ),

      ],
    ),
    'MU': CountryBankingConfig(
      countryName: 'Mauritius',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'MU17BOMM0101101030300200000MUR',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAMUMUXYZ',
          validator: validateSwift,
        ),

      ],
    ),
    'MD': CountryBankingConfig(
      countryName: 'Moldova',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: 'MD07AG123456789012345678',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAMDMDXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'MC': CountryBankingConfig(
      countryName: 'Monaco',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'MC5810096180790123456789085',
          validator: validateIban,
        ),

      ],
    ),
    'MN': CountryBankingConfig(
      countryName: 'Mongolia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '0002222001',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAMNUBXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'MA': CountryBankingConfig(
      countryName: 'Morocco',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: 'MA64011519000001205000534921',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAMAMAXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'MZ': CountryBankingConfig(
      countryName: 'Mozambique',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '001234567890123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAMZMXXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'NA': CountryBankingConfig(
      countryName: 'Namibia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAANANXXYZ',
          validator: validateSwift,
        ),

      ],
    ),
    'NL': CountryBankingConfig(
      countryName: 'Netherlands',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'NL39RABO0300065264',
          validator: validateIban,
        ),

      ],
    ),
    'NE': CountryBankingConfig(
      countryName: 'Niger',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'NE58NE0380100100130305000268',
          validator: validateIban,
        ),

      ],
    ),
    'MK': CountryBankingConfig(
      countryName: 'North Macedonia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: 'MK49250120000058907',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAMK2XXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'NO': CountryBankingConfig(
      countryName: 'Norway',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'NO9386011117947',
          validator: validateIban,
        ),

      ],
    ),
    'OM': CountryBankingConfig(
      countryName: 'Oman',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAOMOMXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'PK': CountryBankingConfig(
      countryName: 'Pakistan',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'PK36SCBL0000001123456702',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAPKKAXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'PA': CountryBankingConfig(
      countryName: 'Panama',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAPAPAXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'PY': CountryBankingConfig(
      countryName: 'Paraguay',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '0000000123456789',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'bank_code',
          label: 'Bank code',
          hint: '27',
          validator: validateBankCode,
        ),

      ],
    ),
    'PH': CountryBankingConfig(
      countryName: 'Philipines',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '0123456789010',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'BOPIPHMM',
          validator: validateSwift,
        ),

      ],
    ),
    'PL': CountryBankingConfig(
      countryName: 'Poland',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'PL61109010140000071219812874',
          validator: validateIban,
        ),

      ],
    ),
    'PT': CountryBankingConfig(
      countryName: 'Portugal',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'PT50123443211234567890172',
          validator: validateIban,
        ),

      ],
    ),
    'QA': CountryBankingConfig(
      countryName: 'Qatar',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: 'QA87CITI123456789012345678901',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAAMK2XXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'RO': CountryBankingConfig(
      countryName: 'Romania',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'RO49AAAA1B31007593840000',
          validator: validateIban,
        ),

      ],
    ),
    'RW': CountryBankingConfig(
      countryName: 'Rwanda',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAARWRWXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'LC': CountryBankingConfig(
      countryName: 'Saint Lucia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAALCLCXYZ',
          validator: validateSwift,
        ),

      ],
    ),
    'SA': CountryBankingConfig(
      countryName: 'Saudi Arabia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'SA0380000000608010167519',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'NCBKSAJE101',
          validator: validateSwift,
        ),

      ],
    ),
    'SM': CountryBankingConfig(
      countryName: 'San Marino',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'SM86U0322509800000000270100',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAASMSMXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'SN': CountryBankingConfig(
      countryName: 'Senegal',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'SN08SN0100152000048500003035',
          validator: validateIban,
        ),

      ],
    ),
    'RS': CountryBankingConfig(
      countryName: 'Serbia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: 'RS35260005601001611379',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'BKCHRSBG',
          validator: validateSwift,
        ),

      ],
    ),
    'SK': CountryBankingConfig(
      countryName: 'Slovakia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'SK3112000000198742637541',
          validator: validateIban,
        ),

      ],
    ),
    'SI': CountryBankingConfig(
      countryName: 'Slovenia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'SI56263300012039086',
          validator: validateIban,
        ),

      ],
    ),
    'ZA': CountryBankingConfig(
      countryName: 'South Africa',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '2140000054',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'FIRNZAJJ',
          validator: validateSwift,
        ),

      ],
    ),
    'KR': CountryBankingConfig(
      countryName: 'South Korea',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '012345678912',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'TESTKR00123',
          validator: validateSwift,
        ),

      ],
    ),
    'ES': CountryBankingConfig(
      countryName: 'Spain',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'ES9121000418450200051332',
          validator: validateIban,
        ),

      ],
    ),
    'SE': CountryBankingConfig(
      countryName: 'Sweden',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'SE3550000000054910000003',
          validator: validateIban,
        ),

      ],
    ),
    'CH': CountryBankingConfig(
      countryName: 'Switzerland',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'CH9300762011623852957',
          validator: validateIban,
        ),

      ],
    ),
    'TW': CountryBankingConfig(
      countryName: 'Taiwan',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '0001234567',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAATWTXXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'TZ': CountryBankingConfig(
      countryName: 'Tanzania',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '0000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'AAAATZTXXXX',
          validator: validateSwift,
        ),

      ],
    ),
    'TN': CountryBankingConfig(
      countryName: 'Tunisia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'TN5904018104004942712345',
          validator: validateIban,
        ),

      ],
    ),
    'TR': CountryBankingConfig(
      countryName: 'Turkiye',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'TR330006100519786457841326',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'swift',
          label: 'SWIFT / BIC Code',
          hint: 'ADABTRIS',
          validator: validateSwift,
        ),

      ],
    ),
    'GB': CountryBankingConfig(
      countryName: 'United Kingdom',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '01234567',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'sort_code',
          label: 'Sort Code',
          hint: '12-34-56',
          validator: validateSortCode,
        ),

      ],
    ),
    'AE': CountryBankingConfig(
      countryName: 'United Arab Emirates',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'AE070331234567890123456',
          validator: validateIban,
        ),

      ],
    ),
    'UY': CountryBankingConfig(
      countryName: 'Uruguay',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '000123456788',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'bank_code',
          label: 'Bank Code',
          hint: '091',
          validator: validateBankCode,
        ),

      ],
    ),
    'VN': CountryBankingConfig(
      countryName: 'Vietnam',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'bank_code',
          label: 'Bank Code',
          hint: '01101100',
          validator: validateBankCode,
        ),

      ],
    ),
    'US': CountryBankingConfig(
      countryName: 'United states',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '13719713158835300',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'routing',
          label: 'Routing Number',
          hint: '111000000',
          validator: validateRoutingNumber,
        ),
      ],
    ),
    'CO': CountryBankingConfig(
      countryName: 'Colombia',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'bank_code',
          label: 'Bank code',
          hint: '060',
          validator: validateBankCode,
        ),
      ],
    ),
    'IN': CountryBankingConfig(
      countryName: 'India',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: 'Format varies by bank',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'ifsc_code',
          label: 'IFSC Code',
          hint: 'HDFC0004051',
          validator: validateIfsc,
        ),
      ],
    ),
    'AR': CountryBankingConfig(
      countryName: 'Argentina',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'cbu',
          label: 'CBU',
          hint: '0110000600000000000000',
          validator: validateCbu,
        ),
      ],
    ),
    'PE': CountryBankingConfig(
      countryName: 'Peru',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'cci',
          label: 'CCI',
          hint: '99934500012345670024',
          validator: validateCci,
        ),
      ],
    ),
    'MX': CountryBankingConfig(
      countryName: 'Mexico',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'clabe',
          label: 'CLABE',
          hint: '123456789012345678',
          validator: validateClabe,
        ),
      ],
    ),
    'JM': CountryBankingConfig(
      countryName: 'Jamaica',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '000123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'bank_code',
          label: 'Bank code',
          hint: '111',
          validator: validateBankCode,
        ),
        BankingFieldConfig(
          fieldType: 'branch_code',
          label: 'Branch code',
          hint: '00000',
          validator: validateBranchCode,
        ),
      ],
    ),
    'SG': CountryBankingConfig(
      countryName: 'Singapore',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '1234567890123456789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'bank_code',
          label: 'Bank code',
          hint: '1234',
          validator: validateBankCode,
        ),
        BankingFieldConfig(
          fieldType: 'branch_code',
          label: 'Branch code',
          hint: '567',
          validator: validateBranchCode,
        ),
      ],
    ),
    'LK': CountryBankingConfig(
      countryName: 'Sri Lanka',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '0000012345',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'bank_code',
          label: 'Bank code',
          hint: 'AAAALKLXXXX',
          validator: validateBankCode,
        ),
        BankingFieldConfig(
          fieldType: 'branch_code',
          label: 'Branch code',
          hint: '7010999',
          validator: validateBranchCode,
        ),
      ],
    ),
    'TT': CountryBankingConfig(
      countryName: 'Trinidad & Tobago',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '00001234123456788',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'bank_code',
          label: 'Bank code',
          hint: '999',
          validator: validateBankCode,
        ),
        BankingFieldConfig(
          fieldType: 'branch_code',
          label: 'Branch code',
          hint: '00001',
          validator: validateBranchCode,
        ),
      ],
    ),
    'UZ': CountryBankingConfig(
      countryName: 'Uzbekistan',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '99934500012345670024',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'bank_code',
          label: 'Bank code',
          hint: 'AAAAUZUZXXX',
          validator: validateBankCode,
        ),
        BankingFieldConfig(
          fieldType: 'branch_code',
          label: 'Branch code',
          hint: '00000',
          validator: validateBranchCode,
        ),
      ],
    ),
    'AZ': CountryBankingConfig(
      countryName: 'Azerbaijan',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'AZ77ADJE12345678901234567890',
          validator: validateIban,
        ),
        BankingFieldConfig(
          fieldType: 'bank_code',
          label: 'Bank code',
          hint: '123456',
          validator: validateBankCode,
        ),
        BankingFieldConfig(
          fieldType: 'branch_code',
          label: 'Branch code',
          hint: '123456',
          validator: validateBranchCode,
        ),
      ],
    ),
    'CA': CountryBankingConfig(
      countryName: 'Canada',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: 'Format varies by bank',
          validator: validateCanadianAccountNumber,
        ),
        BankingFieldConfig(
          fieldType: 'trans_numb',
          label: 'Transit number',
          hint: '12345',
          validator: validateTransitNumber,
        ),
        BankingFieldConfig(
          fieldType: 'inst_numb',
          label: 'Institution number',
          hint: '678',
          validator: validateInstitutionNumber,
        ),

      ],
    ),
    'DO': CountryBankingConfig(
      countryName: 'Dominican Republic',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '000123456788',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'bank_code',
          label: 'Bank code',
          hint: '021',
          validator: validateBankCode,
        ),
        BankingFieldConfig(
          fieldType: 'branch_code',
          label: 'Branch code',
          hint: '4232',
          validator: validateBranchCode,
        ),
      ],
    ),
    'HK': CountryBankingConfig(
      countryName: 'Hong Kong',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account Number',
          hint: '123456-789',
          validator: validateAccNumber,
        ),
        BankingFieldConfig(
          fieldType: 'clear_code',
          label: 'Clearing Code',
          hint: '123',
          validator: validateHongKongClearingCode,
        ),
        BankingFieldConfig(
          fieldType: 'branch_code',
          label: 'Branch code',
          hint: '456',
          validator: validateBranchCode,
        ),
      ],
    ),
    'IL': CountryBankingConfig(
      countryName: 'Israel',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'iban',
          label: 'IBAN',
          hint: 'IL620108000000099999999',
          validator: validateIban,
        ),
      ],
    ),
    'NZ': CountryBankingConfig(
      countryName: 'New Zealand',
      requiredFields: [
        BankingFieldConfig(
          fieldType: 'account_number',
          label: 'Account number',
          hint: 'AABBBB3456789YZZ',
          validator: validateAccNumber,
        ),
      ],
    ),





// ============================================================================================


    // Add more countries below...
  };




  static CountryBankingConfig? getConfig(String countryCode) {
    return _countryConfigs[countryCode.toUpperCase()];
  }
}



// Supporting classes
class CountryBankingConfig {
  final String countryName;
  final List<BankingFieldConfig> requiredFields;

  CountryBankingConfig({
    required this.countryName,
    required this.requiredFields,
  });
}

class BankingFieldConfig {
  final String fieldType;
  final String label;
  final String hint;
  final FormFieldValidator<String> validator;
  final int? maxLength;

  BankingFieldConfig({
    required this.fieldType,
    required this.label,
    required this.hint,
    required this.validator,
    this.maxLength,
  });
}

