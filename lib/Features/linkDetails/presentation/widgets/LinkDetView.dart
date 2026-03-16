import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/CustomSnackBar.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/loader/ScreenLoaders.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../core/utils/theme/app_theme.dart';
import '../../../../serviceLocator.dart';
import '../bloc/ExpiryBloc/ExpiryBloc.dart';
import '../bloc/ExpiryBloc/events.dart';
import '../bloc/ExpiryBloc/states.dart';
import '../bloc/detailsBloc/detailBloc.dart';
import '../bloc/detailsBloc/events.dart';
import '../bloc/detailsBloc/states.dart';
import 'CustomCarousel.dart';
import 'CustomCarouselFiles.dart';
import 'DataContainer.dart';
import 'copyLinkURLwidget.dart';
import 'expireLink.dart';
import 'linkExpired.dart';

class LinkView extends StatefulWidget {
  final String id;

  const LinkView({
    super.key,
    required this.id,
  });

  @override
  State<LinkView> createState() => _LinkViewState();
}

class _LinkViewState extends State<LinkView> {
  bool _isLoading = false;

  void _showExpiryConfirmationDialog(BuildContext context, String linkId) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return _ExpiryConfirmationDialog(
          onConfirm: () {
            setState(() {
              _isLoading = true;
            });
            getIt<ExpireBloc>().add(expireLink(id: linkId));
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ExpireBloc, ExpiryState>(
          listener: (context, state) {
            if (state is expirySuccess) {
              setState(() {
                _isLoading = false;
              });
              Navigator.of(context).pop();
            }
            if (state is expiryFailed) {
              setState(() {
                _isLoading = false;
              });
              showCustomSnackBar(context, state.message);
            }
          },
        ),
      ],
      child: BlocBuilder<DetailsBloc, DetailsState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              minimum: EdgeInsets.zero,
              top: false,
              maintainBottomViewPadding: true,
              child: _buildBodyContent(context, state),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBodyContent(BuildContext context, DetailsState state) {
    if (state is DetailsLoading) {
      return _buildLoadingState();
    }

    if (state is DetailsFailed) {
      return _buildErrorState(context, state);
    }

    if (state is DetailsSuccess) {
      return _buildSuccessState(context, state);
    }

    return _buildInitialState(context);
  }

  Widget _buildLoadingState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildAppBar(),
        const Expanded(child: Screenloaders()),
        const SizedBox(),
      ],
    );
  }

  Widget _buildErrorState(BuildContext context, DetailsFailed state) {
    return Column(
      children: [
        _buildAppBar(),
        const SizedBox(height: 40),
        Center(
          child: Text(
            state.message,
            style: AppTextStyles.errorText.copyWith(fontSize: 30),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildSuccessState(BuildContext context, DetailsSuccess state) {
    return RefreshIndicator(
      elevation: 0,
      color: AppColors.mainBlue,
      backgroundColor: Colors.transparent,
      onRefresh: () async {
        context.read<DetailsBloc>().add(GetMediaDetails(id: widget.id));
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 35, 0, 80),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAppBar(),
              const SizedBox(height: 10),
              _buildMediaContent(state),
              const SizedBox(height: 15),
              DataContainer(
                sales: state.Details.sales,
                views: state.Details.views,
                price: state.Details.price,
              ),
              const SizedBox(height: 15),
              UrlCopy(url: state.Details.url),
              const SizedBox(height: 15),
              _buildExpirySection(state),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInitialState(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildAppBar(),
        const Screenloaders(),
        const SizedBox(),
      ],
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: AppColors.border, width: 2),
          boxShadow: AppShadows.card,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 18,
                  color: AppColors.darkBlue,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Link Details",
                    style: AppTextStyles.header.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkBlue,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "Performance, previews & controls",
                    style: AppTextStyles.caption.copyWith(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.circular(AppRadius.sm),
                border: Border.all(color: AppColors.border, width: 2),
              ),
              child: Text(
                "LIVE",
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.foreground,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMediaContent(DetailsSuccess state) {
    if (state.Details.dataType == "media") {
      return CustomCarousel(
        images: state.Details.content,
        path: state.Details.imagesPath!,
        price: "${(state.Details.price).toStringAsFixed(2)}\$",
        dateString: state.Details.createDate,
        isActive: state.Details.expiry,
      );
    } else {
      return CustomCarouselFiles(
        fileExtensions: state.Details.content,
        price: "${(state.Details.price).toStringAsFixed(2)}\$",
        dateString: state.Details.createDate,
        isActive: state.Details.expiry,
      );
    }
  }

  Widget _buildExpirySection(DetailsSuccess state) {
    if (state.Details.expiry) {
      return const ExpiredLinkWidget();
    }

    return Column(
      children: [
        ExpireLinkWidget(
          expireMethod: () => _showExpiryConfirmationDialog(
            context,
            state.Details.id,
          ),
          isLoading: _isLoading,
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}

class _ExpiryConfirmationDialog extends StatelessWidget {
  final VoidCallback onConfirm;

  const _ExpiryConfirmationDialog({required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Warning Icon
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.warning_rounded,
                  size: 32,
                  color: Colors.redAccent,
                ),
              ),
              const SizedBox(height: 20),
              // Title
              Text(
                "Confirm Link Expiration",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey[800],
                  letterSpacing: 0.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              // Message
              Text(
                "This link will be permanently disabled. Any earned funds will remain available for withdrawal.",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              // Expire Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: onConfirm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.lock_clock, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Disable Link',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // Cancel Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.grey[700],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Keep Active',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}