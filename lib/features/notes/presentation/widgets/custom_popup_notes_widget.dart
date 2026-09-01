import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/common/widgets/confirm_delete_widget.dart';
import 'package:mero_din_app/features/notes/domain/entities/notes_entity.dart';
import 'package:mero_din_app/features/notes/presentation/bloc/notes_bloc.dart';
import 'package:mero_din_app/features/notes/presentation/bloc/notes_event.dart';
import 'package:mero_din_app/features/notes/presentation/pages/add_notes_form.dart';

class CustomNotesPopMenu extends StatelessWidget {
  const CustomNotesPopMenu({
    super.key,
    required this.data,
    required this.teamInfoID,
  });
  final NotesEntity? data;
  final int teamInfoID;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert),
      onSelected: (value) async {
        if (value == 'edit') {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => Material(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: BottomNotesForm(data: data, teamInfoID: teamInfoID),
            ),
          );
        } else if (value == 'delete') {
          // context.read<EventBloc>().add(DeleteEvent(data.id));
          final bool? confirmDelete = await showDialog<bool>(
            context: context,
            builder: (context) => const ConfirmDeleteDialogCommon(),
          );

          if (confirmDelete == true) {
            if (!context.mounted) return;
            context.read<NotesBloc>().add(DeleteNotes(data!.id));
          }
        }
      },
      itemBuilder: (BuildContext context) => [
        PopupMenuItem(value: 'edit', child: Text('Edit')),
        PopupMenuItem(value: 'delete', child: Text('Delete')),
      ],
    );
  }
}
