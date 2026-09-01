import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:image_picker/image_picker.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/features/taskmanager/data/models/add_subtask_model.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/task_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/task_info_entity.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_bloc.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_event.dart'
    show
        CreateTaskInfoEvent,
        TaskInfoEvent,
        UploadFileEvent,
        UpdateTaskInfoEvent;
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_state.dart';

class AddSubTaskSheet extends StatefulWidget {
  final TaskEntity task;
  final TaskInfoEntity? existingSubTask;
  final bool isEdit;
  const AddSubTaskSheet({
    super.key,
    required this.task,
    this.existingSubTask,
    this.isEdit = false,
  });
  @override
  State<AddSubTaskSheet> createState() => _AddSubTaskSheetState();
}

class _AddSubTaskSheetState extends State<AddSubTaskSheet> {
  final _titleController = TextEditingController();

  final _scrollController = ScrollController();
  final _focusNode = FocusNode();

  late final quill.QuillController _quillController;

  final ImagePicker _picker = ImagePicker();

  File? _selectedFile;

  int priority = 2;
  int workStage = 1;

  int? selectedTaskHeadId;
  List<int> selectedEmployees = [];

  String? uploadedFilePath;

  bool _isEditInitialized = false;

  @override
  void didPopNext() {
    context.read<TaskmanagerBloc>().add(
          TaskInfoEvent(widget.task.id),
        );
  }

  @override
  void initState() {
    super.initState();
    _quillController = quill.QuillController.basic();

    //   final bloc = context.read<TaskmanagerBloc>();

    // bloc.add(TaskInfoLoaded());

    if (widget.isEdit && widget.existingSubTask != null) {
      final data = widget.existingSubTask!;

      _titleController.text = data.title;
      priority = data.priority;
      workStage = data.workStage;
      selectedTaskHeadId = data.headId;
      selectedEmployees = data.involvedEmployees
          .split(',')
          .map((e) => int.tryParse(e) ?? 0)
          .toList();

      uploadedFilePath = data.fileUpload;
    }
  }

  void _initEdit(TaskInfoEntity data, List employees) {
    if (_isEditInitialized) return;

    _titleController.text = data.title;

    priority = data.priority;
    workStage = data.workStage;

    selectedTaskHeadId = data.headId;

    selectedEmployees = data.involvedEmployees
        .split(',')
        .map((e) => int.tryParse(e.trim()))
        .whereType<int>()
        .toList();

    uploadedFilePath = data.fileUpload;

    _isEditInitialized = true;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    _quillController.dispose();
    super.dispose();
  }

