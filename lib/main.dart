
import 'package:flutter/material.dart';
import 'package:test_components/Drop_Box_Testing/upload_img.dart';

void main() {
 runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return   MaterialApp(home:UploadPhotoScreen());
  }
}


