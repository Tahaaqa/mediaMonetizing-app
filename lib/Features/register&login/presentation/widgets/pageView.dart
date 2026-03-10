import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/CustomSnackBar.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/loader/BasicLoaderIndicator.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../core/utils/validators/regisValidator.dart';
import '../../../resetPassword/presentation/screen/resetPasswordScreen.dart';
import '../../../widgets/CustomButton.dart';
import '../../../widgets/CustomTextField.dart';
import '../bloc/event/events.dart';
import '../bloc/logInBloc/loginBloc.dart';
import '../bloc/state/states.dart';
import '../screens/OtpVerificationScreen.dart';

class LoginPageView extends StatefulWidget {
  const LoginPageView({super.key});

  @override
  State<LoginPageView> createState() => _LoginPageViewState();
}

class _LoginPageViewState extends State<LoginPageView>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _registerFormKey = GlobalKey<FormState>();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController regEmail = TextEditingController();
  final TextEditingController regPassword = TextEditingController();
  final TextEditingController regConfirm = TextEditingController();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final FocusNode _regEmailFocus = FocusNode();
  final FocusNode _regPasswordFocus = FocusNode();
  final FocusNode _regConfirmFocus = FocusNode();

  int _tabIndex = 0; // 0 = Sign In, 1 = Create Account

  // Professional blue color palette
  static const Color primaryBlue = Color(0xFF1E40AF); // Deep blue
  static const Color accentBlue = Color(0xFF3B82F6); // Bright blue
  static const Color lightBlue = Color(0xFF60A5FA); // Light blue
  static const Color veryLightBlue = Color(0xFFDEEBFF); // Very light blue
  static const Color darkBlue = Color(0xFF1E3A8A); // Dark blue

  // Animation controllers
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  double _headerHeight = 0.35;
  bool _isKeyboardVisible = false;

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

    _emailFocus.addListener(_handleFocusChange);
    _passwordFocus.addListener(_handleFocusChange);
    _regEmailFocus.addListener(_handleFocusChange);
    _regPasswordFocus.addListener(_handleFocusChange);
    _regConfirmFocus.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    final hasFocus = _emailFocus.hasFocus || _passwordFocus.hasFocus ||
        _regEmailFocus.hasFocus || _regPasswordFocus.hasFocus || _regConfirmFocus.hasFocus;
    final keyboardVisible = MediaQuery.of(context).viewInsets.bottom > 0;

    if (hasFocus && keyboardVisible && !_isKeyboardVisible) {
      setState(() {
        _isKeyboardVisible = true;
        _headerHeight = 0.18;
      });
    } else if (!hasFocus && !keyboardVisible && _isKeyboardVisible) {
      setState(() {
        _isKeyboardVisible = false;
        _headerHeight = 0.35;
      });
    }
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
    email.dispose(); password.dispose();
    regEmail.dispose(); regPassword.dispose(); regConfirm.dispose();
    _emailFocus.removeListener(_handleFocusChange);
    _passwordFocus.removeListener(_handleFocusChange);
    _regEmailFocus.removeListener(_handleFocusChange);
    _regPasswordFocus.removeListener(_handleFocusChange);
    _regConfirmFocus.removeListener(_handleFocusChange);
    _emailFocus.dispose(); _passwordFocus.dispose();
    _regEmailFocus.dispose(); _regPasswordFocus.dispose(); _regConfirmFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: BlocListener<loginBloc, LoginState>(
        listenWhen: (previous, current) {
          // Once OTP flow has started (previous was OtpSentState or an OTP-phase state),
          // let the OtpVerificationScreen handle everything — don't process here.
          if (previous is OtpSentState ||
              previous is OtpVerifyingState ||
              previous is OtpResentState) {
            return false;
          }
          // Also ignore OTP-specific states even on first emission
          if (current is OtpVerifyingState || current is OtpResentState) {
            return false;
          }
          return true;
        },
        listener: (context, state) {
          if (state is OtpSentState) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => BlocProvider.value(
                  value: context.read<loginBloc>(),
                  child: OtpVerificationScreen(email: state.email),
                ),
              ),
            );
          }
          if (state is AuthLoggedInWithNoSetup) {
            Navigator.pushNamed(context, '/setup-account');
          }
          if (state is AuthLoggedInWithSetup) {
            Navigator.pushReplacementNamed(context, '/home');
          }
          if (state is AuthError) {
            showCustomSnackBar(context, state.message);
          }
        },
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          body: Stack(
            children: [
              // Animated gradient background
              Positioned.fill(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  decoration: BoxDecoration(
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
                  right: -50 - (index * 80),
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
                bottom: false,
                child: Column(
                  children: [
                    // Animated header section
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                      height: size.height * _headerHeight,
                      child: FadeTransition(
                        opacity: _fadeAnimation,
                        child: _buildHeaderSection(),
                      ),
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
                              top: 40,
                              bottom:
                                  keyboardHeight > 0 ? keyboardHeight + 20 : 40,
                            ),
                            child: _tabIndex == 0
                                ? _buildFormSection()
                                : _buildRegisterSection(),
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

  Widget _buildHeaderSection() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 20),

        // VEXO Logo with modern design
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: darkBlue.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Modern icon
              Container(
                width: _isKeyboardVisible ? 28 : 36,
                height: _isKeyboardVisible ? 28 : 36,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [accentBlue, primaryBlue],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.verified_rounded,
                  color: Colors.white,
                  size: _isKeyboardVisible ? 18 : 22,
                ),
              ),
              const SizedBox(width: 12),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                style: TextStyle(
                  fontSize: _isKeyboardVisible ? 24 : 32,
                  fontWeight: FontWeight.w800,
                  color: primaryBlue,
                  letterSpacing: 1.5,
                ),
                child: const Text("VEXO"),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Subtitle
        AnimatedOpacity(
          duration: const Duration(milliseconds: 300),
          opacity: _isKeyboardVisible ? 0 : 1,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: _isKeyboardVisible ? 0 : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "Your trusted platform for secure access",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.white.withOpacity(0.95),
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFormSection() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tab switcher
          _buildTabSwitcher(),
          const SizedBox(height: 28),
          Text(
            "Welcome Back",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: darkBlue,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Sign in to continue your journey",
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 35),

          // Email field with label
          _buildFieldLabel("Email Address"),
          const SizedBox(height: 8),
          _buildStyledTextField(
            controller: email,
            focusNode: _emailFocus,
            hintText: 'Enter your email',
            icon: Icons.email_outlined,
            validator: validateEmail,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) {
              FocusScope.of(context).requestFocus(_passwordFocus);
            },
          ),
          const SizedBox(height: 25),

          // Password field with label
          _buildFieldLabel("Password"),
          const SizedBox(height: 8),
          _buildStyledTextField(
            controller: password,
            focusNode: _passwordFocus,
            hintText: 'Enter your password',
            icon: Icons.lock_outline_rounded,
            validator: validatePassword,
            obsucreText: true,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) {
              _submitForm();
            },
          ),
          const SizedBox(height: 12),

          // Forgot password
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => ResetPassword()),
                );
              },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
              ),
              child: Text(
                "Forgot Password?",
                style: TextStyle(
                  color: accentBlue,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),

          // Login button with gradient
          Container(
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
                onTap: _submitForm,
                borderRadius: BorderRadius.circular(16),
                child: BlocBuilder<loginBloc, LoginState>(
                  builder: (context, state) {
                    if (state is AuthLoading) {
                      return const Center(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        ),
                      );
                    }
                    return Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            'Sign In',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                          SizedBox(width: 10),
                          Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),

          // Divider with text
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 1,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.grey[200]!, Colors.grey[400]!],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "New to VEXO?",
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  height: 1,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.grey[400]!, Colors.grey[200]!],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),

          // Sign up hint with icon
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: veryLightBlue,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: lightBlue.withOpacity(0.3), width: 1),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.info_outline_rounded,
                    color: accentBlue,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    "Enter your email and password - we'll create your account automatically",
                    style: TextStyle(
                      color: darkBlue,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: darkBlue,
        letterSpacing: 0.3,
      ),
    );
  }

  Widget _buildStyledTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hintText,
    required IconData icon,
    String? Function(String?)? validator,
    bool obsucreText = false,
    TextInputAction? textInputAction,
    void Function(String)? onFieldSubmitted,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: focusNode.hasFocus ? accentBlue : Colors.grey[300]!,
          width: focusNode.hasFocus ? 2 : 1,
        ),
        boxShadow:
            focusNode.hasFocus
                ? [
                  BoxShadow(
                    color: accentBlue.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
                : null,
      ),
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        validator: validator,
        obscureText: obsucreText,
        textInputAction: textInputAction,
        onFieldSubmitted: onFieldSubmitted,
        style: TextStyle(
          fontSize: 15,
          color: darkBlue,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.grey[400],
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: Icon(
            icon,
            color: focusNode.hasFocus ? accentBlue : Colors.grey[400],
            size: 22,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }

  // ─── Register section ────────────────────────────────────────────────────
  Widget _buildRegisterSection() {
    return Form(
      key: _registerFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTabSwitcher(),
          const SizedBox(height: 28),
          Text(
            "Create Account",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: darkBlue,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Enter your details to get started",
            style: TextStyle(fontSize: 15, color: Colors.grey[600], fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 32),
          _buildFieldLabel("Email Address"),
          const SizedBox(height: 8),
          _buildStyledTextField(
            controller: regEmail,
            focusNode: _regEmailFocus,
            hintText: 'Enter your email',
            icon: Icons.email_outlined,
            validator: validateEmail,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_regPasswordFocus),
          ),
          const SizedBox(height: 22),
          _buildFieldLabel("Password"),
          const SizedBox(height: 8),
          _buildStyledTextField(
            controller: regPassword,
            focusNode: _regPasswordFocus,
            hintText: 'Create a password',
            icon: Icons.lock_outline_rounded,
            validator: validatePassword,
            obsucreText: true,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_regConfirmFocus),
          ),
          const SizedBox(height: 22),
          _buildFieldLabel("Confirm Password"),
          const SizedBox(height: 8),
          _buildStyledTextField(
            controller: regConfirm,
            focusNode: _regConfirmFocus,
            hintText: 'Confirm your password',
            icon: Icons.lock_outline_rounded,
            validator: (val) {
              if (val == null || val.isEmpty) return 'Please confirm your password';
              if (val != regPassword.text) return 'Passwords do not match';
              return null;
            },
            obsucreText: true,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _submitRegister(),
          ),
          const SizedBox(height: 32),
          // Sign Up button
          Container(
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
                onTap: _submitRegister,
                borderRadius: BorderRadius.circular(16),
                child: BlocBuilder<loginBloc, LoginState>(
                  builder: (context, state) {
                    if (state is AuthLoading) {
                      return const Center(
                        child: SizedBox(
                          width: 24, height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        ),
                      );
                    }
                    return const Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Create Account',
                              style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: 0.5)),
                          SizedBox(width: 10),
                          Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 22),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // ─── Tab switcher ─────────────────────────────────────────────────────────
  Widget _buildTabSwitcher() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          _buildTab("Sign In", 0),
          _buildTab("Create Account", 1),
        ],
      ),
    );
  }

  Widget _buildTab(String label, int index) {
    final isActive = _tabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _tabIndex = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(11),
            boxShadow: isActive
                ? [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8, offset: const Offset(0, 2))]
                : [],
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              color: isActive ? const Color(0xFF1E40AF) : Colors.grey[500],
            ),
          ),
        ),
      ),
    );
  }

  void _submitRegister() {
    if (_registerFormKey.currentState!.validate()) {
      context.read<loginBloc>().add(
        AuthRegisterEvent(
          email: regEmail.text.trim(),
          password: regPassword.text.trim(),
        ),
      );
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      context.read<loginBloc>().add(
        AuthLoginEvent(
          email: email.text.trim(),
          password: password.text.trim(),
        ),
      );
    }
  }
}
