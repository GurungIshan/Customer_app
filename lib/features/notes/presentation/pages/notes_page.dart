import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/core/utils/drawer.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/entities/current_team_info_entity.dart';
import 'package:mero_din_app/features/notes/domain/entities/notes_entity.dart';
import 'package:mero_din_app/features/notes/presentation/bloc/notes_bloc.dart';
import 'package:mero_din_app/features/notes/presentation/bloc/notes_event.dart';
import 'package:mero_din_app/features/notes/presentation/bloc/notes_state.dart';
import 'package:mero_din_app/features/notes/presentation/pages/add_notes_form.dart';
import 'package:mero_din_app/features/notes/presentation/widgets/custom_popup_notes_widget.dart';

@RoutePage()
class NotesPage extends StatefulWidget {
  const NotesPage({super.key, required this.currentTeamInfo});
  final CurrentTeamInfoEntity currentTeamInfo;

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  @override
  void initState() {
    super.initState();
    context.read<NotesBloc>().add(LoadNotes(widget.currentTeamInfo.teamInfoID));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notes"),
        elevation: 1,
        actions: [
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (_) => Material(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: BottomNotesForm(
                    teamInfoID: widget.currentTeamInfo.teamInfoID,
                  ),
                ),
              );
            },
            icon: Icon(Icons.add),
          ),
          SizedBox(width: 10),
        ],
      ),
      drawer: AppDrawer(currentTeamInfo: widget.currentTeamInfo),
      body: BlocConsumer<NotesBloc, NotesState>(
        builder: (context, state) {
          if (state is NotesLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is NotesLoaded) {
            final List<NotesEntity> notes = state.notes;

            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final NotesEntity notesEntity = notes[index];

                return GestureDetector(
                  onTap: () {
                    context.router.push(
                      NotesDetailRoute(notesEntity: notesEntity),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 45,
                          height: 45,
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.note, color: Colors.blue),
                        ),
                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                notesEntity.title,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                notesEntity.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade700,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 8),
                        CustomNotesPopMenu(
                          data: notesEntity,
                          teamInfoID: widget.currentTeamInfo.teamInfoID,
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          } else if (state is NotesError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox.shrink();
        },
        listener: (BuildContext context, NotesState state) {
          if (state is NotesDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Notes deleted successfully')),
            );
            context.read<NotesBloc>().add(
              LoadNotes(widget.currentTeamInfo.teamInfoID),
            );
          }
        },
      ),
    );
  }
}
