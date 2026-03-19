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
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(
                        parent: BouncingScrollPhysics()),
                    slivers: [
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
                            color: AppColors.background,
                          ),
                          title: _buildHeader(state, isSmallScreen),
                          titlePadding: const EdgeInsets.fromLTRB(24, 16, 24, 10),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Column(
                          children: [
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
                    ],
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: state is LinksLoading ? 0 : 1,
                child: Text(
                  "My Links",
                  style: AppTextStyles.header.copyWith(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFF1A1A1A),
                    letterSpacing: -1.0,
                  ),
                ),
              ),
              if (state is LinksLoaded && state.links.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    "${state.links.length} active content link${state.links.length != 1 ? 's' : ''}",
                    style: AppTextStyles.bodySmall.copyWith(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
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