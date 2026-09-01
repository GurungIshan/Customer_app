import 'package:flutter/material.dart';
import 'package:mero_din_app/core/utils/audio_recorder.dart';

void showAudioSourceSelector(BuildContext context) {
  showModalBottomSheet(
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                ElevatedButton(
                  onPressed: () {
                    showAudioRecorderPopup(context);
                  },
                  child: Text("Open Recorder"),
                ),

                ElevatedButton(onPressed: () {}, child: Text("Document")),
              ],
            ),
          );
        },
      );
    },
  );
}
