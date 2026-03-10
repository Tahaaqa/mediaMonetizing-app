import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/CustomSnackBar.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/loader/BasicLoaderIndicator.dart';
import '../../../../core/utils/loader/ScreenLoaders.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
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
        backgroundColor: Colors.white,
        body: SafeArea(
          bottom: false,
          child: RefreshIndicator(
            elevation: 0,
            color: AppColors.mainBlue,
            backgroundColor: Colors.transparent,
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
                  expandedHeight: 120,
                  collapsedHeight: 80,
                  floating: true,
                  pinned: false,
                  snap: false,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.grey.withOpacity(0.05),
                            width: 1,
                          ),
                        ),
                      ),
                    ),
                    title: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "My Wallet",
                            style: AppTextStyles.header.copyWith(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: AppColors.darkBlue,
                              letterSpacing: -0.5,
                            ),
                          ),
                          Text(
                            "Manage your earnings & transactions",
                            style: AppTextStyles.blackRegularText.copyWith(
                              fontSize: 10,
                              color: Colors.grey.shade600,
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
                          vertical: 16,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Withdraw Button
                              BlocBuilder<WithdrawBloc, Withdrawtates>(
                                builder: (context, state) {
                                  final isWithdrawLoading =
                                      state is WithdrawLoading;
                                  final canWithdraw =
                                      currentAmount > 0 && canWithdrawFunds;

                                  return SizedBox(
                                    width: double.infinity,
                                    height: 56,
                                    child: ElevatedButton(
                                      onPressed:
                                          canWithdraw && !isWithdrawLoading
                                              ? () {
                                                context
                                                    .read<WithdrawBloc>()
                                                    .add(
                                                      RequestWithdrawEvent(),
                                                    );
                                              }
                                              : null,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            canWithdraw
                                                ? AppColors.primary
                                                : Colors.grey.shade100,
                                        foregroundColor:
                                            canWithdraw
                                                ? Colors.white
                                                : Colors.grey.shade400,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                        elevation: 0,
                                        shadowColor: Colors.transparent,
                                      ),
                                      child:
                                          isWithdrawLoading
                                              ? SizedBox(
                                                width: 20,
                                                height: 20,
                                                child: Basicloaderindicator(),
                                              )
                                              : Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Icon(
                                                    Icons.arrow_upward_rounded,
                                                    size: 20,
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Text(
                                                    'Withdraw Funds',
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                    ),
                                  );
                                },
                              ),

                              const SizedBox(height: 12),

                              if (!canWithdrawFunds)
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.orange.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    "You must verify your identity before withdrawing funds.",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.orange.shade900,
                                      height: 1.4,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),

                              if (!canWithdrawFunds) const SizedBox(height: 12),

                              // Info Section
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.05),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.access_time_rounded,
                                      color: AppColors.primary,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        "Processed payouts typically arrive in your bank account in 3–5 business days.",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey.shade600,
                                          height: 1.4,
                                        ),
                                      ),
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
                            Text(
                              "Recent Transactions",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade800,
                                letterSpacing: -0.5,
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
                                padding: const EdgeInsets.all(40),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.05),
                                      blurRadius: 15,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Icon(
                                      Icons.payments_outlined,
                                      size: 64,
                                      color: Colors.grey.shade300,
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      "No transactions yet",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.grey.shade600,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      "Your transaction history will appear here once you start earning",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey.shade500,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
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
                                child: PayoutCard(
                                  payout: payoutsList[index],
                                  curr: state.funds.curr,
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
