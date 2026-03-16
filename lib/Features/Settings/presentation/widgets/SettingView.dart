
import 'package:easy_url_launcher/easy_url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_custom_tabs/flutter_custom_tabs.dart' as custom_tabs;
import 'package:flutter_skeleton_ui/flutter_skeleton_ui.dart';
import 'package:material_dialogs/dialogs.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../../core/FCM/NotificationsInit.dart';
import '../../../../core/network/DioSetup.dart';
import '../../../../core/SharedPref/SharedPrefService.dart';
import '../../../../core/utils/CustomSnackBar.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/consts/Strings.dart';
import '../../../../core/utils/loader/BasicLoaderIndicator.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../core/utils/theme/app_theme.dart';
import '../../../../serviceLocator.dart';
import '../../../bankAccountSetup/presentation/screens/bankSetupScreen.dart';
import '../../../widgets/CustomButton.dart';
import 'admin_verification_screen.dart';
import 'verificationScreen.dart';
import '../bloc/SettingsBloc/bloc.dart';
import '../bloc/SettingsBloc/events.dart';
import '../bloc/SettingsBloc/state.dart';
import '../bloc/deleteAccCubit/deleteCubit.dart';
import '../bloc/deleteAccCubit/states.dart';

class SettingPageView extends StatefulWidget {
  const SettingPageView({super.key});

  @override
  State<SettingPageView> createState() => _SettingPageViewState();
}

class _SettingPageViewState extends State<SettingPageView> {
  final Color _primaryColor = AppColors.primary; // Updated to brand green
  final Color _cardColor = AppColors.card;
  final Color _textColor = AppColors.foreground;
  final Color _secondaryTextColor = AppColors.textSecondary;
  bool _launchingStripe = false;

