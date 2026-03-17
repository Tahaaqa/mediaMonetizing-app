import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';
import 'package:intl/intl.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../core/utils/theme/app_theme.dart';
import '../../../../core/utils/consts/Strings.dart';
import '../../domain/entity/MediaCreatedEntity.dart';

class MediaCreatedSuccessScreen extends StatefulWidget {
  final MediaCreatedEntity state;

  const MediaCreatedSuccessScreen({super.key, required this.state});

  @override
  State<MediaCreatedSuccessScreen> createState() =>
      _MediaCreatedSuccessScreenState();
}

class _MediaCreatedSuccessScreenState extends State<MediaCreatedSuccessScreen> {
  bool _isCopying = false;

  /// Gate: true when the product is live and ready to share
  bool get _isLive => widget.state.status == 'live';

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat(
      'MMM dd, yyyy • HH:mm',
    ).format(DateTime.parse(widget.state.date));

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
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
                          Icons.arrow_back,
                          color: AppColors.foreground,
                          size: 20,
                        ),
                      ),
                    ),
                    Text(
                      'Lumio',
                      style: GoogleFonts.spaceGrotesk(
                        color: AppColors.primary,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),

                      // Icon — success green when live, orange-warning when draft
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: _isLive
                              ? AppColors.success.withOpacity(0.1)
                              : Colors.orange.withOpacity(0.1),
                          border: Border.all(color: AppColors.border, width: 2),
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: Icon(
                          _isLive
                              ? Icons.lock_outline_rounded
                              : Icons.warning_amber_rounded,
                          color: _isLive ? AppColors.success : Colors.orange,
                          size: 36,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Title — changes based on mode
                      Text(
                        _isLive
                            ? 'Content Secured!'
                            : 'Link Created — Setup Required',
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: _isLive ? 26 : 22,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 8),

                      // Subtitle
                      Text(
                        _isLive
                            ? 'Your content is locked and ready to share'
                            : 'Complete your payout setup to activate this link',
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          color: _isLive
                              ? AppColors.textSecondary
                              : Colors.orange.shade700,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 28),

                      // Share Section — greyed and blurred in draft mode
                      _isLive
                          ? _buildShareSection()
                          : _buildDraftShareSection(),

                      const SizedBox(height: 24),

                      // LIVE: share grid  |  DRAFT: CTA to complete setup
                      if (_isLive) ...[
                        Text(
                          'Share Instantly',
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildPlatformGrid(),
                      ] else ...[
                        _buildSetupCTA(),
                      ],

                      const SizedBox(height: 28),

                      // Details Card
                      _buildDetailsCard(formattedDate),

                      const SizedBox(height: 32),

                      // Done Button
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: double.infinity,
                          height: 56,
                          decoration: BoxDecoration(
                            color: AppColors.foreground,
                            border: Border.all(color: AppColors.border, width: 2),
                            borderRadius: BorderRadius.circular(AppRadius.button),
                            boxShadow: AppShadows.hardPink(offset: 4),
                          ),
                          child: Center(
                            child: Text(
                              'Done',
                              style: GoogleFonts.spaceGrotesk(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textOnDark,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── LIVE: full share section ──────────────────────────────────────────────
  Widget _buildShareSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'SHAREABLE LINK',
          style: GoogleFonts.spaceGrotesk(
            color: AppColors.textMuted,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: AppColors.border, width: 2),
            boxShadow: AppShadows.hardBlack(offset: 3),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.state.url,
                        style: GoogleFonts.spaceGrotesk(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Tap copy button to share',
                        style: GoogleFonts.inter(
                          color: AppColors.textMuted,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: _copyToClipboard,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: _isCopying ? AppColors.success : AppColors.primary,
                      border: Border.all(color: AppColors.border, width: 2),
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: _isCopying
                        ? const Icon(Icons.check, color: AppColors.textOnDark, size: 18)
                        : Text(
                            'COPY',
                            style: GoogleFonts.spaceGrotesk(
                              color: AppColors.textOnPrimary,
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ─── DRAFT: greyed-out + blurred link section ─────────────────────────────
  Widget _buildDraftShareSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'SHAREABLE LINK',
          style: GoogleFonts.spaceGrotesk(
            color: AppColors.textMuted.withOpacity(0.5),
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: _navigateToStripeSetup,
          child: Opacity(
            opacity: 0.4,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.card),
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(AppRadius.card),
                    border: Border.all(color: AppColors.border, width: 2),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.state.url,
                                style: GoogleFonts.spaceGrotesk(
                                  color: AppColors.textPrimary,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Complete setup to unlock',
                                style: GoogleFonts.inter(
                                  color: AppColors.textMuted,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade400,
                            border: Border.all(color: AppColors.border, width: 2),
                            borderRadius: BorderRadius.circular(AppRadius.sm),
                          ),
                          child: Text(
                            'COPY',
                            style: GoogleFonts.spaceGrotesk(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ─── DRAFT: CTA to complete Stripe onboarding ────────────────────────────
  Widget _buildSetupCTA() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.06),
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: Colors.orange.withOpacity(0.4), width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Warning icon
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.12),
                border: Border.all(color: Colors.orange.withOpacity(0.3), width: 2),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(
                Icons.warning_amber_rounded,
                color: Colors.orange.shade700,
                size: 24,
              ),
            ),

            const SizedBox(height: 16),

            Text(
              'Activate Your Link',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              'Complete payout setup to start selling',
              style: GoogleFonts.inter(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            // CTA Button
            GestureDetector(
              onTap: _navigateToStripeSetup,
              child: Container(
                width: double.infinity,
                height: 52,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  border: Border.all(color: AppColors.border, width: 2),
                  borderRadius: BorderRadius.circular(AppRadius.button),
                  boxShadow: AppShadows.hardBlack(offset: 3),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.account_balance_rounded, color: Colors.white, size: 20),
                    const SizedBox(width: 10),
                    Text(
                      'Complete Payment Setup',
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Navigate to Settings → Stripe payout setup ──────────────────────────
  void _navigateToStripeSetup() {
    // Pop back with a signal to switch to the Settings tab
    // The calling screen should handle this result and switch to Settings (index 3)
    Navigator.pop(context, 'open_settings');
  }

  Widget _buildPlatformGrid() {
    final platforms = [
      {
        'icon': FontAwesomeIcons.instagram,
        'color': const Color(0xFFE1306C),
        'name': 'Instagram',
      },
      {
        'icon': FontAwesomeIcons.facebook,
        'color': const Color(0xFF1877F2),
        'name': 'Facebook',
      },
      {
        'icon': FontAwesomeIcons.xTwitter,
        'color': AppColors.foreground,
        'name': 'Twitter',
      },
      {
        'icon': FontAwesomeIcons.whatsapp,
        'color': const Color(0xFF25D366),
        'name': 'WhatsApp',
      },
      {
        'icon': FontAwesomeIcons.telegram,
        'color': const Color(0xFF0088CC),
        'name': 'Telegram',
      },
      {
        'icon': FontAwesomeIcons.link,
        'color': AppColors.textSecondary,
        'name': 'Copy Link',
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.1,
      ),
      itemCount: platforms.length,
      itemBuilder: (context, index) {
        final platform = platforms[index];
        return _buildPlatformTile(
          platform['icon'] as IconData,
          platform['color'] as Color,
          platform['name'] as String,
        );
      },
    );
  }

  Widget _buildPlatformTile(IconData icon, Color color, String name) {
    return GestureDetector(
      onTap: () {
        if (name == 'Copy Link') {
          _copyToClipboard();
        } else {
          _shareToPlatform(name.toLowerCase());
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: AppColors.border, width: 2),
          boxShadow: AppShadows.hardBlack(offset: 3),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(
              name,
              style: GoogleFonts.inter(
                color: AppColors.textPrimary,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsCard(String formattedDate) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: AppColors.border, width: 2),
        boxShadow: AppShadows.hardBlack(offset: 3),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.15),
                    border: Border.all(color: AppColors.border, width: 2),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: const Icon(Icons.info_outline, color: AppColors.foreground, size: 16),
                ),
                const SizedBox(width: 10),
                Text(
                  'DETAILS',
                  style: GoogleFonts.spaceGrotesk(
                    color: AppColors.textMuted,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildDetailRow('Platform', 'Lumio'),
            _buildDetailRow('Created', formattedDate),
            _buildDetailRow(
              'Content Type',
              widget.state.dataType.toUpperCase(),
            ),
            _buildDetailRow(
              'Status',
              _isLive ? 'Secured & Ready' : 'Draft — Setup Required',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.inter(
              color: AppColors.textMuted,
              fontSize: 14,
            ),
          ),
          Flexible(
            child: Text(
              value,
              style: GoogleFonts.inter(
                color: _isLive || label != 'Status'
                    ? AppColors.textPrimary
                    : Colors.orange,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(color: AppColors.primary),
          const SizedBox(height: 12),
          Text(
            'Loading content...',
            style: GoogleFonts.inter(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, color: AppColors.textMuted, size: 40),
          const SizedBox(height: 8),
          Text(
            'Content unavailable',
            style: GoogleFonts.inter(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }

  Future<bool> _ensureImageAvailable(String url) async {
    try {
      final response = await http
          .head(Uri.parse(url))
          .timeout(const Duration(seconds: 3));
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  Future<void> _copyToClipboard() async {
    setState(() => _isCopying = true);
    await Clipboard.setData(ClipboardData(text: widget.state.url));
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _isCopying = false);
  }

  void _showOptionsMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.sheet)),
      ),
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.card,
            border: const Border(
              top: BorderSide(color: AppColors.border, width: 2),
              left: BorderSide(color: AppColors.border, width: 2),
              right: BorderSide(color: AppColors.border, width: 2),
            ),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.sheet)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 48,
                  height: 5,
                  decoration: BoxDecoration(
                    color: AppColors.foreground,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(height: 16),
                ListTile(
                  leading: const Icon(Icons.share, color: AppColors.primary),
                  title: Text('Share via...', style: GoogleFonts.inter(color: AppColors.textPrimary, fontWeight: FontWeight.w500)),
                  onTap: () {
                    Navigator.pop(context);
                    _shareContentWithoutCopyFeedback();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.download, color: AppColors.primary),
                  title: Text('Download Content', style: GoogleFonts.inter(color: AppColors.textPrimary, fontWeight: FontWeight.w500)),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.qr_code, color: AppColors.primary),
                  title: Text('Generate QR Code', style: GoogleFonts.inter(color: AppColors.textPrimary, fontWeight: FontWeight.w500)),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.analytics, color: AppColors.primary),
                  title: Text('View Analytics', style: GoogleFonts.inter(color: AppColors.textPrimary, fontWeight: FontWeight.w500)),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(height: 8),
                const Divider(color: AppColors.divider),
                const SizedBox(height: 8),
                ListTile(
                  leading: const Icon(Icons.close, color: AppColors.textMuted),
                  title: Text('Cancel', style: GoogleFonts.inter(color: AppColors.textMuted, fontWeight: FontWeight.w500)),
                  onTap: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _shareContentWithoutCopyFeedback() async {
    await Share.share(widget.state.url);
  }

  Future<void> _shareToPlatform(String platform) async {
    final schemes = {
      'instagram':
          'instagram://share?url=${Uri.encodeComponent(widget.state.url)}',
      'facebook': 'fb://share?u=${Uri.encodeComponent(widget.state.url)}',
      'twitter':
          'twitter://post?message=${Uri.encodeComponent(widget.state.url)}',
      'whatsapp':
          'whatsapp://send?text=${Uri.encodeComponent(widget.state.url)}',
      'telegram': 'tg://msg_url?url=${Uri.encodeComponent(widget.state.url)}',
    };

    try {
      if (schemes.containsKey(platform) &&
          await canLaunchUrl(Uri.parse(schemes[platform]!))) {
        await launchUrl(Uri.parse(schemes[platform]!));
      } else {
        await Share.share(widget.state.url);
      }
    } catch (e) {
      await Share.share(widget.state.url);
    }
  }
}
