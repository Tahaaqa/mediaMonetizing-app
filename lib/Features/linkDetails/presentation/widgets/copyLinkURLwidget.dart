import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/textStyles/textStyles.dart';

class UrlCopy extends StatefulWidget {
  final String url;
  final String status;
  const UrlCopy({
    super.key,
    required this.url,
    this.status = 'live',
  });

  @override
  State<UrlCopy> createState() => _UrlCopyState();
}

class _UrlCopyState extends State<UrlCopy> {
  bool _isCopied = false;
  bool _isSharing = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primary.withOpacity(0.03),
              AppColors.primary.withOpacity(0.01),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.grey.withOpacity(0.15),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with icon
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary.withOpacity(0.15),
                        AppColors.primary.withOpacity(0.08),
                      ],
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.link_rounded,
                    size: 20,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Your Lumio Link",
                        style: AppTextStyles.textFieldTitle.copyWith(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "Copy or share your unique link",
                        style: AppTextStyles.greyRegularTxtLink.copyWith(
                          fontSize: 12,
                          color: AppColors.textSecondary.withOpacity(0.8),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // URL Preview Box
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: Colors.grey.withOpacity(0.1),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.url,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade700,
                        overflow: TextOverflow.ellipsis,
                      ),
                      maxLines: 1,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.link_rounded,
                    size: 16,
                    color: Colors.grey.shade500,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Action Buttons Row
            if (widget.status == 'draft') ...
            [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: Colors.orange.withOpacity(0.3),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline_rounded, size: 20, color: Colors.orange.shade700),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Complete payment setup to share this link',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.orange.shade800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ]
            else ...[
              Row(
              children: [
                // Copy Link Button
                Expanded(
                  child: _buildActionButton(
                    context: context,
                    icon: Icons.copy_rounded,
                    label: _isCopied ? 'Copied!' : 'Copy Link',
                    isActive: _isCopied,
                    isLoading: false,
                    onTap: _copyToClipboard,
                    isPrimary: false,
                  ),
                ),

                const SizedBox(width: 12),

                // Share Link Button
                Expanded(
                  child: _buildActionButton(
                    context: context,
                    icon: Icons.share_rounded,
                    label: _isSharing ? 'Sharing...' : 'Share Link',
                    isActive: _isSharing,
                    isLoading: _isSharing,
                    onTap: () => _shareLink(widget.url),
                    isPrimary: true,
                  ),
                ),
              ],
            ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required bool isActive,
    required bool isLoading,
    required VoidCallback onTap,
    required bool isPrimary,
  }) {
    final Color primaryColor = isPrimary ? AppColors.primary : Colors.grey.shade700;
    final Color activeColor = AppColors.success;

    return SizedBox(
      height: 52,
      child: ElevatedButton(
        onPressed: isLoading ? null : onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary
              ? (isActive
              ? activeColor
              : AppColors.primary)
              : (isActive
              ? activeColor.withOpacity(0.1)
              : Colors.white),
          foregroundColor: isPrimary
              ? Colors.white
              : (isActive ? activeColor : primaryColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: isPrimary
                ? BorderSide.none
                : BorderSide(
              color: isActive
                  ? activeColor
                  : primaryColor.withOpacity(0.25),
              width: 1.5,
            ),
          ),
          elevation: 0,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          animationDuration: const Duration(milliseconds: 200),
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: isLoading
              ? SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: isPrimary ? Colors.white : primaryColor,
            ),
          )
              : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: isPrimary
                    ? Colors.white
                    : (isActive ? activeColor : primaryColor),
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: isPrimary
                      ? Colors.white
                      : (isActive ? activeColor : primaryColor),
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _copyToClipboard() async {
    await FlutterClipboard.copy(widget.url);
    setState(() => _isCopied = true);

    // Show success animation
    await Future.delayed(const Duration(milliseconds: 100));
    if (mounted) {
      setState(() {});
    }

    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _isCopied = false);
  }

  Future<void> _shareLink(String url) async {
    try {
      setState(() => _isSharing = true);
      await Share.share(
        "This is my Lumio link :) : $url",
        subject: "Check out my Lumio link",
      );
    } finally {
      if (mounted) {
        setState(() => _isSharing = false);
      }
    }
  }
}