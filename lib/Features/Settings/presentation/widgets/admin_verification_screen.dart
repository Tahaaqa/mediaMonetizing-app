import 'dart:async';

import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/network/Connectivity.dart';
import '../../../../core/network/DioSetup.dart';
import '../../../../core/utils/CustomSnackBar.dart';
import '../../../../core/utils/loader/BasicLoaderIndicator.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../serviceLocator.dart';
import '../../../../../../../../../core/utils/colors/appColors.dart';

class AdminVerificationScreen extends StatefulWidget {
  const AdminVerificationScreen({super.key});

  @override
  State<AdminVerificationScreen> createState() => _AdminVerificationScreenState();
}

class _AdminVerificationScreenState extends State<AdminVerificationScreen> {
  final List<_AdminVerificationRequest> _requests = [];
  final DateFormat _dateFormat = DateFormat('MMM d, yyyy � HH:mm');

  bool _isLoading = true;
  String? _errorMessage;
  String _statusFilter = 'pending_verification';
  String? _actingRequestId;

  final List<DropdownMenuItem<String>> _statusFilters = const [
    DropdownMenuItem(value: 'pending_verification', child: Text('Pending review')),
    DropdownMenuItem(value: 'verified', child: Text('Verified')),
    DropdownMenuItem(value: 'rejected', child: Text('Rejected')),
    DropdownMenuItem(value: 'all', child: Text('All statuses')),
  ];

  @override
  void initState() {
    super.initState();
    unawaited(_loadRequests());
  }

  Future<void> _loadRequests() async {
    try {
      if (!await isInternetAvailable()) {
        throw 'No internet connection';
      }

      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });

      final response = await getIt<DioClient>().dio.get(
        '/KYC/admin/requests',
        queryParameters: {
          'status': _statusFilter,
          'page': 1,
          'limit': 50,
        },
      );

      final rawItems = (response.data['items'] as List?) ?? [];
      final parsed = rawItems
          .map((item) => _AdminVerificationRequest.fromJson(item as Map<String, dynamic>))
          .toList();

      if (!mounted) return;

