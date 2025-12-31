import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ImageHelper {
  static final ImagePicker _picker = ImagePicker();

  static Future<File?> pickImage(ImageSource source) async {
    try {
      // Tambahkan imageQuality: 50 agar ukuran foto tidak terlalu besar (biar upload cepat)
      final XFile? pickedFile =
          await _picker.pickImage(source: source, imageQuality: 50);

      if (pickedFile != null) {
        // PERBAIKAN: Kembalikan File, bukan null!
        return File(pickedFile.path);
      }
      return null;
    } catch (e) {
      print("Error picking image: $e");
      return null;
    }
  }
}
