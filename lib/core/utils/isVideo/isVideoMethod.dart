bool isVideoMethod(String? mimeType) {
  if (mimeType == null || mimeType.isEmpty) return false;

  return mimeType.toLowerCase().startsWith('video/');
}