import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/CustomSnackBar.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../core/utils/theme/app_theme.dart';
import '../bloc/event/events.dart';
import '../bloc/logInBloc/loginBloc.dart';
import '../bloc/state/states.dart';
import '../../../../core/utils/colors/appColors.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String email;
  const OtpVerificationScreen({super.key, required this.email});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen>
    with TickerProviderStateMixin {
  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  int _resendCooldown = 0;
  Timer? _resendTimer;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _shakeAnimation = Tween<double>(
      begin: 0,
      end: 12,
    ).chain(CurveTween(curve: Curves.elasticIn)).animate(_shakeController);
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    _shakeController.dispose();
    _resendTimer?.cancel();
    super.dispose();
  }

  String get _otp => _controllers.map((c) => c.text).join();

  void _submit() {
    if (_otp.length < 6) {
      showCustomSnackBar(context, "Please enter the full 6-digit code.");
      return;
    }
    context.read<loginBloc>().add(
      AuthVerifyOtpEvent(email: widget.email, otp: _otp),
    );
  }

  void _startResendCooldown() {
    setState(() => _resendCooldown = 60);
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_resendCooldown <= 1) {
        t.cancel();
        setState(() => _resendCooldown = 0);
      } else {
        setState(() => _resendCooldown--);
      }
    });
  }

  void _shake() {
    _shakeController.forward(from: 0);
    for (final c in _controllers) {
      c.clear();
    }
    _focusNodes[0].requestFocus();
  }

  Widget _buildDigitBox(
    int index, {
    required double width,
    required double height,
  }) {
    final node = _focusNodes[index];
    return AnimatedBuilder(
      animation: node,
      builder: (context, child) {
        final isFocused = node.hasFocus;
        final fontSize = (width * 0.55).clamp(16.0, 22.0);
        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(AppRadius.input),
            border: Border.all(
              color: isFocused ? AppColors.primary : AppColors.border,
              width: 2,
            ),
            boxShadow: isFocused ? AppShadows.hardPink(offset: 2) : null,
          ),
          child: TextFormField(
            controller: _controllers[index],
            focusNode: node,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            maxLength: 1,
            style: AppTextStyles.header.copyWith(
              fontSize: fontSize,
              fontWeight: FontWeight.w700,
            ),
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(
              counterText: "",
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            onChanged: (val) {
              if (val.isNotEmpty && index < 5) {
                _focusNodes[index + 1].requestFocus();
              }
              if (val.isNotEmpty && index == 5) {
                _focusNodes[index].unfocus();
                _submit();
              }
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<loginBloc, LoginState>(
      listener: (context, state) {
        if (state is AuthError) {
          showCustomSnackBar(context, state.message);
          _shake();
        }
        if (state is AuthLoggedInWithNoSetup) {
          Navigator.pushReplacementNamed(context, '/setup-account');
        }
        if (state is AuthLoggedInWithSetup) {
          Navigator.pushReplacementNamed(context, '/home');
        }
        if (state is OtpResentState) {
          showCustomSnackBar(context, "New code sent to ${state.email}");
          _startResendCooldown();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Stack(
              children: [
                Positioned.fill(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: AppColors.card,
                                  borderRadius: BorderRadius.circular(
                                    AppRadius.input,
                                  ),
                                  border: Border.all(
                                    color: AppColors.border,
                                    width: 2,
                                  ),
                                  boxShadow: AppShadows.hardBlack(offset: 2),
                                ),
                                child: const Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  size: 18,
                                  color: AppColors.foreground,
                                ),
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.secondary,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.pill,
                                ),
                                border: Border.all(
                                  color: AppColors.border,
                                  width: 2,
                                ),
                                boxShadow: AppShadows.hardBlack(offset: 2),
                              ),
                              child: Text(
                                "Email verification",
                                style: AppTextStyles.labelSmall.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.foreground,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(22),
                          decoration: AppDecorations.card,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 70,
                                height: 70,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(
                                    AppRadius.card,
                                  ),
                                  border: Border.all(
                                    color: AppColors.border,
                                    width: 2,
                                  ),
                                  boxShadow: AppShadows.hardBlack(offset: 3),
                                ),
                                child: const Icon(
                                  Icons.mark_email_read_outlined,
                                  color: AppColors.foreground,
                                  size: 34,
                                ),
                              ),
                              const SizedBox(height: 18),
                              Text(
                                "Check your inbox",
                                style: AppTextStyles.header.copyWith(
                                  fontSize: 28,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "We sent a 6-digit code to",
                                style: AppTextStyles.bodySmall,
                              ),
                              const SizedBox(height: 10),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.muted,
                                  borderRadius: BorderRadius.circular(
                                    AppRadius.input,
                                  ),
                                  border: Border.all(
                                    color: AppColors.border,
                                    width: 2,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.alternate_email_rounded,
                                      size: 18,
                                      color: AppColors.foreground,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        widget.email,
                                        style: AppTextStyles.labelMedium
                                            .copyWith(
                                              fontWeight: FontWeight.w700,
                                            ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 22),
                              AnimatedBuilder(
                                animation: _shakeAnimation,
                                builder: (context, child) {
                                  return Transform.translate(
                                    offset: Offset(_shakeAnimation.value, 0),
                                    child: child,
                                  );
                                },
                                child: LayoutBuilder(
                                  builder: (context, constraints) {
                                    const spacing = 8.0;
                                    const maxBox = 52.0;
                                    final available = constraints.maxWidth;
                                    final rawBox =
                                        (available - spacing * 5) / 6;
                                    if (rawBox < 30) {
                                      final wrapBox =
                                          (available - spacing * 2) / 3;
                                      final wrapSize = wrapBox.clamp(
                                        24.0,
                                        maxBox,
                                      );
                                      final wrapHeight = (wrapSize + 10).clamp(
                                        44.0,
                                        62.0,
                                      );
                                      return Wrap(
                                        spacing: spacing,
                                        runSpacing: spacing,
                                        children: List.generate(
                                          6,
                                          (index) => _buildDigitBox(
                                            index,
                                            width: wrapSize,
                                            height: wrapHeight,
                                          ),
                                        ),
                                      );
                                    }
                                    final boxSize = rawBox.clamp(30.0, maxBox);
                                    final boxHeight = (boxSize + 10).clamp(
                                      46.0,
                                      62.0,
                                    );
                                    return Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: List.generate(
                                        6,
                                        (index) => _buildDigitBox(
                                          index,
                                          width: boxSize,
                                          height: boxHeight,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 26),
                        BlocBuilder<loginBloc, LoginState>(
                          builder: (context, state) {
                            final isLoading =
                                state is AuthLoading ||
                                state is OtpVerifyingState;
                            return Container(
                              width: double.infinity,
                              height: 56,
                              decoration: AppDecorations.buttonBold,
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: isLoading ? null : _submit,
                                  borderRadius: AppRadius.buttonRadius,
                                  child: Center(
                                    child:
                                        isLoading
                                            ? const SizedBox(
                                              width: 22,
                                              height: 22,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2.5,
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                      Color
                                                    >(AppColors.primary),
                                              ),
                                            )
                                            : Text(
                                              "Verify code",
                                              style: AppTextStyles.buttonBold,
                                            ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 16),
                        Center(
                          child: BlocBuilder<loginBloc, LoginState>(
                            builder: (context, state) {
                              final isLoading = state is AuthLoading;
                              if (_resendCooldown > 0) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.muted,
                                    borderRadius: BorderRadius.circular(
                                      AppRadius.pill,
                                    ),
                                    border: Border.all(
                                      color: AppColors.border,
                                      width: 2,
                                    ),
                                  ),
                                  child: Text(
                                    "Resend in ${_resendCooldown}s",
                                    style: AppTextStyles.labelSmall.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                );
                              }
                              return Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap:
                                      isLoading
                                          ? null
                                          : () {
                                            context.read<loginBloc>().add(
                                              AuthResendOtpEvent(
                                                email: widget.email,
                                              ),
                                            );
                                            _startResendCooldown();
                                          },
                                  borderRadius: BorderRadius.circular(
                                    AppRadius.pill,
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.card,
                                      borderRadius: BorderRadius.circular(
                                        AppRadius.pill,
                                      ),
                                      border: Border.all(
                                        color: AppColors.border,
                                        width: 2,
                                      ),
                                      boxShadow: AppShadows.hardBlack(
                                        offset: 2,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.refresh_rounded,
                                          size: 18,
                                          color: AppColors.foreground,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          "Resend code",
                                          style: AppTextStyles.labelMedium
                                              .copyWith(
                                                fontWeight: FontWeight.w700,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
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
}
