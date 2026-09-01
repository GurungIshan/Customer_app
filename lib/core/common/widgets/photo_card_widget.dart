import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/core/common/widgets/generic_selection_card.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/utils/image_viewer.dart';

Widget photoCardWidget(BuildContext context, String? photoLoc) {
  final imageUrl = "${ApiConstants.baseUrl}${photoLoc ?? ''}";

  return genericSelectionCard(
    title: "Photo",
    child: GestureDetector(
      onTap: photoLoc == null
          ? null
          : () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ImageViewPage(imageUrl: imageUrl),
                ),
              );
            },
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.blue.shade50,
        ),
        child: Center(
          child: CachedNetworkImage(
            imageUrl: imageUrl,
            fit: BoxFit.cover,
            placeholder: (context, url) =>
                const CircularProgressIndicator(),
            errorWidget: (context, url, error) => const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.photo, size: 40),
                Text("No Image Found"),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
