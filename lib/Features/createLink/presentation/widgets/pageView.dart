import 'package:clipboard/clipboard.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gallery_media_picker/gallery_media_picker.dart';
import 'package:intl/intl.dart';
import 'package:material_dialogs/dialogs.dart';
import 'package:material_dialogs/widgets/buttons/icon_button.dart';
import 'package:material_dialogs/widgets/buttons/icon_outline_button.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../../core/utils/CustomSnackBar.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/consts/allowedExtensionForFiles.dart';
import '../../../../core/utils/loader/BasicLoaderIndicator.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../core/utils/validators/priceValidator.dart';
import '../../../Settings/presentation/widgets/verificationScreen.dart';
import '../../../widgets/CustomButton.dart';
import '../../domain/entity/MediaCreatedEntity.dart';
import '../bloc/CreateMediaBloc.dart';
import '../bloc/events.dart';
import '../bloc/states.dart';
import '../widgets/CustomMediaPicker.dart';
import '../widgets/NumberTextField.dart';
import '../widgets/listViewMedia.dart';
import 'FileListView.dart';
import 'dart:async';

import 'ProcessingPanel.dart';
import 'SuccessCreationScreen.dart';

class CreateLinkPageView extends StatefulWidget {
  const CreateLinkPageView({super.key});

  @override
  State<CreateLinkPageView> createState() => _CreateLinkPageViewState();
}

class _CreateLinkPageViewState extends State<CreateLinkPageView> {
  List<PickedAssetModel> mediaList = [];
  List<PlatformFile> _selectedFiles = [];
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _controller = TextEditingController();
  String? _calculatedAmount = '0.00';
  String? _errorMessage;
  bool _isInvalid = false;
  final bool _showProcessingPanel = false;
  bool _isProcessingFiles = false;

  @override
  void initState() {
    super.initState();

    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    mediaList = [];
    _selectedFiles = [];
    super.dispose();
  }

  void _onTextChanged() {
    final inputText =
        _controller.text.isNotEmpty
            ? _controller.text.substring(1)
            : _controller.text;

    if (inputText.isEmpty) {
      setState(() {
        _calculatedAmount = '0.00';
        _isInvalid = false;
        _errorMessage = null;
      });
      return;
    }

    final number = double.tryParse(inputText.replaceAll(',', ''));
    if (inputText.isEmpty || inputText == "0.00") {
      setState(() {
        _isInvalid = false;
        _errorMessage = null;
        _controller.text = "";
      });
    } else if (number! < 5.00) {
      setState(() {
        _isInvalid = true;
        _errorMessage = 'Minimum Price to be set is 5.00\$';
      });
    } else {
      setState(() {
        _isInvalid = false;
        _errorMessage = null;
        final adjustedNumber = number * 0.90;
        _calculatedAmount = NumberFormat.currency(
          locale: 'en_US',
          symbol: '\$',
        ).format(adjustedNumber);
      });
    }
  }

