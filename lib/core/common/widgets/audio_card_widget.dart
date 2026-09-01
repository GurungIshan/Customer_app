import 'package:flutter/material.dart';
import 'package:mero_din_app/core/utils/audio_player.dart';
import 'package:mero_din_app/core/common/widgets/generic_selection_card.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';

Widget audioCardWidget(BuildContext context, String dataUrl) {
  return genericSelectionCard(
    title: "Recording",
    child: GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Play Recording'),
            content: AudioPlayerScreen(url: "${ApiConstants.baseUrl}$dataUrl"),
          ),
        );
      },
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.blue.shade50,
        ),
        child: Center(
          child: Image.asset("assets/logos/sound.png", height: 120),
        ),
      ),
    ),
  );
}
