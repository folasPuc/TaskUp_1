import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';

class UserImagePicker extends StatefulWidget {
  const UserImagePicker({super.key, required this.onPickImage});

  final void Function(Uint8List imageBytes, String fileName) onPickImage;

  @override
  State<UserImagePicker> createState() {
    return _UserImagePickerState();
  }
}

class _UserImagePickerState extends State<UserImagePicker> {
  Uint8List? imageSelected;

  void _pickImage() async {

    final pickedImage = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: true,
    );

    if (pickedImage == null) {
      return;
    }

    setState(() {
      imageSelected = pickedImage.files.first.bytes;
    });

    String fileName = pickedImage.files.first.name;

    widget.onPickImage(imageSelected!, fileName);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 50,
          foregroundImage: imageSelected != null
              ? MemoryImage(imageSelected!)
              : null
        ),

        TextButton.icon(
          onPressed: _pickImage,
          icon: Icon(Icons.camera),
          label: Text('Pick image'),
        ),
      ],
    );
  }
}
