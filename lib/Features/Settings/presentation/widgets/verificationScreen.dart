import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../../../core/network/Connectivity.dart';
import '../../../../core/network/DioSetup.dart';
import '../../../../core/utils/CustomSnackBar.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/loader/BasicLoaderIndicator.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../core/utils/theme/app_theme.dart';
import '../../../../serviceLocator.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final Color _primaryColor = AppColors.primary;
  final List<DropdownMenuItem<String>> _documentTypes = const [
    DropdownMenuItem(value: 'passport', child: Text('Passport')),
    DropdownMenuItem(value: 'id', child: Text('National ID card')),
    DropdownMenuItem(value: 'driving_license', child: Text('Driving License')),
  ];

  bool _isLoading = true;
  bool _isSubmitting = false;
  String _status = 'unverified';
  String? _rejectionReason;
  String _selectedDocumentType = 'passport';
  PlatformFile? _documentImage;
  PlatformFile? _selfieImage;

  @override
  void initState() {
    super.initState();
    _loadVerificationStatus();
  }

  Future<void> _loadVerificationStatus() async {
    try {
      if (!await isInternetAvailable()) {
        throw 'No internet connection';
      }

      final response = await getIt<DioClient>().dio.get('/KYC/status');
      final verification = response.data['verification'] as Map<String, dynamic>;

      if (!mounted) return;

      setState(() {
        _status = (verification['verification_status'] ?? 'unverified').toString();
        _selectedDocumentType =
            (verification['document_type'] ?? 'passport').toString();
        _rejectionReason = verification['rejection_reason']?.toString();
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      showCustomSnackBar(context, e.toString());
    }
  }

  Future<void> _pickImage(bool isSelfie) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['jpg', 'jpeg', 'png'],
      allowMultiple: false,
      withData: false,
    );

    if (result == null || result.files.isEmpty || !mounted) return;

    setState(() {
      if (isSelfie) {
        _selfieImage = result.files.first;
      } else {
        _documentImage = result.files.first;
      }
    });
  }

  Future<void> _submitVerification() async {
    if (_documentImage?.path == null || _selfieImage?.path == null) {
      showCustomSnackBar(
        context,
        'Please upload both your document photo and selfie.',
      );
      return;
    }

    try {
      setState(() => _isSubmitting = true);

      final formData = FormData.fromMap({
        'document_type': _selectedDocumentType,
        'document_image': await MultipartFile.fromFile(
          _documentImage!.path!,
          filename: _documentImage!.name,
        ),
        'selfie_image': await MultipartFile.fromFile(
          _selfieImage!.path!,
          filename: _selfieImage!.name,
        ),
      });

      final response = await getIt<DioClient>().dio.post(
        '/KYC/submit_verification',
        data: formData,
      );

      final verification = response.data['verification'] as Map<String, dynamic>;
      if (!mounted) return;

      setState(() {
        _status = (verification['verification_status'] ?? 'pending_verification')
            .toString();
        _rejectionReason = verification['rejection_reason']?.toString();
        _isSubmitting = false;
      });

      showCustomSnackBar(
        context,
        'Verification submitted. We will review your documents manually.',
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      showCustomSnackBar(context, e.toString());
    }
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'verified':
        return Colors.green;
      case 'pending_verification':
        return Colors.orange;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _statusLabel(String status) {
    switch (status) {
      case 'verified':
        return 'Verified';
      case 'pending_verification':
        return 'Pending review';
      case 'rejected':
        return 'Rejected';
      default:
        return 'Unverified';
    }
  }

  Widget _buildFileCard({
    required String title,
    required String subtitle,
    required PlatformFile? file,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: AppColors.border, width: 2),
          boxShadow: AppShadows.hardBlack(offset: 3),
        ),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(AppRadius.sm),
                border: Border.all(color: AppColors.border, width: 2),
              ),
              child: const Icon(
                Icons.upload_file_rounded,
                color: AppColors.foreground,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.textFieldTitle,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    file?.name ?? subtitle,
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _statusColor(_status);
    final canSubmit = _status != 'verified' && _status != 'pending_verification';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  border: Border.all(color: AppColors.border, width: 2),
                  boxShadow: AppShadows.card,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(AppRadius.sm),
                          border: Border.all(color: AppColors.border, width: 2),
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          size: 18,
                          color: AppColors.foreground,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Identity Verification',
                            style: AppTextStyles.header.copyWith(fontSize: 18),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Upload an ID and a selfie for review.',
                            style: AppTextStyles.caption,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: _isLoading
                  ? const Center(child: Basicloaderindicator())
                  : RefreshIndicator(
                      onRefresh: _loadVerificationStatus,
                      child: ListView(
                        padding: const EdgeInsets.all(20),
                        children: [
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: AppColors.card,
                              borderRadius:
                                  BorderRadius.circular(AppRadius.card),
                              border: Border.all(
                                color: AppColors.border,
                                width: 2,
                              ),
                              boxShadow: AppShadows.card,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: statusColor.withOpacity(0.14),
                                        borderRadius: BorderRadius.circular(
                                          AppRadius.sm,
                                        ),
                                        border: Border.all(
                                          color: AppColors.border,
                                          width: 2,
                                        ),
                                      ),
                                      child: Text(
                                        _statusLabel(_status),
                                        style: TextStyle(
                                          color: statusColor,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Upload one ID document and one selfie.',
                                  style: AppTextStyles.header.copyWith(
                                    fontSize: 22,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'You can still create paid links without verification. Verification is only required before withdrawals.',
                                  style: AppTextStyles.caption.copyWith(
                                    height: 1.5,
                                  ),
                                ),
                                if (_rejectionReason != null &&
                                    _rejectionReason!.isNotEmpty) ...[
                                  const SizedBox(height: 16),
                                  Container(
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                      color: AppColors.error.withOpacity(0.10),
                                      borderRadius: BorderRadius.circular(
                                        AppRadius.card,
                                      ),
                                      border: Border.all(
                                        color: AppColors.border,
                                        width: 2,
                                      ),
                                    ),
                                    child: Text(
                                      _rejectionReason!,
                                      style: AppTextStyles.caption.copyWith(
                                        color: AppColors.foreground,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: AppColors.card,
                              borderRadius:
                                  BorderRadius.circular(AppRadius.card),
                              border: Border.all(
                                color: AppColors.border,
                                width: 2,
                              ),
                              boxShadow: AppShadows.card,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Document Type',
                                  style: AppTextStyles.textFieldTitle,
                                ),
                                const SizedBox(height: 12),
                                DropdownButtonFormField<String>(
                                  value: _selectedDocumentType,
                                  items: _documentTypes,
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: AppColors.background,
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(
                                        AppRadius.input,
                                      ),
                                      borderSide: const BorderSide(
                                        color: AppColors.border,
                                        width: 2,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(
                                        AppRadius.input,
                                      ),
                                      borderSide: const BorderSide(
                                        color: AppColors.primary,
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                  onChanged: canSubmit
                                      ? (value) {
                                          if (value == null) return;
                                          setState(() =>
                                              _selectedDocumentType = value);
                                        }
                                      : null,
                                ),
                                const SizedBox(height: 18),
                                _buildFileCard(
                                  title: 'Identity document',
                                  subtitle:
                                      'Passport, ID card, or driving license',
                                  file: _documentImage,
                                  onTap:
                                      canSubmit ? () => _pickImage(false) : () {},
                                ),
                                const SizedBox(height: 14),
                                _buildFileCard(
                                  title: 'Selfie photo',
                                  subtitle: 'A clear photo of your face',
                                  file: _selfieImage,
                                  onTap:
                                      canSubmit ? () => _pickImage(true) : () {},
                                ),
                                const SizedBox(height: 22),
                                SizedBox(
                                  width: double.infinity,
                                  height: 54,
                                  child: ElevatedButton(
                                    onPressed: canSubmit && !_isSubmitting
                                        ? _submitVerification
                                        : null,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primary,
                                      foregroundColor: AppColors.foreground,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          AppRadius.button,
                                        ),
                                        side: const BorderSide(
                                          color: AppColors.border,
                                          width: 2,
                                        ),
                                      ),
                                    ),
                                    child: _isSubmitting
                                        ? const Basicloaderindicator()
                                        : Text(
                                            _status == 'rejected'
                                                ? 'Submit Again'
                                                : 'Submit Verification',
                                          ),
                                  ),
                                ),
                                if (!canSubmit) ...[
                                  const SizedBox(height: 12),
                                  Text(
                                    _status == 'verified'
                                        ? 'Your identity is already verified.'
                                        : 'Your submission is pending manual review.',
                                    style: AppTextStyles.caption,
                                  ),
                                ],
                              ],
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
}
