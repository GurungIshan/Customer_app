import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:image_picker/image_picker.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';

import 'package:mero_din_app/features/taskmanager/domain/entities/create_subtask_entity.dart';
// import 'package:mero_din_app/features/taskmanager/domain/entities/task_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/employee_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/task_entity.dart';

import 'package:mero_din_app/features/taskmanager/domain/entities/task_info_entity.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_bloc.dart';
// import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_bloc.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_state.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_event.dart';

class CreateSubTaskSheet extends StatefulWidget {
  final TaskEntity task;

  final int taskInfoId;
  final TaskInfoEntity? existingSubTask;
  final bool isEdit;

  const CreateSubTaskSheet({
    super.key,
    required this.task,
    required this.taskInfoId,
    this.existingSubTask,
    this.isEdit = false,
  });

  @override
  State<CreateSubTaskSheet> createState() => _CreateSubTaskSheetState();
}

class _CreateSubTaskSheetState extends State<CreateSubTaskSheet> {
  final _titleController = TextEditingController();
  final _remarksController = TextEditingController();

  final ImagePicker _picker = ImagePicker();

  File? _selectedFile;

  late quill.QuillController _quillController;
  final FocusNode _focusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();

  List<Employee> _employees = [];

  int? selectedTaskHeadId;
  List<int> selectedEmployees = [];

  int selectedPriorityId = 2;
  int selectedStageId = 1;

  String? uploadedFilePath;

  bool _isEditInitialized = false;

  @override
  void initState() {
    super.initState();
    _quillController = quill.QuillController.basic();

    if (widget.isEdit && widget.existingSubTask != null) {
      final data = widget.existingSubTask!;

      _titleController.text = data.title;
      selectedPriorityId = data.priority;
      selectedStageId = data.workStage;
      uploadedFilePath = data.fileUpload;

      try {
        final json = jsonDecode(data.remarks);
        _quillController = quill.QuillController(
          document: quill.Document.fromJson(json),
          selection: const TextSelection.collapsed(offset: 0),
        );
      } catch (_) {}
    }
  }

