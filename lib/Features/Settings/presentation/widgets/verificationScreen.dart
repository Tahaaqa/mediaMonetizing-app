import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_custom_tabs/flutter_custom_tabs.dart' as custom_tabs;
import '../../../../core/network/Connectivity.dart';
import '../../../../core/network/DioSetup.dart';
import '../../../../core/utils/loader/BasicLoaderIndicator.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../serviceLocator.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  bool _isLoading = true;
  bool _hasError = false;
  String? _verificationUrl;
  bool _customTabsFailed = false;
  final Color _primaryColor = Color(0xFF3B82F6); // Brand green

  @override
  void initState() {
    super.initState();
    _initializeVerification();
  }

  Future<void> _initializeVerification() async {
    try {
      await _fetchVerificationUrl();
      if (mounted) {
        setState(() => _isLoading = false);
      }
    } catch (e) {
      debugPrint('Initialization error: $e');
      if (mounted) {
        setState(() {
          _hasError = true;
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _fetchVerificationUrl() async {
    try {
      if (!await isInternetAvailable()) {
        throw 'No internet connection';
      }

      final response = await getIt<DioClient>().dio.get("/KYC/verif");

      if (response.data is Map && response.data["url"] is String) {
        if (mounted) {
          setState(() {
            _verificationUrl = response.data["url"];
          });
        }
      } else {
        throw Exception("Invalid response format");
      }
    } catch (error) {
      debugPrint('Error fetching verification URL: $error');
      throw error;
    }
  }

  Future<void> _launchVerification() async {
    if (_verificationUrl == null) return;

    setState(() => _isLoading = true);

    try {
      if (Platform.isAndroid && !_customTabsFailed) {
        await _launchWithCustomTabs();
      } else {
        await _launchWithBrowser();
      }
    } catch (e) {
      debugPrint('Error launching verification: $e');
      if (mounted) {
        setState(() {
          _hasError = true;
          _customTabsFailed = true;
        });
        _showErrorDialog();
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _launchWithCustomTabs() async {
    try {
      final theme = Theme.of(context);
      await custom_tabs.launchUrl(
        Uri.parse(_verificationUrl!),
        customTabsOptions: custom_tabs.CustomTabsOptions(
          colorSchemes: custom_tabs.CustomTabsColorSchemes.defaults(
            toolbarColor: theme.colorScheme.surface,
            navigationBarColor: theme.colorScheme.surface,
          ),
          urlBarHidingEnabled: true,
          showTitle: true,
        ),
      );
    } on PlatformException catch (e) {
      debugPrint('Custom Tabs failed, falling back to browser: $e');
      await _launchWithBrowser();
    } catch (e) {
      debugPrint('Custom Tabs error: $e');
      rethrow;
    }
  }

  Future<void> _launchWithBrowser() async {
    try {
      if (await canLaunchUrl(Uri.parse(_verificationUrl!))) {
        await launchUrl(
          Uri.parse(_verificationUrl!),
          mode: LaunchMode.externalApplication,
        );
      } else {
        throw Exception('Could not launch URL');
      }
    } catch (e) {
      debugPrint('Browser launch error: $e');
      rethrow;
    }
  }

  void _showErrorDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        title: Text('Oops! Verification Issue',
            style: TextStyle(color: Colors.grey[800], fontWeight: FontWeight.w600)),
        content: Text('We\'re having trouble connecting to the verification service. '
            'Please check your internet connection and try again.',
            style: TextStyle(color: Colors.grey[600])),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Got it', style: TextStyle(color: _primaryColor, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics()),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back button row
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.arrow_back, color: Colors.grey[700], size: 20),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 30),

              // Main content based on state
              if (_isLoading) _buildLoadingState(),
              if (_hasError) _buildErrorState(),
              if (!_isLoading && !_hasError) _buildVerificationContent(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Column(
      children: [
        SizedBox(height: 80),
        Center(
          child: Column(
            children: [
              Basicloaderindicator(),
              SizedBox(height: 25),
              Text(
                'Getting things ready...',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Preparing your secure verification',
                style: TextStyle(
                  color: Colors.grey[500],
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildErrorState() {
    return Column(
      children: [
        SizedBox(height: 40),
        Center(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.wifi_off_rounded, size: 40, color: Colors.red[400]),
              ),
              SizedBox(height: 24),
              Text(
                'Connection Issue',
                style: TextStyle(
                  color: Colors.grey[800],
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 12),
              Text(
                'We can\'t reach the verification service right now.\nPlease check your connection.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _isLoading = true;
                    _hasError = false;
                  });
                  _initializeVerification();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryColor,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text('Try Again', style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVerificationContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header section
        Center(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: _primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.verified_user_rounded, size: 50, color: _primaryColor),
              ),
              SizedBox(height: 24),
              Text(
                'Verify Your Identity',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: Colors.grey[900],
                  letterSpacing: -0.5,
                ),
              ),
              SizedBox(height: 12),
              Text(
                'Let\'s get you verified quickly and securely',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 40),

        // Benefits list
        _buildBenefitItem(
            icon: Icons.security_rounded,
            title: 'Secure Process',
            description: 'Your information is protected with bank-level encryption'
        ),

        SizedBox(height: 20),

        _buildBenefitItem(
            icon: Icons.speed_rounded,
            title: 'Quick Verification',
            description: 'Typically takes just a few minutes to complete'
        ),

        SizedBox(height: 20),

        _buildBenefitItem(
            icon: Icons.lock_rounded,
            title: 'Privacy First',
            description: 'We only request what\'s necessary for verification'
        ),

        SizedBox(height: 40),

        // Info box
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _primaryColor.withOpacity(0.06),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _primaryColor.withOpacity(0.2)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_outline_rounded, size: 20, color: _primaryColor),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'You\'ll be redirected to our secure verification partner to complete the process',
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 40),

        // Action button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _launchVerification,
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryColor,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 0,
            ),
            child: Text(
              'Begin Verification',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),

        SizedBox(height: 20),

        // Footer text
        Center(
          child: Text(
            'This helps us keep your account safe and secure',
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBenefitItem({required IconData icon, required String title, required String description}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _primaryColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 18, color: _primaryColor),
        ),
        SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
              SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}