  Future<void> _launchWithCustomTabs(String url) async {
    try {
      final theme = Theme.of(context);
      await custom_tabs.launchUrl(
        Uri.parse(url),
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
      debugPrint('Custom Tabs failed: $e');
    } catch (e) {
      debugPrint('Custom Tabs error: $e');
      rethrow;
    }
  }

  Future<void> _launchStripeOnboarding() async {
    if (_launchingStripe) return;
    setState(() {
      _launchingStripe = true;
    });

    try {
      final response =
          await getIt<DioClient>().dio.post('/stripe-setup/account-link');
      final data = response.data['data'];

      if (data != null && data['url'] != null) {
        await _launchWithCustomTabs(data['url']);
      } else if (data != null && data['alreadyOnboarded'] == true) {
        if (mounted) {
          showCustomSnackBar(
            context,
            'Stripe payouts are already enabled for this account.',
          );
        }
      } else {
        final message =
            response.data['message'] ??
            'Unable to open Stripe onboarding. Please try again.';
        if (mounted) {
          showCustomSnackBar(context, message);
        }
      }
    } catch (e) {
      if (mounted) {
        showCustomSnackBar(
          context,
          'Failed to contact Stripe. Please try again in a moment.',
        );
      }
    } finally {
      if (!mounted) return;
      setState(() {
        _launchingStripe = false;
      });
      context.read<SettingsBloc>().add(SettingsFetch());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DeleteAccountCubit, DeleteAccountState>(
      listener: (context, state) {
        if (state is DeleteAccountSuccess) {
          Navigator.pushReplacementNamed(context, '/login');
        }
        if (state is DeleteAccountFailure) {
          showCustomSnackBar(context, "Failed to delete account");
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: RefreshIndicator(
            color: _primaryColor,
            backgroundColor: _cardColor,
            onRefresh: () async {
              context.read<SettingsBloc>().add(SettingsFetch());
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    _buildHeader(),
                    const SizedBox(height: 28),

                    _buildStripeAccountSection(),
                    const SizedBox(height: 28),

                    // Bank Account Section
                    _buildBankAccountSection(),
                    const SizedBox(height: 28),

                _buildVerificationSection(),
                const SizedBox(height: 28),

                _buildAdminSection(),

                // Legal Section
                _buildLegalSection(),
                    const SizedBox(height: 28),

                    // Support Section
                    _buildSupportSection(),
                    const SizedBox(height: 32),

                    // Action Buttons
                    _buildActionButtons(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Account Settings",
          style: AppTextStyles.header.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: _textColor,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Manage your account preferences and security settings",
          style: AppTextStyles.bodySmall.copyWith(
            fontSize: 14,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildStripeAccountSection() {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(
                "Stripe payouts",
                style: AppTextStyles.blackRegularText.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: _textColor,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: _cardColor,
                border: Border.all(color: AppColors.border, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.card),
                boxShadow: AppShadows.hardBlack(offset: 3),
              ),
              child: state is SettingsSuccess
                  ? _buildStripeAccountCard(state)
                  : _buildSkeletonCard(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBankAccountSection() {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(
                "Payment Setup",
                style: AppTextStyles.blackRegularText.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: _textColor,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: _cardColor,
                border: Border.all(color: AppColors.border, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.card),
                boxShadow: AppShadows.hardBlack(offset: 3),
              ),
              child: state is SettingsSuccess
                  ? _buildBankAccountCard(state)
                  : _buildSkeletonCard(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBankAccountCard(SettingsSuccess state) {
    final isSetupRequired = state.settings.bankSetupRequired;
    final statusColor = isSetupRequired ? Colors.orange : _primaryColor;

    return Container(
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.1),
            border: Border.all(color: AppColors.border, width: 2),
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          child: Icon(
            isSetupRequired ? Icons.pending_actions_rounded : Icons.verified_rounded,
            color: statusColor,
            size: 24,
          ),
        ),
        title: Text(
          "Bank Account",
          style: AppTextStyles.blackRegularText.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: _textColor,
          ),
        ),
        subtitle: Text(
          isSetupRequired ? "Setup required to receive payments" : "Active and verified",
          style: AppTextStyles.blackRegularText.copyWith(
            color: statusColor,
            fontSize: 14,
          ),
        ),
        trailing: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.1),
            border: Border.all(color: AppColors.border, width: 2),
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          child: Icon(
            Icons.arrow_forward_ios_rounded,
            color: statusColor,
            size: 16,
          ),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Banksetupscreen(country: state.settings.country),
            ),
          );
        },
      ),
    );
  }

  Color _stripeStatusColor(String status, bool hasAccount) {
    if (!hasAccount) return Colors.orange;
    switch (status) {
      case 'verified':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      default:
        return Colors.redAccent;
    }
  }

  String _stripeStatusSubtitle(String status, bool hasAccount) {
    if (!hasAccount) {
      return "Create your Stripe Connect account to enable payouts.";
    }
    switch (status) {
      case 'verified':
        return "Stripe payouts are ready. You can receive transfers.";
      case 'pending':
        return "Stripe is reviewing your information. We'll notify you once it's done.";
      default:
        return "Action required in Stripe before payouts can be sent.";
    }
  }

  String _stripeStatusLabel(String status, bool hasAccount) {
    if (!hasAccount) return "Not started";
    switch (status) {
      case 'verified':
        return "Verified";
      case 'pending':
        return "Pending";
      default:
        return "Action needed";
    }
  }

  IconData _stripeStatusIcon(String status, bool hasAccount) {
    if (!hasAccount) return Icons.link_off_rounded;
    switch (status) {
      case 'verified':
        return Icons.verified_rounded;
      case 'pending':
        return Icons.pending_actions_rounded;
      default:
        return Icons.error_outline_rounded;
    }
  }

  Widget _buildLegalSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text(
            "Legal Documents",
            style: AppTextStyles.blackRegularText.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: _textColor,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: _cardColor,
            border: Border.all(color: AppColors.border, width: 2),
            borderRadius: BorderRadius.circular(AppRadius.card),
            boxShadow: AppShadows.hardBlack(offset: 3),
          ),
          child: Column(
            children: [
              _buildLegalTile(
                "Privacy Policy",
                Icons.lock_outline_rounded,
                "https://www.duckie.im/privacy-policies",
              ),
              Divider(height: 2, thickness: 2, color: AppColors.border),
              _buildLegalTile(
                "Terms of Service",
                Icons.description_outlined,
                "https://www.duckie.im/terms-of-use",
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAdminSection() {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, state) {
        if (state is! SettingsSuccess || !state.settings.isAdmin) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(
                "Admin Tools",
                style: AppTextStyles.blackRegularText.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: _textColor,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: _cardColor,
                border: Border.all(color: AppColors.border, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.card),
                boxShadow: AppShadows.hardBlack(offset: 3),
              ),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.purple.withOpacity(0.12),
                    border: Border.all(color: AppColors.border, width: 2),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: const Icon(Icons.verified_user, color: Colors.purple),
                ),
                title: Text(
                  "Identity reviews",
                  style: AppTextStyles.blackRegularText.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: _textColor,
                  ),
                ),
                subtitle: Text(
                  "Manually approve or reject KYC submissions.",
                  style: AppTextStyles.blackRegularText.copyWith(
                    color: _secondaryTextColor,
                    fontSize: 14,
                  ),
                ),
                trailing: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.purple.withOpacity(0.12),
                    border: Border.all(color: AppColors.border, width: 2),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.purple,
                    size: 16,
                  ),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AdminVerificationScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 28),
          ],
        );
      },
    );
  }

  Widget _buildStripeAccountCard(SettingsSuccess state) {
    final hasAccount = (state.settings.stripeAccountId ?? '').isNotEmpty;
    final needsOnboarding = state.settings.stripeOnboardingRequired;
    final stripeStatus = state.settings.stripeAccountStatus;
    final statusColor = _stripeStatusColor(stripeStatus, hasAccount);
    final subtitle = _stripeStatusSubtitle(stripeStatus, hasAccount);
    final statusLabel = _stripeStatusLabel(stripeStatus, hasAccount);
    final icon = _stripeStatusIcon(stripeStatus, hasAccount);
    final ctaLabel =
        hasAccount ? "Continue payout setup" : "Create Stripe account";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          leading: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.12),
              border: Border.all(color: AppColors.border, width: 2),
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Icon(icon, color: statusColor, size: 24),
          ),
          title: Text(
            "Stripe payouts",
            style: AppTextStyles.blackRegularText.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: _textColor,
            ),
          ),
          subtitle: Text(
            subtitle,
            style: AppTextStyles.blackRegularText.copyWith(
              color: statusColor,
              fontSize: 14,
            ),
          ),
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.12),
              border: Border.all(color: statusColor, width: 2),
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Text(
              statusLabel,
              style: TextStyle(
                color: statusColor,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
          onTap: needsOnboarding ? _launchStripeOnboarding : null,
        ),
        if (needsOnboarding)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Custombutton(
              height: 48,
              color: _launchingStripe ? Colors.grey.shade300 : _primaryColor,
              onPressed:
                  _launchingStripe ? () {} : () => _launchStripeOnboarding(),
              child: _launchingStripe
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Text(
                      ctaLabel,
                      style: AppTextStyles.blackRegularText.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ),
      ],
    );
  }

  Widget _buildVerificationSection() {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(
                "Identity Verification",
                style: AppTextStyles.blackRegularText.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: _textColor,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: _cardColor,
                border: Border.all(color: AppColors.border, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.card),
                boxShadow: AppShadows.hardBlack(offset: 3),
              ),
              child: state is SettingsSuccess
                  ? _buildVerificationCard(state)
                  : _buildSkeletonCard(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildVerificationCard(SettingsSuccess state) {
    final verificationStatus = state.settings.verificationStatus;
    final requiresAction = verificationStatus != 'verified';

    Color statusColor;
    String subtitle;
    IconData icon;

    switch (verificationStatus) {
      case 'verified':
        statusColor = Colors.green;
        subtitle = 'Verified. You can withdraw your funds.';
        icon = Icons.verified_user_rounded;
        break;
      case 'pending_verification':
        statusColor = Colors.orange;
        subtitle = 'Your documents are under manual review.';
        icon = Icons.pending_actions_rounded;
        break;
      case 'rejected':
        statusColor = Colors.red;
        subtitle = 'Your last submission was rejected. Please upload again.';
        icon = Icons.error_outline_rounded;
        break;
      default:
        statusColor = _primaryColor;
        subtitle = 'Required before withdrawing funds.';
        icon = Icons.badge_outlined;
    }

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      leading: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: statusColor.withOpacity(0.1),
          border: Border.all(color: AppColors.border, width: 2),
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Icon(icon, color: statusColor, size: 24),
      ),
      title: Text(
        "Identity Verification",
        style: AppTextStyles.blackRegularText.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: _textColor,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: AppTextStyles.blackRegularText.copyWith(
          color: statusColor,
          fontSize: 14,
        ),
      ),
      trailing: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: statusColor.withOpacity(0.1),
          border: Border.all(color: AppColors.border, width: 2),
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Icon(
          requiresAction ? Icons.arrow_forward_ios_rounded : Icons.check_rounded,
          color: statusColor,
          size: 16,
        ),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const VerificationScreen()),
        ).then((_) {
          context.read<SettingsBloc>().add(SettingsFetch());
        });
      },
    );
  }

  Widget _buildLegalTile(String title, IconData icon, String url) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: _primaryColor.withOpacity(0.1),
          border: Border.all(color: AppColors.border, width: 2),
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Icon(icon, color: _primaryColor, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: _textColor,
        ),
      ),
      trailing: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: AppColors.muted,
          border: Border.all(color: AppColors.border, width: 2),
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Icon(Icons.arrow_forward_ios_rounded, color: AppColors.textMuted, size: 14),
      ),
      onTap: () => _launchWithCustomTabs(url),
    );
  }

  Widget _buildSupportSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text(
            "Support",
            style: AppTextStyles.blackRegularText.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: _textColor,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: _cardColor,
            border: Border.all(color: AppColors.border, width: 2),
            borderRadius: BorderRadius.circular(AppRadius.card),
            boxShadow: AppShadows.hardBlack(offset: 3),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _primaryColor.withOpacity(0.1),
                border: Border.all(color: AppColors.border, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(Icons.support_agent_outlined, color: _primaryColor, size: 20),
            ),
            title: Text(
              "Contact Support",
              style: AppTextStyles.blackRegularText.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: _textColor,
              ),
            ),
            subtitle: Text(
              "Get help with your account",
              style: AppTextStyles.bodySmall.copyWith(
                fontSize: 14,
              ),
            ),
            trailing: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.muted,
                border: Border.all(color: AppColors.border, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(Icons.arrow_forward_ios_rounded, color: AppColors.textMuted, size: 14),
            ),
            onTap: () async {
              await EasyLauncher.email(
                email: Const_Strings.duckieEmail,
                subject: "Lumio Support Request",
                body: "Hello Lumio Team,\n\nI need assistance with:",
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        // Logout Button
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: _cardColor,
            border: Border.all(color: AppColors.border, width: 2),
            borderRadius: BorderRadius.circular(AppRadius.card),
            boxShadow: AppShadows.hardBlack(offset: 3),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.muted,
                border: Border.all(color: AppColors.border, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(Icons.logout_rounded, color: AppColors.foreground, size: 20),
            ),
            title: Text(
              "Sign Out",
              style: AppTextStyles.blackRegularText.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: _textColor,
              ),
            ),
            onTap: _showLogoutConfirmation,
          ),
        ),
        const SizedBox(height: 16),

        // Delete Account Button
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: _cardColor,
            border: Border.all(color: AppColors.error, width: 2),
            borderRadius: BorderRadius.circular(AppRadius.card),
            boxShadow: [
              BoxShadow(
                color: AppColors.error.withOpacity(0.15),
                blurRadius: 0,
                offset: const Offset(3, 3),
              ),
            ],
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                border: Border.all(color: AppColors.error, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(Icons.delete_outline_rounded, color: Colors.red, size: 20),
            ),
            title: Text(
              "Delete Account",
              style: AppTextStyles.blackRegularText.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.red,
              ),
            ),
            onTap: _showDeleteAccountConfirmation,
          ),
        ),
      ],
    );
  }

  Widget _buildSkeletonCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _cardColor,
        border: Border.all(color: AppColors.border, width: 2),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: SkeletonAvatar(
        style: SkeletonAvatarStyle(
          width: double.infinity,
          height: 60,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _showLogoutConfirmation() {
    Dialogs.materialDialog(
      msg: 'Are you sure you want to sign out?',
      title: "Sign Out",
      color: Colors.white,
      context: context,
      actions: [
        Row(
          children: [
            Expanded(
              child: Custombutton(
                height: 50,
                color: Colors.grey[300],
                child: Text('Cancel', style: AppTextStyles.blackRegularText.copyWith(color: Colors.grey[700],fontWeight: FontWeight.w600 , fontSize: 16 )),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Custombutton(
                height: 50,
                color: AppColors.primary,
                child: Text('Sign Out', style: AppTextStyles.blackRegularText.copyWith(color: Colors.black, fontWeight: FontWeight.w600  , fontSize: 16 )),
                onPressed: () async {
                  await FCMHandler.dispose();
                  await getIt<SharedPrefrenceServices>().clearSharedPref();
                  if (mounted) {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/login',
                          (Route<dynamic> route) => false,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _showDeleteAccountConfirmation() {
    Dialogs.materialDialog(
      msg: 'This action cannot be undone. All your data will be permanently deleted.',
      title: "Delete Account",
      titleStyle: TextStyle(color: Colors.red, fontWeight: FontWeight.w700),
      color: Colors.white,
      context: context,
      actions: [
        Row(
          children: [
            Expanded(
              child: Custombutton(
                height: 50,
                color: Colors.grey[300],
                child: Text('Cancel', style: AppTextStyles.blackRegularText.copyWith(color: Colors.grey[700], fontWeight: FontWeight.w600 , fontSize: 16)),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Custombutton(
                height: 50,
                color: Colors.red,
                child: Text('Delete', style: AppTextStyles.blackRegularText.copyWith(color: Colors.white, fontWeight: FontWeight.w600 , fontSize: 16)),
                onPressed: () async {
                  Navigator.of(context).pop();
                  // Show a loading dialog while processing
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (BuildContext context) {
                      return Dialog(
                        backgroundColor: Colors.transparent,
                        child: Container(
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Colors.red)),
                              SizedBox(height: 16),
                              Text('Deleting your account...', style: AppTextStyles.blackRegularText.copyWith(fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ),
                      );
                    },
                  );

                  await context.read<DeleteAccountCubit>().deleteAccount();
                  if (mounted) {
                    Navigator.of(context).pop(); // Close loading dialog
                  }
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
