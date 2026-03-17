import 'package:bottom_picker/bottom_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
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
import '../../../../core/utils/theme/app_theme.dart';

/// Neo-Brutalist SetupView — Complete Your Profile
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

  // Animation controllers
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
    );

    _fadeController.forward();
    _slideController.forward();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: AppColors.background,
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
        style: GoogleFonts.spaceGrotesk(
          fontWeight: FontWeight.w700,
          fontSize: 16,
          color: AppColors.textPrimary,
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
      pickerTextStyle: GoogleFonts.inter(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w600,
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
        color: AppColors.primary,
        border: Border.all(color: AppColors.border, width: 2),
        borderRadius: BorderRadius.circular(AppRadius.button),
      ),
      buttonContent: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Done",
            style: GoogleFonts.inter(
              color: AppColors.textOnPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.check, color: AppColors.textOnPrimary, size: 20),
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
          backgroundColor: AppColors.background,
          resizeToAvoidBottomInset: true,
          body: SafeArea(
            child: Column(
              children: [
                // Header
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: _buildHeader(),
                ),

                // Form card
                Expanded(
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsets.only(
                        left: 20,
                        right: 20,
                        top: 0,
                        bottom:
                            keyboardHeight > 0 ? keyboardHeight + 20 : 30,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          border: Border.all(color: AppColors.border, width: 2),
                          borderRadius: AppRadius.cardRadius,
                          boxShadow: AppShadows.card,
                        ),
                        padding: const EdgeInsets.all(24),
                        child: _buildForm(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        children: [
          // Back button
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    border: Border.all(color: AppColors.border, width: 2),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    boxShadow: AppShadows.hardBlack(offset: 2),
                  ),
                  child: const Icon(
                    Icons.arrow_back_rounded,
                    color: AppColors.foreground,
                    size: 22,
                  ),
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
          const SizedBox(height: 20),

          // Title and subtitle
          Text(
            "Complete Your Profile",
            textAlign: TextAlign.center,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Just a few more details to get started",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 15,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildProgressDot(bool isActive) {
    return Container(
      width: isActive ? 14 : 10,
      height: isActive ? 14 : 10,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? AppColors.primary : AppColors.muted,
        border: Border.all(
          color: AppColors.border,
          width: 2,
        ),
      ),
    );
  }

  Widget _buildProgressLine(bool isActive) {
    return Container(
      width: 40,
      height: 3,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: isActive ? AppColors.foreground : AppColors.muted,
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

          _buildFieldLabel("Date of Birth"),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => _openDatePicker(context),
            child: CustomDatePicker(date: date),
          ),
          const SizedBox(height: 40),

          // Complete Setup Button — neo-brutalist
          BlocBuilder<SetupBloc, setupState>(
            builder: (context, state) {
              final isLoading = state is SetupLoading;

              return GestureDetector(
                onTap: isLoading ? null : _submitForm,
                child: Container(
                  width: double.infinity,
                  height: 56,
                  decoration: BoxDecoration(
                    color: isLoading ? AppColors.muted : AppColors.primary,
                    border: Border.all(color: AppColors.border, width: 2),
                    borderRadius: BorderRadius.circular(AppRadius.button),
                    boxShadow: isLoading ? [] : AppShadows.hardBlack(offset: 4),
                  ),
                  child: Center(
                    child: isLoading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppColors.foreground,
                              ),
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Complete Setup',
                                style: GoogleFonts.spaceGrotesk(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textOnPrimary,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const SizedBox(width: 10),
                              const Icon(
                                Icons.check_circle_outline_rounded,
                                color: AppColors.textOnPrimary,
                                size: 22,
                              ),
                            ],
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
            color: AppColors.primary.withOpacity(0.15),
            border: Border.all(color: AppColors.border, width: 2),
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          child: Icon(icon, color: AppColors.foreground, size: 20),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: GoogleFonts.spaceGrotesk(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        letterSpacing: 0.3,
      ),
    );
  }
}
