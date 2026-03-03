import 'dart:io';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';
import 'package:image/image.dart' as img;
import 'package:fintrack/src/constants/app_constants.dart';

class FileHelper {
  // Get application documents directory
  static Future<Directory> get appDocumentsDirectory async {
    return await getApplicationDocumentsDirectory();
  }

  // Get application support directory
  static Future<Directory> get appSupportDirectory async {
    return await getApplicationSupportDirectory();
  }

  // Get temporary directory
  static Future<Directory> get temporaryDirectory async {
    return await getTemporaryDirectory();
  }

  // Check if file exists
  static Future<bool> fileExists(String path) async {
    final file = File(path);
    return await file.exists();
  }

  // Check if directory exists
  static Future<bool> directoryExists(String path) async {
    final directory = Directory(path);
    return await directory.exists();
  }

  // Create directory if it doesn't exist
  static Future<Directory> createDirectory(String path) async {
    final directory = Directory(path);
    if (!await directory.exists()) {
      await directory.create(recursive: true);
    }
    return directory;
  }

  // Read file as string
  static Future<String> readFileAsString(String path) async {
    final file = File(path);
    return await file.readAsString();
  }

  // Read file as bytes
  static Future<Uint8List> readFileAsBytes(String path) async {
    final file = File(path);
    return await file.readAsBytes();
  }

  // Write string to file
  static Future<File> writeStringToFile(String path, String content) async {
    final file = File(path);
    return await file.writeAsString(content);
  }

  // Write bytes to file
  static Future<File> writeBytesToFile(String path, Uint8List bytes) async {
    final file = File(path);
    return await file.writeAsBytes(bytes);
  }

  // Delete file
  static Future<void> deleteFile(String path) async {
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }

  // Delete directory recursively
  static Future<void> deleteDirectory(String path) async {
    final directory = Directory(path);
    if (await directory.exists()) {
      await directory.delete(recursive: true);
    }
  }

  // Get file size
  static Future<int> getFileSize(String path) async {
    final file = File(path);
    if (await file.exists()) {
      return await file.length();
    }
    return 0;
  }

  // Get file extension
  static String getFileExtension(String path) {
    return path.split('.').last.toLowerCase();
  }

  // Get file name without extension
  static String getFileNameWithoutExtension(String path) {
    return path.split('/').last.split('.').first;
  }

  // Get file name with extension
  static String getFileName(String path) {
    return path.split('/').last;
  }

  // Check if file is an image
  static bool isImageFile(String path) {
    final extension = getFileExtension(path);
    return ['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp'].contains(extension);
  }

  // Check if file is a document
  static bool isDocumentFile(String path) {
    final extension = getFileExtension(path);
    return ['pdf', 'doc', 'docx', 'txt', 'rtf'].contains(extension);
  }

  // Check if file is a video
  static bool isVideoFile(String path) {
    final extension = getFileExtension(path);
    return ['mp4', 'avi', 'mov', 'wmv', 'flv', 'mkv'].contains(extension);
  }

  // Check if file is an audio file
  static bool isAudioFile(String path) {
    final extension = getFileExtension(path);
    return ['mp3', 'wav', 'aac', 'flac', 'ogg'].contains(extension);
  }

  // Validate file size
  static bool isValidFileSize(int fileSize) {
    return fileSize <= AppConstants.maxFileSize;
  }

  // Validate file type
  static bool isValidFileType(String path) {
    final extension = getFileExtension(path);
    final allowedTypes = ['jpg', 'jpeg', 'png', 'gif', 'pdf'];
    return allowedTypes.contains(extension);
  }

  // Compress image
  static Future<Uint8List?> compressImage(
      String imagePath, {
        int maxWidth = 1024,
        int maxHeight = 1024,
        int quality = 85,
      }) async {
    try {
      final imageData = await readFileAsBytes(imagePath);
      final image = img.decodeImage(imageData);

      if (image == null) return null;

      // Resize image if needed
      img.Image resizedImage = image;
      if (image.width > maxWidth || image.height > maxHeight) {
        resizedImage = img.copyResize(
          image,
          width: maxWidth,
          height: maxHeight,
          maintainAspect: true,
        );
      }

      // Encode as JPEG with quality
      final compressedData = img.encodeJpg(resizedImage, quality: quality);
      return Uint8List.fromList(compressedData);
    } catch (e) {
      return null;
    }
  }

  // Get file MIME type
  static String getFileMimeType(String path) {
    final extension = getFileExtension(path);
    switch (extension) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'gif':
        return 'image/gif';
      case 'pdf':
        return 'application/pdf';
      case 'txt':
        return 'text/plain';
      case 'mp3':
        return 'audio/mpeg';
      case 'mp4':
        return 'video/mp4';
      default:
        return 'application/octet-stream';
    }
  }

  // Copy file
  static Future<File> copyFile(String sourcePath, String destinationPath) async {
    final sourceFile = File(sourcePath);
    return await sourceFile.copy(destinationPath);
  }

  // Move file
  static Future<File> moveFile(String sourcePath, String destinationPath) async {
    final sourceFile = File(sourcePath);
    return await sourceFile.rename(destinationPath);
  }

  // List files in directory
  static Future<List<File>> listFiles(String directoryPath) async {
    final directory = Directory(directoryPath);
    if (await directory.exists()) {
      final files = await directory.list().toList();
      return files.whereType<File>().toList();
    }
    return [];
  }

  // List directories in directory
  static Future<List<Directory>> listDirectories(String directoryPath) async {
    final directory = Directory(directoryPath);
    if (await directory.exists()) {
      final entities = await directory.list().toList();
      return entities.whereType<Directory>().toList();
    }
    return [];
  }

  // Get file last modified time
  static Future<DateTime> getFileLastModified(String path) async {
    final file = File(path);
    final stat = await file.stat();
    return stat.modified;
  }

  // Calculate directory size
  static Future<int> getDirectorySize(String path) async {
    final directory = Directory(path);
    if (!await directory.exists()) return 0;

    var totalSize = 0;
    final files = await listFiles(path);

    for (final file in files) {
      totalSize += await file.length();
    }

    final subdirectories = await listDirectories(path);
    for (final subdir in subdirectories) {
      totalSize += await getDirectorySize(subdir.path);
    }

    return totalSize;
  }

  // Create backup file with timestamp
  static Future<String> createBackupFile(String originalPath) async {
    final originalFile = File(originalPath);
    if (!await originalFile.exists()) {
      throw Exception('Original file does not exist');
    }

    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final backupPath = '${originalPath}.backup_$timestamp';

    return (await copyFile(originalPath, backupPath)).path;
  }

  // Generate unique file name
  static String generateUniqueFileName(
      String originalName, {
        String suffix = '',
      }) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final random = DateTime.now().microsecondsSinceEpoch % 10000;
    final extension = originalName.split('.').last;
    final nameWithoutExtension = originalName.split('.').first;

    return '${nameWithoutExtension}_${suffix}_${timestamp}_$random.$extension';
  }

  // Sanitize file name
  static String sanitizeFileName(String fileName) {
    return fileName.replaceAll(RegExp(r'[^\w\s.-]'), '_');
  }


  static Future<bool> hasEnoughStorageSpace(int requiredSize) async {
    return true;
  }


  static Future<int> getDirectoryFreeSpace(String path) async {
    try {

      final directory = Directory(path);
      if (await directory.exists()) {

        return 1024 * 1024 * 100; // 100 MB as default
      }
      return 0;
    } catch (e) {
      return -1;
    }
  }
}