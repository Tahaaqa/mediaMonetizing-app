import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/CustomSnackBar.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/loader/BasicLoaderIndicator.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../core/utils/validators/regisValidator.dart';
import '../../../widgets/CustomButton.dart';
import '../../../widgets/CustomTextField.dart';
import '../Cubit/resetPasswordCubit.dart';
import '../Cubit/states.dart';

class ResetPageView extends StatefulWidget {
  const ResetPageView({super.key});

  @override
  State<ResetPageView> createState() => _ResetPageViewState();
}

class _ResetPageViewState extends State<ResetPageView> {
  final TextEditingController emailForPassReset = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final FocusNode _emailFocus = FocusNode();

  @override
  void dispose() {
    _emailFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocListener<ResetPasswordCubit, ResetPasswordState>(
          listener: (context, state) {
            if (state is ResetPasswordSuccess) {
              showCustomSnackBar(
                  context,
                  "Password reset link sent to your email",
                  color: AppColors.success
              );
            } else if (state is ResetPasswordFailure) {
              showCustomSnackBar(context, state.error);
            }
          },
          child: Container(
            decoration: BoxDecoration(
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back button
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(Icons.arrow_back_rounded, size: 28),
                    color: Colors.grey[700],
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                  ),

                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 40),

                          // Header icon
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.lock_reset_rounded,
                              color: AppColors.primary,
                              size: 50,
                            ),
                          ),

                          const SizedBox(height: 30),

                          // Title
                          Text(
                            "Reset Your Password",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              color: AppColors.foreground,
                              letterSpacing: 0.5,
                            ),
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 15),

                          // Description
                          Text(
                            "Enter your email to receive a password reset link",
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.grey[600],
                              height: 1.4,
                            ),
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 50),

                          // Email field
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 15),
                              child: Row(
                                children: [
                                  Icon(Icons.email_outlined, color: Colors.grey[500], size: 22),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: TextFormField(
                                      controller: emailForPassReset,
                                      focusNode: _emailFocus,
                                      validator: validateEmail,
                                      decoration: InputDecoration(
                                        hintText: "Enter your email address",
                                        border: InputBorder.none,
                                        hintStyle: TextStyle(color: Colors.grey[500]),
                                        errorStyle: TextStyle(height: 0),
                                      ),
                                      style: TextStyle(color: Colors.grey[800], fontSize: 16),
                                      keyboardType: TextInputType.emailAddress,
                                      textInputAction: TextInputAction.done,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 40),

                          // Send button
                          SizedBox(
                            width: double.infinity,
                            child: Custombutton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<ResetPasswordCubit>().resetPassword(
                                    emailForPassReset.text.trim().toLowerCase(),
                                  );
                                }
                              },
                              height: 55,
                              color: AppColors.primary,
                              child: BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
                                builder: (context, state) {
                                  if (state is ResetPasswordLoading) {
                                    return Basicloaderindicator();
                                  }
                                  return Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Send Reset Link',
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Icon(Icons.arrow_forward_rounded, color: Colors.white , size: 20),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ),

                          const SizedBox(height: 30),

                          // Additional info
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color:  AppColors.primaryLight.withOpacity(.1),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.info_outline_rounded, color: AppColors.accentBlue, size: 20),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    "Check your spam folder if you don't see the email in your inbox",
                                    style: TextStyle(
                                      color:  AppColors.accentBlue,
                                      fontSize: 14,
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
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}