import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/utils/colors/appColors.dart';
import '../../core/utils/textStyles/textStyles.dart';

class CustomTextField extends StatefulWidget {
  final String hintText;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final bool obsucreText;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final void Function(String)? onFieldSubmitted;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.focusNode,
    this.validator,
    this.obsucreText = false,
    this.keyboardType,
    this.textInputAction,
    this.onFieldSubmitted,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField>
    with SingleTickerProviderStateMixin {
  String? _errorText;
  bool _showObscureText = true;
  bool _isFocused = false;
  late AnimationController _animationController;
  late Animation<double> _animation;
  late Animation<Color?> _borderColorAnimation;
  late Animation<double> _errorScaleAnimation;
  late FocusNode _internalFocusNode;

  @override
  void initState() {
    super.initState();

    // Use provided focus node or create internal one
    _internalFocusNode = widget.focusNode ?? FocusNode();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.fastOutSlowIn,
    );

    _borderColorAnimation = ColorTween(
      begin: Colors.grey.withOpacity(0.5),
      end: AppColors.mainBlue,
    ).animate(_animation);

    _errorScaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    // Listen to focus changes
    _internalFocusNode.addListener(() {
      _onFocusChange(_internalFocusNode.hasFocus);
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    // Only dispose internal focus node, not external ones
    if (widget.focusNode == null) {
      _internalFocusNode.dispose();
    }
    super.dispose();
  }

  void _validate(String value) {
    final error = widget.validator?.call(value);
    setState(() {
      _errorText = error;
    });

    if (error != null) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  void _toggleObscureText() {
    setState(() {
      _showObscureText = !_showObscureText;
    });

    if (_showObscureText) {
      _animationController.reverse();
    } else {
      _animationController.forward();
    }
  }

  void _onFocusChange(bool hasFocus) {
    setState(() {
      _isFocused = hasFocus;
    });

    if (hasFocus && _errorText != null) {
      _animationController.forward();
    } else if (!hasFocus) {
      _animationController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                boxShadow:
                    _isFocused
                        ? [
                          BoxShadow(
                            color: AppColors.mainBlue.withOpacity(0.1),
                            blurRadius: 8,
                            spreadRadius: 1,
                            offset: const Offset(0, 2),
                          ),
                        ]
                        : null,
              ),
              child: TextFormField(
                controller: widget.controller,
                focusNode: _internalFocusNode,
                obscureText: widget.obsucreText && _showObscureText,
                validator: widget.validator,
                keyboardType: widget.keyboardType,
                textInputAction: widget.textInputAction,
                onFieldSubmitted: widget.onFieldSubmitted,
                style: AppTextStyles.blackRegularText.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  letterSpacing: .3,
                ),
                onChanged: _validate,
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  hintStyle: AppTextStyles.placeHolder.copyWith(
                    fontSize: 15,
                    letterSpacing: 0.5,
                    color: Colors.grey.shade500,
                  ),
                  errorStyle: const TextStyle(height: 0, fontSize: 0),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color:
                          _errorText != null
                              ? AppColors.error.withOpacity(0.3)
                              : Colors.grey.withOpacity(0.3),
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color:
                          _errorText != null ? AppColors.error : AppColors.accentBlue,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: AppColors.error.withOpacity(0.8),
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.error, width: 2),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  filled: true,
                  fillColor:
                      _errorText != null
                          ? AppColors.error.withOpacity(0.03)
                          : Colors.grey.withOpacity(0.03),
                  suffixIcon:
                      widget.obsucreText
                          ? Padding(
                            padding: const EdgeInsets.only(right: 4),
                            child: IconButton(
                              icon: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 300),
                                transitionBuilder: (
                                  Widget child,
                                  Animation<double> animation,
                                ) {
                                  return ScaleTransition(
                                    scale: animation,
                                    child: child,
                                  );
                                },
                                child:
                                    _showObscureText
                                        ? Icon(
                                          Icons.visibility_off_rounded,
                                          key: const ValueKey('hide'),
                                          color: Colors.grey.shade600,
                                          size: 22,
                                        )
                                        : Icon(
                                          Icons.visibility_rounded,
                                          key: const ValueKey('show'),
                                          color: AppColors.mainBlue,
                                          size: 22,
                                        ),
                              ),
                              onPressed: _toggleObscureText,
                            ),
                          )
                          : null,
                ),
              ),
            );
          },
        ),
        if (_errorText != null) ...[
          const SizedBox(height: 6),
          ScaleTransition(
            scale: _errorScaleAnimation,
            child: Row(
              children: [
                const Icon(
                  Icons.error_outline_rounded,
                  color: AppColors.error,
                  size: 14,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    _errorText!,
                    style: AppTextStyles.placeHolder.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.3,
                      color: AppColors.error,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