  // Updated Media Picker Implementation
  Future<void> openImagePicker(BuildContext context) async {
    try {
      final status = await Permission.mediaLibrary.request();
      if (!status.isGranted) {
        showCustomSnackBar(
          context,
          'Storage permission is required to select media',
        );
        return;
      }

      // Clear previous selection when opening picker
      setState(() {
        mediaList = [];
      });

      List<PickedAssetModel> selectedAssets = [];

      await showModalBottomSheet<List<PickedAssetModel>>(
        context: context,
        isScrollControlled: true,
        isDismissible: true,
        clipBehavior: Clip.hardEdge,
        barrierColor: Colors.black.withOpacity(.5),
        showDragHandle: true,
        enableDrag: true,
        useSafeArea: true,
        backgroundColor: Colors.white,

        builder:
            (context) => StatefulBuilder(
              builder: (context, setModalState) {
                return SafeArea(
                  child: Scaffold(
                    appBar: AppBar(
                      backgroundColor: Colors.white,
                      leading: IconButton(
                        icon: const Icon(Icons.close, color: Colors.black87),
                        onPressed: () => Navigator.pop(context),
                      ),

                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context, selectedAssets);
                          },
                          child: Text(
                            'Done (${selectedAssets.length}/20)',
                            style: AppTextStyles.blackRegularText.copyWith(
                              fontSize: 14,
                              letterSpacing: .1,
                              color:
                                  selectedAssets.isNotEmpty
                                      ? Colors.black
                                      : Colors.black45,
                            ),
                          ),
                        ),
                      ],
                    ),
                    body: GalleryMediaPicker(
                      pathList: (List<PickedAssetModel> paths) {
                        setModalState(() {
                          selectedAssets = paths.take(20).toList();
                        });
                      },
                      mediaPickerParams: MediaPickerParamsModel(
                        maxPickImages: 20,
                        singlePick: false,
                        appBarColor: Colors.white,
                        gridViewPhysics: const BouncingScrollPhysics(),
                        selectedAlbumBgColor: Colors.white38,
                        selectedCheckBgColor: Colors.blue,
                        albumDropDownBgColor: Colors.black87,
                        albumSelectIconColor: Colors.black87,
                        albumSelectTextColor: Colors.black87,

                        // Other params...
                      ),
                    ),
                  ),
                );
              },
            ),
      ).then((confirmedAssets) {
        if (confirmedAssets != null && confirmedAssets.isNotEmpty && mounted) {
          setState(() {
            mediaList = confirmedAssets;
          });
        }
      });
    } catch (e, stackTrace) {
      debugPrint('Media picker error: $e\n$stackTrace');
      if (mounted) {
        showCustomSnackBar(context, 'Failed to pick media. Please try again');
      }
    }
  }

  Future<void> _pickFiles() async {
    try {
      final status = await Permission.storage.status;

      if (status.isDenied) {
        await Permission.storage.request();
      }

      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: extensions,
        allowMultiple: true,
        withData: false, // Don't load file contents immediately
        withReadStream: false, // Don't create read streams
      );

      if (result != null && result.files.isNotEmpty) {
        // Process files in batches
        final List<PlatformFile> validFiles = [];
        for (final file in result.files) {
          try {
            // Basic validation
            if (file.size > 50 * 1024 * 1024) {
              // 50MB limit
              debugPrint('File too large: ${file.name}');
              continue;
            }
            validFiles.add(file);
          } catch (e) {
            debugPrint('Error processing file ${file.name}: $e');
          }
        }

        if (validFiles.length > 20) {
          showCustomSnackBar(context, 'Maximum 10 files allowed');
          return;
        }

        if (mounted) {
          setState(() => _selectedFiles = validFiles);
        }
      }
    } catch (e, stackTrace) {
      debugPrint('File picker error: $e\n$stackTrace');
      if (mounted) {
        showCustomSnackBar(context, 'Failed to pick files. Please try again');
      }
    }
  }

  void openDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder:
          (context) => Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 20,
                  offset: const Offset(0, -6),
                ),
              ],
            ),
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Improved drag handle
                Container(
                  width: 48,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),

                const SizedBox(height: 24),

                // Title with decorative elements
                Stack(
                  alignment: Alignment.center,
                  children: [
                    // Decorative circles
                    Positioned(
                      left: 0,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: const Color(0xFF3B82F6).withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: const Color(0xFF3B82F6).withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    // Title
                    Text(
                      'Choose Content Type',
                      style: AppTextStyles.textFieldTitle.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Colors.black87,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Description
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    'Express yourself with different content types. Select the format that best suits your creative needs.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.caption.copyWith(
                      fontSize: 14,
                      color: Colors.grey[600],
                      height: 1.4,
                      letterSpacing: 0.1,
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // Buttons
                LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth < 600) {
                      return Column(
                        children: [
                          _buildMediaButton(context),
                          const SizedBox(height: 16),
                          _buildFileButton(context),
                        ],
                      );
                    } else {
                      return Row(
                        children: [
                          Expanded(child: _buildMediaButton(context)),
                          const SizedBox(width: 16),
                          Expanded(child: _buildFileButton(context)),
                        ],
                      );
                    }
                  },
                ),

                const SizedBox(height: 16),

                // Close button
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.grey[700],
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Close',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
    );
  }

  Widget _buildMediaButton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [const Color(0xFF3B82F6), const Color(0xFF1E40AF)],
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3B82F6).withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.of(context).pop();
            openImagePicker(context);
          },
          borderRadius: BorderRadius.circular(18),
          splashColor: Colors.white.withOpacity(0.2),
          highlightColor: Colors.white.withOpacity(0.1),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Visual Content',
                        style: AppTextStyles.blackRegularTitle.copyWith(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Photos & Videos',
                        style: AppTextStyles.blackRegularTitle.copyWith(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.95),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.photo_library_rounded,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFileButton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey[300]!, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.of(context).pop();
            _pickFiles();
          },
          borderRadius: BorderRadius.circular(18),
          splashColor: const Color(0xFF3B82F6).withOpacity(0.1),
          highlightColor: const Color(0xFF3B82F6).withOpacity(0.05),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Documents',
                        style: AppTextStyles.blackRegularTitle.copyWith(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Colors.grey[800],
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Files & Archives',
                        style: AppTextStyles.blackRegularTitle.copyWith(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3B82F6).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.folder_open_rounded,
                    color: const Color(0xFF3B82F6),
                    size: 26,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGenerateLinkButton({
    required bool isEnabled,
    required VoidCallback onPressed,
    required String text,
    bool isLoading = false,
  }) {
    final accentBlue = const Color(0xFF3B82F6);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isEnabled ? onPressed : null,
        borderRadius: BorderRadius.circular(25),
        child: Container(
          height: 60,
          width: MediaQuery.sizeOf(context).width - 80,
          decoration: BoxDecoration(
            gradient:
                isEnabled
                    ? LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [accentBlue, accentBlue.withValues(alpha: 0.8)],
                    )
                    : LinearGradient(
                      colors: [
                        Colors.grey.withValues(alpha: 0.3),
                        Colors.grey.withValues(alpha: 0.2),
                      ],
                    ),
            borderRadius: BorderRadius.circular(25),
            boxShadow:
                isEnabled
                    ? [
                      BoxShadow(
                        color: accentBlue.withValues(alpha: 0.4),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ]
                    : [],
          ),
          child: Center(
            child:
                isLoading
                    ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 3,
                      ),
                    )
                    : Text(
                      text,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: isEnabled ? Colors.white : Colors.grey.shade600,
                        letterSpacing: 0.5,
                      ),
                    ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MediaCreationBloc, MediaState>(
      listener: (context, state) {
        if (state is NeedKyc) {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => VerificationScreen()));
        }

        if (state is MediaLoading) {
          // To show the panel
          ProcessingPanel.show(
            context: context,
            isProcessingFiles: _isProcessingFiles,
            onCancel: null,
          );
        }
        if (state is MediaFailed) {
          ProcessingPanel.hide(context);
          showCustomSnackBar(context, state.message);
        }
        if (state is MediaCreated) {
          ProcessingPanel.hide(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => MediaCreatedSuccessScreen(state: state.state),
            ),
          );
          setState(() {
            _controller.text = "";
            mediaList = [];
            _selectedFiles = [];
            _errorMessage = null;
            _isInvalid = false;
          });
        }
      },

      child: SafeArea(
        minimum: EdgeInsets.zero,
        top: false,
        maintainBottomViewPadding: true,
        child: RefreshIndicator(
          elevation: 0,
          color: AppColors.mainBlue,
          backgroundColor: Colors.transparent,
          onRefresh: () async {
            _calculatedAmount = '0.00';
            _errorMessage = null;
          },
          child: SingleChildScrollView(
            clipBehavior: Clip.none,
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                //mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 55),

                  // Check if the media list is empty or null

                  // Check which list is filled and display the corresponding widget
                  mediaList.isEmpty
                      ? (_selectedFiles.isEmpty
                          ? MediaPickerButton(
                            openMediaPicker: () => openDialog(context),
                          )
                          : Center(
                            child: FileListView(
                              fileList: _selectedFiles,
                              onDelete: (index) {
                                setState(() {
                                  _selectedFiles.removeAt(index);
                                });
                              },
                              onAddMore: _pickFiles,
                            ),
                          ))
                      : Center(
                        child: MediaListView(
                          mediaList: mediaList,
                          onAddMore: () => openImagePicker(context),
                        ),
                      ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 20,
                      right: 20,
                      top: 0,
                      bottom: 0,
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        mediaList.isEmpty && _selectedFiles.isEmpty
                            ? Text(
                              "Select your files & media",
                              style: AppTextStyles.blackRegularTitle.copyWith(
                                fontSize: 20,
                                letterSpacing: 0,
                                fontWeight: FontWeight.w900,
                              ),
                              textAlign: TextAlign.center,
                            )
                            : SizedBox(),
                        const SizedBox(height: 5),
                        const Divider(),
                        mediaList.isEmpty && _selectedFiles.isEmpty
                            ? SizedBox(
                              height:
                                  MediaQuery.of(context).size.height -
                                  (MediaQuery.of(context).size.height *
                                      95 /
                                      100),
                            )
                            : SizedBox(
                              height:
                                  MediaQuery.of(context).size.height -
                                  (MediaQuery.of(context).size.height *
                                      99 /
                                      100),
                            ),
                        Text(
                          "Set your price",
                          style: AppTextStyles.blackRegularText.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            letterSpacing: 0,
                          ),
                        ),
                        SizedBox(height: 10),
                        NumberTextField(
                          controller: _controller,
                          validator: validateAmount,
                        ),

                        if (_isInvalid && _controller.text.isNotEmpty)
                          Messages(errorMessage: _errorMessage),

                        if (!_isInvalid &&
                            _calculatedAmount != '0.00' &&
                            _controller.text.isNotEmpty)
                          PercentMessage(message: _calculatedAmount),

                        const SizedBox(height: 20),

                        BlocBuilder<MediaCreationBloc, MediaState>(
                          builder: (context, state) {
                            if (state is KycChecking) {
                              return _buildGenerateLinkButton(
                                isEnabled: false,
                                onPressed: () {},
                                text: 'Checking...',
                                isLoading: true,
                              );
                            }

                            if (state is MediaFailed) {
                              return _buildGenerateLinkButton(
                                isEnabled: true,
                                onPressed: () {
                                  if (!_formKey.currentState!.validate()) {
                                    return;
                                  }
                                  if (mediaList.isNotEmpty &&
                                      _selectedFiles.isNotEmpty) {
                                    showCustomSnackBar(
                                      context,
                                      'Please select either media or files, not both.',
                                    );
                                    return;
                                  }
                                  if (mediaList.isNotEmpty) {
                                    if (mediaList.length > 20) {
                                      showCustomSnackBar(
                                        context,
                                        'Maximum Media selection is 20 items.',
                                      );
                                      return;
                                    }
                                    context.read<MediaCreationBloc>().add(
                                      MediaCreateAction(
                                        paths: mediaList,
                                        price: double.parse(
                                          _controller.text.substring(1),
                                        ),
                                      ),
                                    );
                                  } else if (_selectedFiles.isNotEmpty) {
                                    context.read<MediaCreationBloc>().add(
                                      FileCreateAction(
                                        paths: _selectedFiles,
                                        price: double.parse(
                                          _controller.text.substring(1),
                                        ),
                                      ),
                                    );
                                  } else {
                                    showCustomSnackBar(
                                      context,
                                      'Please select either media or files.',
                                    );
                                  }
                                },
                                text: 'Generate Link',
                              );
                            }
                            // Default text when no state is loading or error
                            if (!mediaList.isNotEmpty &&
                                !_selectedFiles.isNotEmpty) {
                              return _buildGenerateLinkButton(
                                isEnabled: false,
                                onPressed: () => openDialog(context),
                                text: 'Generate Link',
                              );
                            } else {
                              return _buildGenerateLinkButton(
                                isEnabled: true,
                                onPressed: () {
                                  if (!_formKey.currentState!.validate()) {
                                    return;
                                  }
                                  if (mediaList.isNotEmpty &&
                                      _selectedFiles.isNotEmpty) {
                                    showCustomSnackBar(
                                      context,
                                      'Please select either media or files, not both.',
                                    );
                                    return;
                                  }
                                  setState(() {
                                    _isProcessingFiles =
                                        _selectedFiles.isNotEmpty;
                                  });
                                  if (mediaList.isNotEmpty) {
                                    if (mediaList.length > 20) {
                                      showCustomSnackBar(
                                        context,
                                        'Media selection must be maximum of 20 items',
                                      );
                                      return;
                                    }
                                    context.read<MediaCreationBloc>().add(
                                      MediaCreateAction(
                                        paths: mediaList,
                                        price: double.parse(
                                          _controller.text.substring(1),
                                        ),
                                      ),
                                    );
                                  } else if (_selectedFiles.isNotEmpty) {
                                    context.read<MediaCreationBloc>().add(
                                      FileCreateAction(
                                        paths: _selectedFiles,
                                        price: double.parse(
                                          _controller.text.substring(1),
                                        ),
                                      ),
                                    );
                                  } else {
                                    showCustomSnackBar(
                                      context,
                                      'Please select either media or files.',
                                    );
                                  }
                                },
                                text: 'Generate Link',
                              );
                            }
                          },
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
}

class Messages extends StatelessWidget {
  final String? errorMessage;
  final bool isError;
  const Messages({this.errorMessage, this.isError = true, super.key});

  @override
  Widget build(BuildContext context) {
    if (errorMessage == null || errorMessage!.isEmpty) {
      return const SizedBox.shrink();
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: Container(
        margin: const EdgeInsets.only(top: 8),
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.info_outline,
              size: 18,
              color: isError ? Colors.red : Colors.blue,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                errorMessage!,
                style: TextStyle(
                  color: isError ? Colors.red[800] : Colors.blue[800],
                  fontSize: 13.5,
                  height: 1.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PercentMessage extends StatelessWidget {
  final String? message;
  const PercentMessage({this.message, super.key});

  @override
  Widget build(BuildContext context) {
    if (message == null || message!.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.attach_money_rounded, size: 20, color: Colors.black87),
            const SizedBox(width: 10),
            Flexible(
              child: RichText(
                text: TextSpan(
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 13.5,
                    height: 1.3,
                  ),
                  children: [
                    TextSpan(
                      text: "You receive: ",
                      style: TextStyle(
                        fontSize: 14,
                        letterSpacing: .3,
                        color: Colors.black87,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(
                      text: message,
                      style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                        fontSize: 16,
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
