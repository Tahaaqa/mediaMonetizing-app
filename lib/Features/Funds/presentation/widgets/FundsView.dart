import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/CustomSnackBar.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/loader/BasicLoaderIndicator.dart';
import '../../../../core/utils/loader/ScreenLoaders.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../core/utils/theme/app_theme.dart';
import '../../domain/Entity/payoutEntity.dart';
import '../bloc/fundsDetailsBloc/bloc.dart';
import '../bloc/fundsDetailsBloc/event.dart';
import '../bloc/fundsDetailsBloc/states.dart';
import '../bloc/withdrawBloc/bloc.dart';
import '../bloc/withdrawBloc/events.dart';
import '../bloc/withdrawBloc/states.dart';
import 'BalanceWidget.dart';
import 'FundsLoader.dart';
import 'payoutCard.dart';

class FundsView extends StatefulWidget {
  const FundsView({super.key});

  @override
  State<FundsView> createState() => _FundsViewState();
}

class _FundsViewState extends State<FundsView>
    with SingleTickerProviderStateMixin {
  late List<Payout> payoutsList;
  late int currentAmount;
  String verificationStatus = 'unverified';
  bool canWithdrawFunds = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    payoutsList = [];
    currentAmount = 0;

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<FundsDetailsBloc, FundsStates>(
          listener: (context, state) {
            if (state is FundsSuccess) {
              setState(() {
                payoutsList = state.funds.payouts;
                currentAmount = state.funds.available;
                verificationStatus = state.funds.verificationStatus;
                canWithdrawFunds = state.funds.canWithdraw;
              });
            }
            if (state is FundsFailed) {
              showCustomSnackBar(context, state.message);
            }
          },
        ),
        BlocListener<WithdrawBloc, Withdrawtates>(
          listener: (context, state) {
            if (state is WithdrawFailed) {
              showCustomSnackBar(context, state.message);
            }
            if (state is WithdrawSuccess) {
              setState(() {
                payoutsList = [state.pyout, ...payoutsList];
                currentAmount = 0;
              });
            }
          },
        ),
      ],
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          bottom: false,
          child: RefreshIndicator(
            elevation: 0,
            color: AppColors.primary,
            backgroundColor: AppColors.card,
            onRefresh: () async {
              context.read<FundsDetailsBloc>().add(GetFundsDetailsEvent());
            },
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              slivers: [
                // Header Section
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
                      color: Colors.transparent,
                    ),
                    title: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "MY WALLET",
                            style: AppTextStyles.header.copyWith(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey,
                              letterSpacing: 3.0,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            "Earnings",
                            style: TextStyle(
                              fontFamily: 'Space Grotesk',
                              fontSize: 36,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF1A1A1A),
                              letterSpacing: -2.0,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    titlePadding: const EdgeInsets.fromLTRB(24, 16, 24, 10),
                  ),
                ),

                // Balance Card Section
                SliverToBoxAdapter(
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        child: BlocBuilder<FundsDetailsBloc, FundsStates>(
                          builder: (context, state) {
                            if (state is FundsSuccess) {
                              return BalanceWidget(
                                current: currentAmount,
                                pending: state.funds.pending,
                                currency: state.funds.curr,
                              );
                            }
                            return const Screenloaders();
                          },
                        ),
                      ),
                    ),
                  ),
                ),

                // Action Buttons Section
                SliverToBoxAdapter(
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 8,
                        ),
                        child: Column(
                          children: [
                            BlocBuilder<WithdrawBloc, Withdrawtates>(
                              builder: (context, state) {
                                final isWithdrawLoading = state is WithdrawLoading;
                                final canWithdraw = currentAmount > 0 && canWithdrawFunds;

                                return GestureDetector(
                                  onTap: canWithdraw && !isWithdrawLoading
                                      ? () {
                                          context.read<WithdrawBloc>().add(RequestWithdrawEvent());
                                        }
                                      : null,
                                  child: Stack(
                                    children: [
                                      // Button offset shadow
                                      if (canWithdraw)
                                        Positioned(
                                          top: 4,
                                          left: 4,
                                          right: 0,
                                          bottom: 0,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF1A1A1A),
                                              borderRadius: BorderRadius.circular(14),
                                            ),
                                          ),
                                        ),
                                      
                                      // Button foreground (ElevatedButton)
                                      Container(
                                        width: double.infinity,
                                        height: 56,
                                        margin: canWithdraw ? const EdgeInsets.only(bottom: 4, right: 4) : EdgeInsets.zero,
                                        child: Theme(
                                          data: Theme.of(context).copyWith(
                                            elevatedButtonTheme: ElevatedButtonThemeData(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: const Color(0xFFF472B6),
                                                foregroundColor: const Color(0xFF1A1A1A),
                                                elevation: 0,
                                                shadowColor: Colors.transparent,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(14),
                                                  side: const BorderSide(color: Color(0xFF1A1A1A), width: 2.5),
                                                ),
                                                padding: const EdgeInsets.symmetric(vertical: 18),
                                                textStyle: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                            ),
                                          ),
                                          child: ElevatedButton(
                                            onPressed: canWithdraw && !isWithdrawLoading
                                                ? () {
                                                    context.read<WithdrawBloc>().add(RequestWithdrawEvent());
                                                  }
                                                : null,
                                            style: ButtonStyle(
                                              backgroundColor: MaterialStateProperty.all(canWithdraw ? const Color(0xFFF472B6) : AppColors.muted),
                                              foregroundColor: MaterialStateProperty.all(const Color(0xFF1A1A1A)),
                                              overlayColor: MaterialStateProperty.all(Colors.black12),
                                              side: MaterialStateProperty.all(const BorderSide(color: Color(0xFF1A1A1A), width: 2.5)),
                                              shape: MaterialStateProperty.all(
                                                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                              ),
                                              elevation: MaterialStateProperty.all(0),
                                            ),
                                            child: isWithdrawLoading
                                                ? const SizedBox(
                                                    width: 20,
                                                    height: 20,
                                                    child: Basicloaderindicator(),
                                                  )
                                                : Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Icon(
                                                        Icons.arrow_upward_rounded,
                                                        size: 20,
                                                        color: canWithdraw ? const Color(0xFF1A1A1A) : AppColors.textMuted,
                                                      ),
                                                      const SizedBox(width: 8),
                                                      Text(
                                                        'Withdraw Funds',
                                                        style: TextStyle(
                                                          fontFamily: 'DM Sans',
                                                          fontSize: 16,
                                                          fontWeight: FontWeight.w800,
                                                          color: canWithdraw ? const Color(0xFF1A1A1A) : AppColors.textMuted,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),

                            if (!canWithdrawFunds)
                              Padding(
                                padding: const EdgeInsets.only(top: 12),
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: AppColors.warning.withOpacity(0.08),
                                    border: Border.all(color: AppColors.warning, width: 2),
                                    borderRadius: BorderRadius.circular(AppRadius.md),
                                  ),
                                  child: Text(
                                    "You must verify your identity before withdrawing funds.",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.foreground,
                                      height: 1.4,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Transactions Header
                SliverToBoxAdapter(
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Transactions",
                              style: TextStyle(
                                fontFamily: 'Space Grotesk',
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                color: Color(0xFF1A1A1A),
                                letterSpacing: -0.5,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: const Color(0xFF1A1A1A), width: 2),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0xFF1A1A1A),
                                    offset: Offset(2, 2),
                                  ),
                                ],
                              ),
                              child: Text(
                                "${payoutsList.length} sales",
                                style: const TextStyle(
                                  fontFamily: 'DM Sans',
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1A1A1A),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Transactions List
                BlocBuilder<FundsDetailsBloc, FundsStates>(
                  builder: (context, state) {
                    if (state is FundsLoading) {
                      return SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(40),
                          child: FundsLoader(),
                        ),
                      );
                    }

                    if (state is FundsFailed) {
                      return SliverToBoxAdapter(
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.all(40),
                            child: Text(
                              state.message,
                              style: AppTextStyles.errorText,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      );
                    }

                    if (state is FundsSuccess) {
                      if (payoutsList.isEmpty) {
                        return SliverToBoxAdapter(
                          child: SlideTransition(
                            position: _slideAnimation,
                            child: FadeTransition(
                              opacity: _fadeAnimation,
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 20,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 6, right: 6),
                                  child: Stack(
                                    children: [
                                      Positioned(
                                        top: 5,
                                        left: 5,
                                        right: 0,
                                        bottom: 0,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF1A1A1A),
                                            borderRadius: BorderRadius.circular(18),
                                          ),
                                        ),
                                      ),
                                    Container(
                                      width: double.infinity,
                                      margin: const EdgeInsets.only(bottom: 5, right: 5),
                                      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        border: Border.all(color: const Color(0xFF1A1A1A), width: 2.5),
                                        borderRadius: BorderRadius.circular(18),
                                      ),
                                      child: Column(
                                        children: [
                                          Stack(
                                            children: [
                                              Positioned(
                                                top: 3,
                                                left: 3,
                                                right: 0,
                                                bottom: 0,
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: const Color(0xFF1A1A1A),
                                                    borderRadius: BorderRadius.circular(12),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                width: 60,
                                                height: 60,
                                                margin: const EdgeInsets.only(bottom: 3, right: 3),
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFFF0EDE6),
                                                  border: Border.all(color: const Color(0xFF1A1A1A), width: 2.5),
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: const Icon(
                                                  Icons.credit_card_rounded,
                                                  size: 32,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 20),
                                          const Text(
                                            "No transactions yet",
                                            style: TextStyle(
                                              fontFamily: 'Space Grotesk',
                                              fontSize: 16,
                                              fontWeight: FontWeight.w800,
                                              color: Color(0xFF1A1A1A),
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          const Text(
                                            "Sales will show up here once you start earning",
                                            style: TextStyle(
                                              fontFamily: 'DM Sans',
                                              fontSize: 13,
                                              color: Color(0xFFAAAAAA),
                                              height: 1.6,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                          const SizedBox(height: 24),
                                          Stack(
                                            children: [
                                              Positioned(
                                                top: 2,
                                                left: 2,
                                                right: 0,
                                                bottom: 0,
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: const Color(0xFF1A1A1A),
                                                    borderRadius: BorderRadius.circular(8),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                                                margin: const EdgeInsets.only(bottom: 2, right: 2),
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFFF0EDE6),
                                                  border: Border.all(color: const Color(0xFF1A1A1A), width: 2),
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                child: const Text(
                                                  "Share your first link →",
                                                  style: TextStyle(
                                                    fontFamily: 'DM Sans',
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w700,
                                                    color: Color(0xFF1A1A1A),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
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

                      return SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          return SlideTransition(
                            position: Tween<Offset>(
                              begin: Offset(0, 0.1 * (index + 1)),
                              end: Offset.zero,
                            ).animate(
                              CurvedAnimation(
                                parent: _animationController,
                                curve: Interval(
                                  0.3 + (0.1 * index),
                                  1.0,
                                  curve: Curves.easeOut,
                                ),
                              ),
                            ),
                            child: FadeTransition(
                              opacity: Tween<double>(
                                begin: 0.0,
                                end: 1.0,
                              ).animate(
                                CurvedAnimation(
                                  parent: _animationController,
                                  curve: Interval(
                                    0.3 + (0.1 * index),
                                    1.0,
                                    curve: Curves.easeIn,
                                  ),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.fromLTRB(
                                  24,
                                  index == 0 ? 0 : 8,
                                  24,
                                  index == payoutsList.length - 1 ? 40 : 8,
                                ),
                                child: Stack(
                                  children: [
                                    Positioned(
                                      top: 3,
                                      left: 3,
                                      right: 0,
                                      bottom: 0,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF1A1A1A),
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(bottom: 3, right: 3),
                                      clipBehavior: Clip.antiAlias,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        border: Border.all(color: const Color(0xFF1A1A1A), width: 2),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: PayoutCard(
                                        payout: payoutsList[index],
                                        curr: state.funds.curr,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }, childCount: payoutsList.length),
                      );
                    }

                    return const SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.all(40),
                          child: CircularProgressIndicator(),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
