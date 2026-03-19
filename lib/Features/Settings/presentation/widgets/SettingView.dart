import 'package:easy_url_launcher/easy_url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_custom_tabs/flutter_custom_tabs.dart' as custom_tabs;
import 'package:flutter_skeleton_ui/flutter_skeleton_ui.dart';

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
      final response = await getIt<DioClient>().dio.post(
        '/stripe-setup/account-link',
      );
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
      // Sync the latest Stripe account status into our database
      // before re-fetching settings. This bypasses webhook latency.
      try {
        await getIt<DioClient>().dio.post('/stripe-setup/sync-status');
      } catch (_) {
        // Non-critical — settings fetch below will still show whatever's in DB
        debugPrint('Stripe sync-status call failed (non-critical)');
      }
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
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              slivers: [
                SliverAppBar(
                  expandedHeight: 140,
                  collapsedHeight: 100,
                  floating: true,
                  pinned: false,
                  snap: false,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      color: AppColors.background,
                    ),
                    title: _buildHeader(),
                    titlePadding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.all(20.0),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _buildStripeAccountSection(),
                      const SizedBox(height: 28),

                      // Bank Account Section
                      _buildBankAccountSection(),
                      const SizedBox(height: 28),

                      // Legal Section
                      _buildLegalSection(),
                      const SizedBox(height: 28),

                      // Support Section
                      _buildSupportSection(),
                      const SizedBox(height: 32),

                      // Action Buttons
                      _buildActionButtons(),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Account Settings",
          style: AppTextStyles.header.copyWith(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            color: const Color(0xFF1A1A1A),
            letterSpacing: -1.0,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Manage your account preferences and security settings",
          style: AppTextStyles.bodySmall.copyWith(
            fontSize: 13, 
            height: 1.4,
            color: Colors.grey,
          ),
          overflow: TextOverflow.ellipsis,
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
              child:
                  state is SettingsSuccess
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
              child:
                  state is SettingsSuccess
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
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.1),
            border: Border.all(color: AppColors.border, width: 2),
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          child: Icon(
            isSetupRequired
                ? Icons.pending_actions_rounded
                : Icons.verified_rounded,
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
          isSetupRequired
              ? "Setup required to receive payments"
              : "Active and verified",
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
              builder:
                  (context) => Banksetupscreen(country: state.settings.country),
            ),
          );
        },
      ),
    );
  }

  Color _stripeStatusColor(bool chargesEnabled, bool payoutsEnabled) {
    if (chargesEnabled && payoutsEnabled) return Colors.green;
    if (chargesEnabled) return Colors.orange;
    return Colors.redAccent;
  }

  String _stripeStatusSubtitle(
    bool chargesEnabled,
    bool payoutsEnabled,
    bool hasAccount,
  ) {
    if (!hasAccount) {
      return "Create your Stripe account to start receiving payments.";
    }
    if (chargesEnabled && payoutsEnabled) {
      return "Stripe is ready. You can receive payments and withdraw funds.";
    }
    if (chargesEnabled) {
      return "Stripe is active, but payout information is still being verified.";
    }
    return "Action required in Stripe to enable payments and payouts.";
  }

  String _stripeStatusLabel(bool chargesEnabled, bool payoutsEnabled) {
    if (chargesEnabled && payoutsEnabled) return "Verified";
    if (chargesEnabled) return "Payouts Pending";
    return "Action Needed";
  }

  IconData _stripeStatusIcon(bool chargesEnabled, bool payoutsEnabled) {
    if (chargesEnabled && payoutsEnabled) return Icons.verified_rounded;
    return Icons.pending_actions_rounded;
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

  Widget _buildStripeAccountCard(SettingsSuccess state) {
    final hasAccount = (state.settings.stripeAccountId ?? '').isNotEmpty;
    final needsOnboarding = state.settings.stripeOnboardingRequired;
    final chargesEnabled = state.settings.chargesEnabled;
    final payoutsEnabled = state.settings.payoutsEnabled;
    final statusColor = _stripeStatusColor(chargesEnabled, payoutsEnabled);
    final subtitle = _stripeStatusSubtitle(
      chargesEnabled,
      payoutsEnabled,
      hasAccount,
    );
    final statusLabel = _stripeStatusLabel(chargesEnabled, payoutsEnabled);
    final icon = _stripeStatusIcon(chargesEnabled, payoutsEnabled);
    final ctaLabel =
        hasAccount ? "Complete setup in Stripe" : "Create Stripe account";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
          isThreeLine: true,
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
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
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
              child:
                  _launchingStripe
                      ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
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
        child: Icon(
          Icons.arrow_forward_ios_rounded,
          color: AppColors.textMuted,
          size: 14,
        ),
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
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _primaryColor.withOpacity(0.1),
                border: Border.all(color: AppColors.border, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(
                Icons.support_agent_outlined,
                color: _primaryColor,
                size: 20,
              ),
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
              style: AppTextStyles.bodySmall.copyWith(fontSize: 14),
            ),
            trailing: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.muted,
                border: Border.all(color: AppColors.border, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                color: AppColors.textMuted,
                size: 14,
              ),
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
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 14,
            ),
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.muted,
                border: Border.all(color: AppColors.border, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(
                Icons.logout_rounded,
                color: AppColors.foreground,
                size: 20,
              ),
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
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 14,
            ),
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                border: Border.all(color: AppColors.error, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(
                Icons.delete_outline_rounded,
                color: Colors.red,
                size: 20,
              ),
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
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.card,
              border: Border.all(color: AppColors.border, width: 2),
              borderRadius: AppRadius.cardRadius,
              boxShadow: AppShadows.card,
            ),
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.foreground.withOpacity(0.08),
                    border: Border.all(color: AppColors.border, width: 2),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: const Icon(
                    Icons.logout_rounded,
                    size: 28,
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Sign Out',
                  style: AppTextStyles.blackRegularText.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Are you sure you want to sign out?',
                  style: AppTextStyles.blackRegularText.copyWith(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: Custombutton(
                        height: 50,
                        color: AppColors.muted,
                        child: Text(
                          'Cancel',
                          style: AppTextStyles.blackRegularText.copyWith(
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Custombutton(
                        height: 50,
                        color: AppColors.primary,
                        child: Text(
                          'Sign Out',
                          style: AppTextStyles.blackRegularText.copyWith(
                            color: AppColors.textOnPrimary,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        onPressed: () async {
                          await FCMHandler.dispose();
                          await getIt<SharedPrefrenceServices>()
                              .clearSharedPref();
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
            ),
          ),
        );
      },
    );
  }

  void _showDeleteAccountConfirmation() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.card,
              border: Border.all(color: AppColors.error, width: 2),
              borderRadius: AppRadius.cardRadius,
              boxShadow: [
                BoxShadow(
                  color: AppColors.error.withOpacity(0.3),
                  offset: const Offset(4, 4),
                  blurRadius: 0,
                ),
              ],
            ),
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.error.withOpacity(0.1),
                    border: Border.all(color: AppColors.error, width: 2),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: const Icon(
                    Icons.delete_outline_rounded,
                    size: 28,
                    color: AppColors.error,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Delete Account',
                  style: AppTextStyles.blackRegularText.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.error,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'This action cannot be undone. All your data will be permanently deleted.',
                  style: AppTextStyles.blackRegularText.copyWith(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: Custombutton(
                        height: 50,
                        color: AppColors.muted,
                        child: Text(
                          'Cancel',
                          style: AppTextStyles.blackRegularText.copyWith(
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Custombutton(
                        height: 50,
                        color: AppColors.error,
                        child: Text(
                          'Delete',
                          style: AppTextStyles.blackRegularText.copyWith(
                            color: AppColors.textOnDark,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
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
                                  padding: const EdgeInsets.all(24),
                                  decoration: BoxDecoration(
                                    color: AppColors.card,
                                    border: Border.all(
                                      color: AppColors.border,
                                      width: 2,
                                    ),
                                    borderRadius: AppRadius.cardRadius,
                                    boxShadow: AppShadows.card,
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                              AppColors.error,
                                            ),
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        'Deleting your account...',
                                        style: AppTextStyles.blackRegularText
                                            .copyWith(
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.textPrimary,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );

                          await context
                              .read<DeleteAccountCubit>()
                              .deleteAccount();
                          if (mounted) {
                            Navigator.of(context).pop(); // Close loading dialog
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
