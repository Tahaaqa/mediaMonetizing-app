import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/scheduler.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';
import 'package:intl/intl.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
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
  final Color accentBlue = AppColors.primary;
  final Color backgroundColor = Colors.white;
  final Color textColor = Colors.black;
  bool _isCopying = false;

  @override
  Widget build(BuildContext context) {
    final bool isMedia = widget.state.dataType == "media";
    final formattedDate = DateFormat(
      'MMM dd, yyyy • HH:mm',
    ).format(DateTime.parse(widget.state.date));

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: backgroundColor,
        body: SafeArea(
          child: Column(
            children: [
              // Header with back button and menu
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.arrow_back,
                          color: textColor,
                          size: 20,
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Text(
                      'Lumio',
                      style: TextStyle(
                        color: accentBlue,
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                      ),
                    ),
                    SizedBox(width: 20),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      SizedBox(height: 20),

                      // Success Icon
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: accentBlue.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.lock_outline_rounded,
                          color: accentBlue,
                          size: 40,
                        ),
                      ),

                      SizedBox(height: 24),

                      // Main Title
                      Text(
                        'Content Secured!',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: textColor,
                        ),
                      ),

                      SizedBox(height: 8),

                      // Subtitle
                      Text(
                        'Your content is locked and ready to share',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      SizedBox(height: 32),

                      // Share Section
                      _buildShareSection(),

                      SizedBox(height: 24),

                      // Quick Share Title
                      Text(
                        'Share Instantly',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: textColor,
                        ),
                      ),

                      SizedBox(height: 16),

                      // Platform Grid
                      _buildPlatformGrid(),

                      SizedBox(height: 32),

                      // Details Card
                      _buildDetailsCard(formattedDate),

                      SizedBox(height: 40),

                      // Done Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: accentBlue,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            'Done',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20),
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

  Widget _buildShareSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'SHAREABLE LINK',
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.0,
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[200]!),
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
                        style: TextStyle(
                          color: textColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Tap copy button to share',
                        style: TextStyle(color: Colors.grey[500], fontSize: 12),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12),
                GestureDetector(
                  onTap: _copyToClipboard,
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: _isCopying ? Colors.green : accentBlue,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child:
                        _isCopying
                            ? Icon(Icons.check, color: Colors.white, size: 18)
                            : Text(
                              'COPY',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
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

  Widget _buildPlatformGrid() {
    final platforms = [
      {
        'icon': FontAwesomeIcons.instagram,
        'color': Colors.pink,
        'name': 'Instagram',
      },
      {
        'icon': FontAwesomeIcons.facebook,
        'color': Colors.blue,
        'name': 'Facebook',
      },
      {
        'icon': FontAwesomeIcons.xTwitter,
        'color': Colors.black,
        'name': 'Twitter',
      },
      {
        'icon': FontAwesomeIcons.whatsapp,
        'color': Colors.green,
        'name': 'WhatsApp',
      },
      {
        'icon': FontAwesomeIcons.telegram,
        'color': Colors.blue[300]!,
        'name': 'Telegram',
      },
      {
        'icon': FontAwesomeIcons.link,
        'color': Colors.grey[600]!,
        'name': 'Copy Link',
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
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
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(icon, color: color, size: 24),
            SizedBox(height: 8),
            Text(
              name,
              style: TextStyle(
                color: textColor,
                fontSize: 11,
                fontWeight: FontWeight.w500,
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
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.info_outline, color: accentBlue, size: 16),
                SizedBox(width: 8),
                Text(
                  'DETAILS',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            _buildDetailRow('Platform', 'Lumio'),
            _buildDetailRow('Created', formattedDate),
            _buildDetailRow(
              'Content Type',
              widget.state.dataType.toUpperCase(),
            ),
            _buildDetailRow('Status', 'Secured & Ready'),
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
          Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontSize: 14,
              fontWeight: FontWeight.w500,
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
          CircularProgressIndicator(color: accentBlue),
          SizedBox(height: 12),
          Text('Loading content...', style: TextStyle(color: Colors.grey[600])),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, color: Colors.grey[400], size: 40),
          SizedBox(height: 8),
          Text(
            'Content unavailable',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Future<bool> _ensureImageAvailable(String url) async {
    try {
      final response = await http
          .head(Uri.parse(url))
          .timeout(Duration(seconds: 3));
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  Future<void> _copyToClipboard() async {
    setState(() => _isCopying = true);
    await Clipboard.setData(ClipboardData(text: widget.state.url));
    await Future.delayed(Duration(seconds: 2));
    if (mounted) setState(() => _isCopying = false);
  }

  void _showOptionsMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.share, color: accentBlue),
                title: Text('Share via...', style: TextStyle(color: textColor)),
                onTap: () {
                  Navigator.pop(context);
                  _shareContentWithoutCopyFeedback();
                },
              ),
              ListTile(
                leading: Icon(Icons.download, color: accentBlue),
                title: Text(
                  'Download Content',
                  style: TextStyle(color: textColor),
                ),
                onTap: () {
                  Navigator.pop(context);
                  // Implement download functionality
                },
              ),
              ListTile(
                leading: Icon(Icons.qr_code, color: accentBlue),
                title: Text(
                  'Generate QR Code',
                  style: TextStyle(color: textColor),
                ),
                onTap: () {
                  Navigator.pop(context);
                  // Implement QR code generation
                },
              ),
              ListTile(
                leading: Icon(Icons.analytics, color: accentBlue),
                title: Text(
                  'View Analytics',
                  style: TextStyle(color: textColor),
                ),
                onTap: () {
                  Navigator.pop(context);
                  // Implement analytics view
                },
              ),
              SizedBox(height: 8),
              Divider(),
              SizedBox(height: 8),
              ListTile(
                leading: Icon(Icons.close, color: Colors.grey),
                title: Text('Cancel', style: TextStyle(color: Colors.grey)),
                onTap: () => Navigator.pop(context),
              ),
            ],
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
