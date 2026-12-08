import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:test_components/Drop_Box_Testing/upload_photo.dart';

class UploadPhotoScreen extends StatefulWidget {
  const UploadPhotoScreen({super.key});

  @override
  State<UploadPhotoScreen> createState() => _UploadPhotoScreenState();
}

class _UploadPhotoScreenState extends State<UploadPhotoScreen> {
  final ImagePicker _picker = ImagePicker();
  final AdminDropboxUploader _uploader = AdminDropboxUploader();
  bool _isUploading = false;
  String _statusMessage = 'Select a photo to upload';

  String? _uploadedImageUrl;

  Future<void> _pickAndUpload() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (pickedFile == null) return;
    setState(() {
      _isUploading = true;
      _uploadedImageUrl = null;
      _statusMessage = 'Uploading photo to Dropbox...';
    });

    final fileName =
        '${DateTime.now().millisecondsSinceEpoch}_${pickedFile.name}';
        ////uploads is folder name created in drop box admin panel
    final dropboxPath = '/uploads/$fileName';

    final imageUrl = await _uploader.uploadPhotoAndGetDirectUrl(
      imageFile: File(pickedFile.path),
      dropboxPath: dropboxPath,
    );

    if (imageUrl == null) {
      if (!mounted) return;
      setState(() {
        _isUploading = false;
        _statusMessage = 'Upload or link generation failed.';
      });
      return;
    }

    // // Save the URL to Firebase (Cloud Firestore example)
    // await FirebaseFirestore.instance
    //     .collection('users')
    //     .doc(userId)
    //     .set({
    //   'photoUrl': imageUrl,
    //   'dropboxPath': dropboxPath,
    //   'updatedAt': FieldValue.serverTimestamp(),
    // }, SetOptions(merge: true));

    if (!mounted) return;

    setState(() {
      _isUploading = false;
      _uploadedImageUrl = imageUrl;
      _statusMessage = 'Photo uploaded & saved to Firebase!';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload to Dropbox')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(_statusMessage, textAlign: TextAlign.center),
              const SizedBox(height: 20),
              if (_uploadedImageUrl != null) ...[
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    _uploadedImageUrl!,
                    height: 220,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const SizedBox(
                        height: 220,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return const Text('Could not load uploaded image.');
                    },
                  ),
                ),
              ],
              ElevatedButton.icon(
                onPressed: _isUploading ? null : _pickAndUpload,
                icon: const Icon(Icons.cloud_upload),
                label: Text(
                  _isUploading ? 'Uploading...' : 'Choose & Upload Photo',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
