import 'package:file_picker/file_picker.dart';
import 'package:gallery_media_picker/gallery_media_picker.dart';

abstract class MediaEvent {
}

class MediaCreateAction extends MediaEvent {
  final List<PickedAssetModel> paths;
  final double price;
  MediaCreateAction({
    required this.paths,
    required  this.price
  });
}

class FileCreateAction extends MediaEvent {
  final List<PlatformFile> paths;
  final double price;
  FileCreateAction({
    required this.paths,
    required  this.price
  });
}

