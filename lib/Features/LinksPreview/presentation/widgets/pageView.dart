import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/CustomSnackBar.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/loader/ScreenLoaders.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../domain/entity/LinkEntity.dart';
import '../bloc/LinksBloc.dart';
import '../bloc/LinksEvents.dart';
import '../bloc/LinksStates.dart';
import 'LinkCardWidget.dart';
import 'loaderLinks.dart';
import '../../../../core/utils/theme/app_theme.dart';

class LinksPrevView extends StatefulWidget {
  const LinksPrevView({super.key});

  @override
  State<LinksPrevView> createState() => _LinksPrevViewState();
}

class _LinksPrevViewState extends State<LinksPrevView> {
  final ValueNotifier<bool> _refreshNotifier = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    return BlocConsumer<LinksBloc, LinksState>(
      listener: (context, state) {
        if (state is LinksFailed) {
          showCustomSnackBar(context, state.message);
        }
      },
      builder: (context, state) {
        return ValueListenableBuilder<bool>(
          valueListenable: _refreshNotifier,
          builder: (context, _, __) {
            return Scaffold(
              backgroundColor: AppColors.background,
              body: SafeArea(
                child: RefreshIndicator(
                  color: AppColors.primary,
                  backgroundColor: AppColors.card,
                  onRefresh: () async {
                    context.read<LinksBloc>().add(LinkLoadEvent());
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(
                        parent: BouncingScrollPhysics()),
                    child: Column(
                      children: [
                        const SizedBox(height: 32),

                        _buildHeader(state, isSmallScreen),

                        const SizedBox(height: 20),

                        if (state is LinksLoading)
                          Padding(
                            padding: const EdgeInsets.only(top: 150),
                            child: Screenloaders(),
                          )
                        else if (state is LinksLoaded)
                          _buildContent(state)
                        else
                          _buildEmptyState(),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildHeader(LinksState state, bool isSmallScreen) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: state is LinksLoading ? 0 : 1,
                  child: Text(
                    "Your Links",
                    style: AppTextStyles.header.copyWith(
                      fontSize: isSmallScreen ? 28 : 32,
                      fontWeight: FontWeight.w800,
                      color: AppColors.foreground,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
                if (state is LinksLoaded && state.links.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      "${state.links.length} active content link${state.links.length != 1 ? 's' : ''}",
                      style: AppTextStyles.bodySmall.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          if (state is LinksLoaded && state.links.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.accentBlue.withOpacity(0.1),
                border: Border.all(color: AppColors.border, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: const Icon(
                Icons.link_rounded,
                color: AppColors.foreground,
                size: 24,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildContent(LinksLoaded state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          ...state.links.map((link) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Linkcardwidget(link: link),
            );
          }).toList(),

          const SizedBox(height: 24),

          Text(
            "All your created links are displayed here",
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 48),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.only(top: 120),
      child: Column(
        children: [
          Container(
            width: 130,
            height: 130,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.12),
              border: Border.all(color: AppColors.border, width: 2),
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            child: Icon(Icons.link_off_rounded,
                size: 55, color: AppColors.foreground.withOpacity(0.5)),
          ),
          const SizedBox(height: 20),

          Text(
            "No links created yet",
            style: AppTextStyles.headlineMedium.copyWith(
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            "Create your first link to get started",
            style: AppTextStyles.bodySmall,
          ),
        ],
      ),
    );
  }
}