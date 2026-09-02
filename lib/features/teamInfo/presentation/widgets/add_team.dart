import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/theme/app_theme.dart';
import 'package:mero_din_app/features/teamInfo/domain/entities/team_info_entities.dart';

void addTeamInfoBottomSheet(
  BuildContext context,
  TeamInfoEntity? teamInfo,
  Function(String name, String code, String image) onSubmit,
) {
  final formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController(
    text: teamInfo?.teamInfoName ?? "",
  );
  final TextEditingController codeController = TextEditingController(
    text: teamInfo?.teamInfoCode ?? "",
  );
  final TextEditingController photoController = TextEditingController(
    text: teamInfo?.teamInfoimage ?? "",
  );
  final gradientColors = Theme.of(context).extension<AppGradientColors>()!;
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => FocusScope.of(context).unfocus(),
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 20,
                      offset: Offset(0, -4),
                    ),
                  ],
                ),
          
              ),
            ),
          );
        },
      );
    },
  );
}

class UploadImageTile extends StatelessWidget {
  final String? url;
  final VoidCallback onUpload;

  const UploadImageTile({super.key, required this.url, required this.onUpload});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onUpload,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.grey.shade400,
            style: BorderStyle.solid,
          ),
          color: Colors.grey.shade100,
        ),
        child: Row(
          children: [
            // Image preview section
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: 70,
                height: 70,
                color: Colors.grey.shade300,
                child: url == null || url!.isEmpty
                    ? const Icon(Icons.image, size: 40, color: Colors.grey)
                    : CachedNetworkImage(
                        imageUrl: "$url",
                        fit: BoxFit.cover,
                        placeholder: (c, u) => const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        errorWidget: (c, u, e) =>
                            const Icon(Icons.broken_image, color: Colors.red),
                      ),
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Team Image",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Tap to upload or change",
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
            ),

            const Icon(Icons.upload, color: Colors.green, size: 26),
          ],
        ),
      ),
    );
  }
}
