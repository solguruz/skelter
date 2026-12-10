import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:skelter/i18n/app_localizations.dart';
import 'package:skelter/validators/validated_file_result.dart';

class FilePickerUtil {
  /// Picks and validates files based on extension, size, and custom logic.
  static Future<ValidatedFileResult> pickAndValidateFiles({
    required AppLocalizations localizations,
    required List<String> allowedExtensions,
    required int maxSizeInBytes,
    required int maxFiles,
    required bool allowMultiple,
    required Future<bool> Function(File file) isValidFile,
  }) async {
    try {
      final List<PlatformFile> pickedFiles;
      if (allowMultiple) {
        pickedFiles = await FilePicker.pickFiles(
          type: FileType.custom,
          allowedExtensions: allowedExtensions,
        );
      } else {
        final pickedFile = await FilePicker.pickFile(
          type: FileType.custom,
          allowedExtensions: allowedExtensions,
        );
        pickedFiles = [?pickedFile];
      }

      if (pickedFiles.isEmpty) {
        return const ValidatedFileResult(validFiles: []);
      }

      final files = <File>[];
      final tempCopies = <File>[];

      Future<ValidatedFileResult> reject(String error) async {
        await _deleteAll(tempCopies);
        return ValidatedFileResult(validFiles: [], error: error);
      }

      for (final pickedFile in pickedFiles) {
        // Check the size before copying, so oversized files are never copied.
        final fileSize = await pickedFile.length();

        if (fileSize == 0) return await reject(localizations.file_empty_error);

        if (fileSize != null && fileSize > maxSizeInBytes) {
          return await reject(localizations.file_too_large_error);
        }

        final file = await _toLocalFile(pickedFile);
        if (pickedFile.path == null) tempCopies.add(file);

        if (fileSize == null) {
          final copiedSize = await file.length();
          if (copiedSize == 0) {
            return await reject(localizations.file_empty_error);
          }
          if (copiedSize > maxSizeInBytes) {
            return await reject(localizations.file_too_large_error);
          }
        }

        if (!await isValidFile(file)) {
          return await reject(localizations.unsupported_file_format_error);
        }

        files.add(file);
      }

      final validFiles = files.take(maxFiles).toList();
      await _deleteAll(tempCopies.where((file) => !validFiles.contains(file)));
      return ValidatedFileResult(validFiles: validFiles);
    } catch (_) {
      return ValidatedFileResult(
        validFiles: [],
        error: localizations.pick_file_error,
      );
    }
  }

  /// Returns a [File] on local disk for [pickedFile].
  ///
  /// Since file_picker 12, a picked file may only be reachable through a
  /// non-file URI (e.g. Android `content://`), in which case [PlatformFile.path]
  /// is null. Such files are copied into the temporary directory.
  static Future<File> _toLocalFile(PlatformFile pickedFile) async {
    final path = pickedFile.path;
    if (path != null) return File(path);

    final tempDir = await getTemporaryDirectory();
    final localPath =
        '${tempDir.path}/'
        '${DateTime.now().microsecondsSinceEpoch}_${pickedFile.name}';
    await pickedFile.xFile.saveTo(localPath);
    return File(localPath);
  }

  /// Deletes temporary copies made by [_toLocalFile] that are not returned.
  static Future<void> _deleteAll(Iterable<File> files) async {
    for (final file in files) {
      try {
        if (file.existsSync()) await file.delete();
      } catch (_) {
        // Best effort: the OS clears the temporary directory eventually.
      }
    }
  }
}