      setState(() {
        _requests
          ..clear()
          ..addAll(parsed);
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = e.toString();
      });
    }
  }

  Future<void> _reviewRequest(
    _AdminVerificationRequest request,
    String nextStatus, {
    String? reason,
  }) async {
    try {
      setState(() => _actingRequestId = request.id);

      final payload = {
        'status': nextStatus,
        if (reason != null && reason.trim().isNotEmpty) 'rejection_reason': reason.trim(),
      };

      await getIt<DioClient>().dio.patch('/KYC/admin/review/${request.id}', data: payload);

      if (!mounted) return;
      await _loadRequests();
      if (!mounted) return;

      setState(() => _actingRequestId = null);
      showCustomSnackBar(
        context,
        nextStatus == 'verified' ? 'User verified successfully.' : 'Verification rejected.',
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _actingRequestId = null);
      showCustomSnackBar(context, e.toString());
    }
  }

  Future<void> _promptReject(_AdminVerificationRequest request) async {
    final controller = TextEditingController();
    final reason = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 24,
            bottom: 20 + MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Reject submission',
                style: AppTextStyles.blueBoldTitle.copyWith(fontSize: 20),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                decoration: const InputDecoration(
                  labelText: 'Reason (visible to user)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => Navigator.of(context).pop(controller.text.trim()),
                  style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
                  icon: const Icon(Icons.block),
                  label: const Text('Reject request'),
                ),
              ),
            ],
          ),
        );
      },
    );

    if (reason == null || reason.isEmpty) return;
    await _reviewRequest(request, 'rejected', reason: reason);
  }

  String _documentLabel(String? type) {
    switch (type) {
      case 'passport':
        return 'Passport';
      case 'driving_license':
        return 'Driving license';
      case 'id':
        return 'National ID';
      default:
        return 'Unknown';
    }
  }

  Widget _buildStatusChip(String status) {
    Color color;
    String label;
    switch (status) {
      case 'verified':
        color = Colors.green;
        label = 'Verified';
        break;
      case 'pending_verification':
        color = Colors.orange;
        label = 'Pending';
        break;
      case 'rejected':
        color = Colors.redAccent;
        label = 'Rejected';
        break;
      default:
        color = Colors.grey;
        label = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 12),
      ),
    );
  }

  Widget _buildLinkRow(String label, String? value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: AppTextStyles.blackRegularText.copyWith(color: Colors.grey[600]),
            ),
          ),
          Expanded(
            child: value == null
                ? Text(
                    'Not provided',
                    style: AppTextStyles.blackRegularText.copyWith(color: Colors.grey[500]),
                  )
                : Row(
                    children: [
                      Expanded(
                        child: SelectableText(
                          value,
                          style: AppTextStyles.blackRegularText.copyWith(fontSize: 13),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.copy, size: 18),
                        tooltip: 'Copy URL',
                        onPressed: () async {
                          await FlutterClipboard.copy(value);
                          if (mounted) {
                            showCustomSnackBar(context, 'Copied to clipboard');
                          }
                        },
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildRequestCard(_AdminVerificationRequest request) {
    final canVerify = request.status != 'verified';
    final canReject = request.status != 'rejected';
    final isBusy = _actingRequestId == request.id;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.userEmail ?? 'Unknown email',
                      style: AppTextStyles.blueBoldTitle.copyWith(fontSize: 18),
                    ),
                    if (request.userFullName != null)
                      Text(
                        request.userFullName!,
                        style: AppTextStyles.blackRegularText.copyWith(color: Colors.grey[600]),
                      ),
                    if (request.userCountry != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          request.userCountry!,
                          style: AppTextStyles.blackRegularText.copyWith(color: Colors.grey[500], fontSize: 13),
                        ),
                      ),
                  ],
                ),
              ),
              _buildStatusChip(request.status),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: [
              _InfoChip(icon: Icons.badge_outlined, label: _documentLabel(request.documentType)),
              if (request.createdAt != null)
                _InfoChip(
                  icon: Icons.access_time,
                  label: 'Submitted ${_dateFormat.format(request.createdAt!)}',
                ),
              if (request.reviewedAt != null)
                _InfoChip(
                  icon: Icons.verified_outlined,
                  label: 'Reviewed ${_dateFormat.format(request.reviewedAt!)}',
                ),
            ],
          ),
          if (request.rejectionReason != null && request.rejectionReason!.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Rejection reason',
                    style: AppTextStyles.blackRegularText.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.red.shade700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    request.rejectionReason!,
                    style: AppTextStyles.blackRegularText.copyWith(color: Colors.red.shade700),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          _buildLinkRow('Document', request.documentImageUrl),
          _buildLinkRow('Selfie', request.selfieImageUrl),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: canReject && !isBusy ? () => _promptReject(request) : null,
                  icon: const Icon(Icons.block),
                  label: const Text('Reject'),
                  style: OutlinedButton.styleFrom(foregroundColor: Colors.redAccent),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: canVerify && !isBusy
                      ? () => _reviewRequest(request, 'verified')
                      : null,
                  icon: isBusy
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: Basicloaderindicator(),
                        )
                      : const Icon(Icons.verified_rounded),
                  label: Text(canVerify ? 'Mark verified' : 'Verified'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin � Identity reviews'),
      ),
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: _loadRequests,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Review user-submitted documents and approve or reject their KYC status.',
              style: AppTextStyles.blackRegularText.copyWith(color: Colors.grey[700]),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _statusFilter,
              items: _statusFilters,
              decoration: InputDecoration(
                labelText: 'Filter by status',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: (value) {
                if (value == null) return;
                setState(() => _statusFilter = value);
                unawaited(_loadRequests());
              },
            ),
            const SizedBox(height: 20),
            if (_isLoading)
              const Center(child: Basicloaderindicator())
            else if (_errorMessage != null)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Failed to load requests', style: AppTextStyles.blueBoldTitle.copyWith(color: Colors.red)),
                    const SizedBox(height: 6),
                    Text(_errorMessage!, style: AppTextStyles.blackRegularText),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: _loadRequests,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Try again'),
                    ),
                  ],
                ),
              )
            else if (_requests.isEmpty)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Icon(Icons.inbox_rounded, size: 48, color: Colors.grey[400]),
                    const SizedBox(height: 12),
                    Text(
                      'No requests found for this filter.',
                      style: AppTextStyles.blackRegularText.copyWith(color: Colors.grey[600]),
                    ),
                  ],
                ),
              )
            else
              ...List.generate(
                _requests.length,
                (index) => Padding(
                  padding: EdgeInsets.only(bottom: index == _requests.length - 1 ? 0 : 16),
                  child: _buildRequestCard(_requests[index]),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _AdminVerificationRequest {
  const _AdminVerificationRequest({
    required this.id,
    required this.status,
    this.userEmail,
    this.userFullName,
    this.userCountry,
    this.documentType,
    this.documentImageUrl,
    this.selfieImageUrl,
    this.createdAt,
    this.reviewedAt,
    this.rejectionReason,
  });

  factory _AdminVerificationRequest.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>?;
    final verification = json['verification'] as Map<String, dynamic>? ?? {};

    DateTime? _parseDate(dynamic value) {
      if (value == null) return null;
      try {
        return DateTime.parse(value.toString()).toLocal();
      } catch (_) {
        return null;
      }
    }

    final firstName = user?["first_name"]?.toString();
    final lastName = user?["last_name"]?.toString();
    String? fullName;
    if ((firstName?.isNotEmpty ?? false) || (lastName?.isNotEmpty ?? false)) {
      fullName = [firstName, lastName]
          .where((part) => part != null && part.trim().isNotEmpty)
          .map((part) => part!.trim())
          .join(' ');
    }

    return _AdminVerificationRequest(
      id: (json['id'] ?? json['_id']).toString(),
      status: verification['verification_status']?.toString() ?? 'pending_verification',
      userEmail: user?['email']?.toString(),
      userCountry: user?['country']?.toString(),
      userFullName: fullName,
      documentType: verification['document_type']?.toString(),
      documentImageUrl: verification['document_image_url']?.toString(),
      selfieImageUrl: verification['selfie_image_url']?.toString(),
      createdAt: _parseDate(verification['created_at']),
      reviewedAt: _parseDate(verification['reviewed_at']),
      rejectionReason: verification['rejection_reason']?.toString(),
    );
  }

  final String id;
  final String status;
  final String? userEmail;
  final String? userFullName;
  final String? userCountry;
  final String? documentType;
  final String? documentImageUrl;
  final String? selfieImageUrl;
  final DateTime? createdAt;
  final DateTime? reviewedAt;
  final String? rejectionReason;
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTextStyles.blackRegularText.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