  // ---------------- FILE PICK ----------------
  Future<File?> _pickFile() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);

    if (picked == null) return null;

    return File(picked.path);
  }

  // ---------------- SUBMIT ----------------
  void _submit() {
    if (_titleController.text.trim().isEmpty) return;

    final model = CreateSubTaskEntity(
      id: widget.isEdit ? widget.existingSubTask?.id : null, // 👈 IMPORTANT
      taskInfoId: widget.taskInfoId,
      title: _titleController.text.trim(),
      headId: selectedTaskHeadId ?? widget.task.projectHeadId,
      involvedEmployees: selectedEmployees.isEmpty
          ? (selectedTaskHeadId ?? widget.task.projectHeadId).toString()
          : selectedEmployees.join(","),
      workPriority: selectedPriorityId,
      workStage: selectedStageId,
      remarks: jsonEncode(_quillController.document.toDelta().toJson()),
      fileUpload: uploadedFilePath,
    );

    final bloc = context.read<TaskmanagerBloc>();

    bloc.add(SaveSubTaskEvent(model));

    Navigator.pop(context, true);
  }

  void _initEditData() {
    if (!widget.isEdit || widget.existingSubTask == null) return;
    if (_isEditInitialized) return;

    final data = widget.existingSubTask!;

    _titleController.text = data.title;

    selectedPriorityId = data.priority;
    selectedStageId = data.workStage;
    selectedTaskHeadId = data.headId;

    selectedEmployees = data.involvedEmployees
        .split(',')
        .map((e) => int.tryParse(e.trim()))
        .whereType<int>()
        .toList();

    try {
      final json = jsonDecode(data.remarks);
      _quillController = quill.QuillController(
        document: quill.Document.fromJson(json),
        selection: const TextSelection.collapsed(offset: 0),
      );
    } catch (_) {}

    uploadedFilePath = data.fileUpload;

    _isEditInitialized = true;
  }

  // ---------------- DISPOSE ----------------
  @override
  void dispose() {
    _titleController.dispose();
    _remarksController.dispose();
    _focusNode.dispose();
    _scrollController.dispose();
    _quillController.dispose();
    super.dispose();
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    return BlocListener<TaskmanagerBloc, TaskManagerState>(
      listener: (context, state) {
        if (state is TaskDataLoaded) {
          setState(() {
            _employees = state.employees;
          });

          _initEditData();
        }

        if (state is FileUploadSuccess) {
          setState(() {
            uploadedFilePath = state.basePath;
            _selectedFile = null;
          });
        }
      },
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 20,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.85,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.isEdit ? "Update Sub Task" : "Create Sub Task",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                // ---------------- TITLE ----------------
                TextField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: "Title",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 12),

                // ---------------- PRIORITY ----------------
                DropdownButtonFormField<int>(
                  value: selectedPriorityId,
                  items: const [
                    DropdownMenuItem(value: 1, child: Text("Low")),
                    DropdownMenuItem(value: 2, child: Text("Medium")),
                    DropdownMenuItem(value: 3, child: Text("High")),
                    DropdownMenuItem(value: 4, child: Text("Critical")),
                    DropdownMenuItem(value: 5, child: Text("Urgent")),
                  ],
                  onChanged: (v) => setState(() => selectedPriorityId = v ?? 2),
                  decoration: const InputDecoration(
                    labelText: "Priority",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 12),

                // ---------------- STAGE ----------------
                DropdownButtonFormField<int>(
                  value: selectedStageId,
                  items: const [
                    DropdownMenuItem(value: 1, child: Text("Backlog")),
                    DropdownMenuItem(value: 2, child: Text("Not Started")),
                    DropdownMenuItem(value: 3, child: Text("In Progress")),
                    DropdownMenuItem(value: 4, child: Text("Completed")),
                    DropdownMenuItem(value: 5, child: Text("On Hold")),
                  ],
                  onChanged: (v) => setState(() => selectedStageId = v ?? 1),
                  decoration: const InputDecoration(
                    labelText: "Stage",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 12),

                // ---------------- TASK HEAD ----------------
                DropdownButtonFormField<int>(
                  value: _employees.any((e) => e.employeeID == selectedTaskHeadId)
                      ? selectedTaskHeadId
                      : null,
                  items: _employees
                      .map(
                        (e) => DropdownMenuItem<int>(
                          value: e.employeeID,
                          child: Text(e.fullName),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => selectedTaskHeadId = v),
                  decoration: const InputDecoration(
                    labelText: "Task Head",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 12),

                // ---------------- INVOLVED EMPLOYEES ----------------
                if (_employees.isNotEmpty)
                  SizedBox(
                    height: 180,
                    child: ListView.builder(
                      itemCount: _employees.length,
                      itemBuilder: (_, i) {
                        final e = _employees[i];
                        final selected = selectedEmployees.contains(e.employeeID);

                        return CheckboxListTile(
                          dense: true,
                          title: Text(e.fullName),
                          value: selected,
                          onChanged: (val) {
                            setState(() {
                              if (val == true) {
                                selectedEmployees.add(e.employeeID);
                              } else {
                                selectedEmployees.remove(e.employeeID);
                              }
                            });
                          },
                        );
                      },
                    ),
                  ),

                const SizedBox(height: 12),

                const SizedBox(height: 12),

                // ---------------- REMARKS ----------------
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: quill.QuillSimpleToolbar(controller: _quillController),
                ),

                const SizedBox(height: 8),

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

                const SizedBox(height: 20),

                // -------------- FILE PICKER ---------------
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
                        // INFO MESSAGE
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

                        // -------------- BUTTON ROW ---------------
                        Row(
                          children: [
                            ElevatedButton.icon(
                              onPressed: state is FileUploadLoading
                                  ? null
                                  : () async {
                                      final file =
                                          await _pickFile(); // return file directly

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
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        // -------------- FILE DISPLAY ---------------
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

                // ---------------- SUBMIT ----------------
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submit,
                    child: Text(widget.isEdit ? "Update" : "Create"),
                  ),
                ),
              ],
            ),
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