  Future<File?> _pickFile() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);

    if (picked == null) return null;

    return File(picked.path);
  }

  void _submit() {
    final bloc = context.read<TaskmanagerBloc>();

    if (_titleController.text.trim().isEmpty) return;

    final model = AddSubTaskModel(
      projectInfoId: widget.task.id,
      title: _titleController.text.trim(),
      headId: selectedTaskHeadId ?? widget.task.projectHeadId,
      involvedEmployees: selectedEmployees.isEmpty
          ? "${selectedTaskHeadId ?? widget.task.projectHeadId}"
          : selectedEmployees.join(","),
      priority: priority,
      workStage: workStage,
      remarks: jsonEncode(_quillController.document.toDelta().toJson()),
      fileUpload: uploadedFilePath ?? "",
    );

    if (widget.isEdit && widget.existingSubTask != null) {
      bloc.add(UpdateTaskInfoEvent(model, widget.existingSubTask!.id));
    } else {
      bloc.add(CreateTaskInfoEvent(model));
    }

    Navigator.pop(context);

    bloc.add(TaskInfoEvent(widget.task.id));
  }

  void _cancel() {
    final bloc = context.read<TaskmanagerBloc>();
    Navigator.pop(context);
    bloc.add(TaskInfoEvent(widget.task.id));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 20,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.78,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(widget.isEdit ? "Update Task" : "Create Task"),
              ),

              const SizedBox(height: 20),

              // ------------ TITLE ------------
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: "Title *",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              // ------------ PRIORITY ------------
              DropdownButtonFormField<int>(
                value: priority,
                decoration: const InputDecoration(
                  labelText: "Priority",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 1, child: Text("Low")),
                  DropdownMenuItem(value: 2, child: Text("Medium")),
                  DropdownMenuItem(value: 3, child: Text("High")),
                  DropdownMenuItem(value: 4, child: Text("Critical")),
                  DropdownMenuItem(value: 5, child: Text("Urgent")),
                ],
                onChanged: (val) => setState(() => priority = val ?? 2),
              ),

              const SizedBox(height: 12),

              // ------------ WORK STAGE ------------
              DropdownButtonFormField<int>(
                value: workStage,
                decoration: const InputDecoration(
                  labelText: "Work Stage",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 1, child: Text("Backlog")),
                  DropdownMenuItem(value: 2, child: Text("NotStarted")),
                  DropdownMenuItem(value: 3, child: Text("InProgress")),
                  DropdownMenuItem(value: 4, child: Text("Completed")),
                  DropdownMenuItem(value: 5, child: Text("OnHold")),
                ],
                onChanged: (val) => setState(() => workStage = val ?? 1),
              ),

              const SizedBox(height: 12),

              // ------------ TASK HEAD ------------
              BlocBuilder<TaskmanagerBloc, TaskManagerState>(
  builder: (context, state) {
    if (state is! TaskDataLoaded) {
      return const SizedBox();
    }

    final employees = state.employees;

    final isValidSelection = employees.any(
      (e) => e.employeeID == selectedTaskHeadId,
    );

    return DropdownButtonFormField<int>(
      value: isValidSelection
          ? selectedTaskHeadId
          : widget.task.projectHeadId,
      decoration: const InputDecoration(
        labelText: "Task Head",
        border: OutlineInputBorder(),
      ),
      items: employees.map((e) {
        return DropdownMenuItem<int>(
          value: e.employeeID,
          child: Text(e.fullName),
        );
      }).toList(),
      onChanged: (val) {
        setState(() {
          selectedTaskHeadId = val;
        });
      },
    );
  },
),
              const SizedBox(height: 12),

              // ------------ EMPLOYEES ------------
              BlocBuilder<TaskmanagerBloc, TaskManagerState>(
                builder: (context, state) {
                  if (state is TaskDataLoaded) {
                    if (widget.isEdit && widget.existingSubTask != null) {
                      _initEdit(widget.existingSubTask!, state.employees);
                    }
                  }

                  if (state is! TaskDataLoaded || state.employees.isEmpty) {
                    return const SizedBox();
                  }

                 return SizedBox(
  height: 180,
  child: ListView.builder(
    itemCount: state.employees.length,
    itemBuilder: (_, i) {
      final e = state.employees[i];

      final selected = selectedEmployees.contains(e.employeeID);

      return CheckboxListTile(
        value: selected,
        title: Text(e.fullName),
        onChanged: (val) {
          setState(() {
            if (val == true) {
              selectedEmployees.add(e.employeeID);
            } else {
              selectedEmployees.remove(e.employeeID);
            }

            selectedEmployees = selectedEmployees.toSet().toList();
          });
        },
      );
    },
  ),
);
                },
              ),

              const SizedBox(height: 12),

              // ------------ QUILL TOOLBAR ------------
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: quill.QuillSimpleToolbar(controller: _quillController),
              ),

              const SizedBox(height: 8),

              // ------------ QUILL EDITOR ------------
              Container(
                height: 140,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: quill.QuillEditor(
                  controller: _quillController,
                  focusNode: _focusNode,
                  scrollController: _scrollController,
                ),
              ),

              const SizedBox(height: 12),

              // ------------ FILE PICKER ------------
              BlocConsumer<TaskmanagerBloc, TaskManagerState>(
                listener: (context, state) {
                  if (state is FileUploadSuccess) {
                    setState(() {
                      uploadedFilePath = getFullUrl(state.basePath);
                      _selectedFile = null;
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Uploaded: ${state.basePath}")),
                    );
                  }

                  if (state is FileUploadError) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(state.message)));
                  }
                },
                builder: (context, state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.redAccent.withOpacity(0.4),
                          ),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.info_outline,
                              color: Colors.redAccent,
                              size: 18,
                            ),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                "Only images up to 2MB are allowed.",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.redAccent,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          ElevatedButton.icon(
                            onPressed: state is FileUploadLoading
                                ? null
                                : () async {
                                    final file = await _pickFile();

                                    if (file == null) return;

                                    final sizeInMB =
                                        await file.length() / (1024 * 1024);

                                    if (sizeInMB > 2) {
                                      if (!context.mounted) return;

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            "Please select image less than 2MB",
                                          ),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    setState(() {
                                      _selectedFile = file;
                                    });

                                    context.read<TaskmanagerBloc>().add(
                                          UploadFileEvent(file),
                                        );
                                  },
                            icon: const Icon(Icons.cloud_upload),
                            label: const Text("Upload File"),
                          ),
                          const SizedBox(width: 10),
                          if (state is FileUploadLoading)
                            const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // ------------ FILE DISPLAY ------------
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              _selectedFile != null
                                  ? "Uploading: ${_selectedFile!.path.split('/').last}"
                                  : (uploadedFilePath != null &&
                                          uploadedFilePath!.isNotEmpty)
                                      ? "Uploaded: ${uploadedFilePath!.split('/').last}"
                                      : "No file selected",
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 20),

              // ------------ ACTIONS ------------
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _cancel,
                      child: const Text("Cancel"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _submit,
                      child: Text(
                        widget.isEdit ? "Update Task" : "Create Task",
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

String getFullUrl(String? path) {
  if (path == null || path.isEmpty) return "";

  if (path.startsWith("http")) return path;

  return "${ApiConstants.taskbaseUrl}$path";
}
