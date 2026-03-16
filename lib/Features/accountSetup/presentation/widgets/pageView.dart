import 'package:bottom_picker/bottom_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/CustomSnackBar.dart';
import '../../../../core/utils/validators/setupValidator.dart';
import '../../../widgets/CustomTextField.dart';
import '../bloc/SetupBloc.dart';
import '../bloc/events.dart';
import '../bloc/states.dart';
import '../widgets/CustomDropDown.dart';
import '../widgets/datePickerWidget.dart';
import 'package:country_picker_pro/country_picker_pro.dart';
import '../../../../../../../../../core/utils/colors/appColors.dart';

/// Redesigned SetupView with professional blue theme
/// Replace your existing lib/Features/accountSetup/presentation/widgets/pageView.dart with this
class SetupView extends StatefulWidget {
  const SetupView({super.key});

  @override
  State<SetupView> createState() => _SetupViewState();
}

class _SetupViewState extends State<SetupView> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController postalCode = TextEditingController();
  final TextEditingController street = TextEditingController();
  final TextEditingController firstName = TextEditingController();
  final TextEditingController lastName = TextEditingController();
  final TextEditingController city = TextEditingController();
  final FocusNode _firstNameFocus = FocusNode();
  final FocusNode _lastNameFocus = FocusNode();
  final FocusNode _cityFocus = FocusNode();
  final FocusNode _postalCodeFocus = FocusNode();
  final FocusNode _streetFocus = FocusNode();
  Country? _selectedCountry;
  String? date;
  String? selectedDay;
  String? selectedMonth;
  String? selectedYear;

  // Professional blue color palette (matching login screen)
  static const Color primaryBlue = AppColors.foreground;
  static const Color accentBlue = AppColors.primary;
  static const Color lightBlue = AppColors.primary;
  static const Color veryLightBlue = AppColors.muted;
  static const Color darkBlue = AppColors.foreground;

  // Animation controllers
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize animations
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
    );

    // Start animations
    _fadeController.forward();
    _slideController.forward();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
    postalCode.dispose();
    firstName.dispose();
    lastName.dispose();
    street.dispose();
    city.dispose();
    _firstNameFocus.dispose();
    _lastNameFocus.dispose();
    _cityFocus.dispose();
    _postalCodeFocus.dispose();
    _streetFocus.dispose();
    super.dispose();
  }

  void _openDatePicker(BuildContext context) {
    BottomPicker.date(
      dismissable: true,
      pickerTitle: Text(
        'Birthday Date',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: accentBlue,
        ),
      ),
      displayCloseIcon: false,
      initialDateTime: DateTime(
        DateTime.now().year - 16,
        DateTime.now().month,
        DateTime.now().day,
      ),
      maxDateTime: DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
      ),
      minDateTime: DateTime(1960),
      pickerTextStyle: const TextStyle(
        color: Colors.black54,
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
      onSubmit: (index) {
        setState(() {
          date = index.toString().split(" ")[0];
          selectedDay = date!.split("-")[2];
          selectedMonth = date!.split("-")[1];
          selectedYear = date!.split("-")[0];
        });
      },
      buttonStyle: BoxDecoration(
        gradient: const LinearGradient(
          colors: [accentBlue, primaryBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
      buttonContent: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Done",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(width: 8),
          Icon(Icons.check, color: Colors.white, size: 20),
        ],
      ),
    ).show(context);
  }

  void _submitForm() {
    if (_formKey.currentState!.validate() &&
        date != null &&
        _selectedCountry != null) {
      context.read<SetupBloc>().add(
        SetupSubmitedEvent(
          country: _selectedCountry!.countryCode,
          currency:
              _selectedCountry!.currency!["code"].toString().toLowerCase(),
          firstName: firstName.text.trim(),
          lastName: lastName.text.trim(),
          postCode: postalCode.text.trim(),
          street: street.text.trim(),
          city: city.text.trim(),
          dob: int.parse(selectedDay!),
          mob: int.parse(selectedMonth!),
          yob: int.parse(selectedYear!),
        ),
      );
    } else {
      // Show error messages
      if (date == null) {
        showCustomSnackBar(context, 'Please select your date of birth');
      }
      if (_selectedCountry == null) {
        showCustomSnackBar(context, 'Please select your country');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: BlocListener<SetupBloc, setupState>(
        listener: (context, state) {
          if (state is SetupSuccess) {
            Navigator.pushReplacementNamed(context, '/home');
          }
          if (state is SetupError) {
            showCustomSnackBar(context, state.message);
          }
        },
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          body: Stack(
            children: [
              // Animated gradient background
              Positioned.fill(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [primaryBlue, accentBlue, lightBlue],
                    ),
                  ),
                ),
              ),

              // Animated circles decoration
              ...List.generate(3, (index) {
                return Positioned(
                  top: -100 + (index * 50),
                  left: -50 - (index * 80),
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Container(
                      width: 200 + (index * 50),
                      height: 200 + (index * 50),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.05 - (index * 0.01)),
                      ),
                    ),
                  ),
                );
              }),

              // Content
              SafeArea(
                child: Column(
                  children: [
                    // Header
                    FadeTransition(
                      opacity: _fadeAnimation,
                      child: _buildHeader(),
                    ),

                    // Form section with card
                    Expanded(
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(40),
                              topRight: Radius.circular(40),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: darkBlue.withOpacity(0.2),
                                blurRadius: 20,
                                offset: const Offset(0, -5),
                              ),
                            ],
                          ),
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            padding: EdgeInsets.only(
                              left: 30,
                              right: 30,
                              top: 35,
                              bottom:
                                  keyboardHeight > 0 ? keyboardHeight + 20 : 30,
                            ),
                            child: _buildForm(),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
      child: Column(
        children: [
          // Back button
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.white,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Progress indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildProgressDot(true),
              _buildProgressLine(true),
              _buildProgressDot(false),
            ],
          ),
          const SizedBox(height: 25),

          // Title and subtitle
          const Text(
            "Complete Your Profile",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Just a few more details to get started",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              color: Colors.white.withOpacity(0.9),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressDot(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: isActive ? 12 : 8,
      height: isActive ? 12 : 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? Colors.white : Colors.white.withOpacity(0.4),
        boxShadow:
            isActive
                ? [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.5),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
                : null,
      ),
    );
  }

  Widget _buildProgressLine(bool isActive) {
    return Container(
      width: 40,
      height: 2,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: isActive ? Colors.white : Colors.white.withOpacity(0.4),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Personal Information Section
          _buildSectionTitle(
            "Personal Information",
            Icons.person_outline_rounded,
          ),
          const SizedBox(height: 20),

          // First Name (Full Width - No Overflow)
          _buildFieldLabel("First Name"),
          const SizedBox(height: 8),
          CustomTextField(
            hintText: 'First Name',
            controller: firstName,
            focusNode: _firstNameFocus,
            validator: validateFirstName,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(_lastNameFocus);
            },
          ),
          const SizedBox(height: 20),

          // Last Name (Full Width - No Overflow)
          _buildFieldLabel("Last Name"),
          const SizedBox(height: 8),
          CustomTextField(
            hintText: 'Last Name',
            controller: lastName,
            focusNode: _lastNameFocus,
            validator: validateLastName,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(_cityFocus);
            },
          ),
          const SizedBox(height: 30),

          // Address Information Section
          _buildSectionTitle("Address Information", Icons.location_on_outlined),
          const SizedBox(height: 20),

          // Street Address
          _buildFieldLabel("Street Address"),
          const SizedBox(height: 8),
          CustomTextField(
            hintText: 'Street Address',
            controller: street,
            focusNode: _streetFocus,
            validator: validateStreet,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(_cityFocus);
            },
          ),
          const SizedBox(height: 20),

          // City
          _buildFieldLabel("City"),
          const SizedBox(height: 8),
          CustomTextField(
            hintText: 'City',
            controller: city,
            focusNode: _cityFocus,
            validator: validateCity,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(_postalCodeFocus);
            },
          ),
          const SizedBox(height: 20),

          // Postal Code
          _buildFieldLabel("Postal Code"),
          const SizedBox(height: 8),
          CustomTextField(
            hintText: 'Postal Code',
            controller: postalCode,
            focusNode: _postalCodeFocus,
            validator: validatePostCode,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) {
              FocusScope.of(context).unfocus();
            },
          ),
          const SizedBox(height: 20),

          // Country Dropdown
          _buildFieldLabel("Country"),
          const SizedBox(height: 8),
          CustomCountryDropdown(
            selectedCountry: _selectedCountry,
            onCountrySelected: (Country? country) {
              setState(() {
                _selectedCountry = country;
              });
            },
          ),
          const SizedBox(height: 30),

          // Additional Details Section
          _buildSectionTitle("Additional Details", Icons.info_outline_rounded),
          const SizedBox(height: 20),

          // Date of Birth
          _buildFieldLabel("Date of Birth"),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => _openDatePicker(context),
            child: CustomDatePicker(date: date),
          ),
          const SizedBox(height: 40),

          // Complete Setup Button with gradient
          BlocBuilder<SetupBloc, setupState>(
            builder: (context, state) {
              final isLoading = state is SetupLoading;

              return Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [accentBlue, primaryBlue],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: accentBlue.withOpacity(0.4),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: isLoading ? null : _submitForm,
                    borderRadius: BorderRadius.circular(16),
                    child: Center(
                      child:
                          isLoading
                              ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              )
                              : const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Complete Setup',
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Icon(
                                    Icons.check_circle_outline_rounded,
                                    color: Colors.white,
                                    size: 22,
                                  ),
                                ],
                              ),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: veryLightBlue,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: accentBlue, size: 20),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: darkBlue,
          ),
        ),
      ],
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: darkBlue,
        letterSpacing: 0.3,
      ),
    );
  }
}
