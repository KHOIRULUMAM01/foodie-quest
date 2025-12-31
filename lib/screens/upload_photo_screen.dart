import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../providers/photo_provider.dart';
import '../utils/image_helper.dart';

class UploadPhotoScreen extends StatefulWidget {
  const UploadPhotoScreen({super.key});

  @override
  State<UploadPhotoScreen> createState() => _UploadPhotoScreenState();
}

class _UploadPhotoScreenState extends State<UploadPhotoScreen> {
  File? _image;
  final TextEditingController _captionController = TextEditingController();

  Future<void> _pickImage() async {
    final file = await ImageHelper.pickImage(ImageSource.gallery);
    if (file != null) {
      setState(() {
        _image = file;
      });
    }
  }

  Future<void> _takePhoto() async {
    final file = await ImageHelper.pickImage(ImageSource.camera);
    if (file != null) {
      setState(() {
        _image = file;
      });
    }
  }

  Future<void> _upload(BuildContext context) async {
    if (_image == null || _captionController.text.trim().isEmpty) {
      return;
    }

    final success = await Provider.of<PhotoProvider>(
      context,
      listen: false,
    ).uploadPhoto(
      _image!,
      _captionController.text.trim(),
    );

    if (!mounted) return;

    if (success) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Upload successful')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Upload failed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Photo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: _image != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          _image!,
                          fit: BoxFit.cover,
                        ),
                      )
                    : const Center(
                        child: Icon(
                          Icons.add_a_photo,
                          size: 50,
                          color: Colors.black54,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  onPressed: _pickImage,
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Gallery'),
                ),
                TextButton.icon(
                  onPressed: _takePhoto,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Camera'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _captionController,
              decoration: const InputDecoration(
                labelText: 'Caption',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) {
                setState(() {});
              },
            ),
            const SizedBox(height: 20),
            Consumer<PhotoProvider>(
              builder: (context, provider, child) {
                if (provider.isUploading) {
                  return const CircularProgressIndicator();
                }
                return ElevatedButton(
                  onPressed: (_image != null &&
                          _captionController.text.trim().isNotEmpty)
                      ? () => _upload(context)
                      : null,
                  child: const Text('Upload'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
