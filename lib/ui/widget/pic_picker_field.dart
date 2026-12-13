import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class PicPickerField extends StatelessWidget {
  const PicPickerField({
    super.key,
    required this.onTapPickImage,
    this.pickedImage,
  });

  final VoidCallback onTapPickImage;
  final XFile? pickedImage;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTapPickImage,
      child: Container(
        height: 45,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          spacing: 10,
          children: [
            Container(
              height: 45,
              width: 90,
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  bottomLeft: Radius.circular(8),
                ),
              ),
              alignment: Alignment.center,
              child: Text('Photo', style: TextStyle(color: Colors.white)),
            ),
            Expanded(
              child: Text(
                pickedImage == null ? 'No Photo Selected' : pickedImage!.name,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
