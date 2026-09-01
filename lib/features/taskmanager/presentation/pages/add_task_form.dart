import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:mero_din_app/features/taskmanager/domain/entities/task_entity.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_bloc.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_event.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_state.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart' as picker;

class AddTaskForm extends StatefulWidget {
  final int? teamInfoID;
  final TaskEntity? existingTask;

  const AddTaskForm({
    super.key,
    this.teamInfoID,
    this.existingTask,
  });

  @override
  State<AddTaskForm> createState() => _AddTaskFormState();
}

class _AddTaskFormState extends State<AddTaskForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController titleController = TextEditingController();
  final TextEditingController clusterController = TextEditingController();
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController durationController = TextEditingController();

  late quill.QuillController _quillController;
  late FocusNode _focusNode;
  late ScrollController _scrollController;

  int priority = 1;
  int? selectedEmployeeId;

  @override
  void initState() {
    super.initState();

    _focusNode = FocusNode();
    _scrollController = ScrollController();

    _initializeQuill();

    if (widget.existingTask != null) {
      final task = widget.existingTask!;

      titleController.text = task.title;
      startDateController.text = task.startDate;
      durationController.text = task.duration.toString();
      priority = task.priority;
      selectedEmployeeId = task.projectHeadId;
    }
  }

  void _initializeQuill() {
    if (widget.existingTask != null &&
        widget.existingTask!.remarks.isNotEmpty) {
      try {
        final doc = quill.Document.fromJson(
          jsonDecode(widget.existingTask!.remarks),
        );

        _quillController = quill.QuillController(
          document: doc,
          selection: const TextSelection.collapsed(offset: 0),
        );
        return;
      } catch (_) {}
    }

    _quillController = quill.QuillController.basic();
  }

  @override
  void dispose() {
    titleController.dispose();
    startDateController.dispose();
    durationController.dispose();

    _quillController.dispose();
    _focusNode.dispose();
    _scrollController.dispose();

    super.dispose();
  }

  Future<void> pickDate() async {
    final picker.NepaliDateTime? date = await picker.showNepaliDatePicker(
      context: context,
      initialDate: picker.NepaliDateTime.now(),
      firstDate: picker.NepaliDateTime(2075),
      lastDate: picker.NepaliDateTime(2090),
    );

    if (date != null) {
      startDateController.text =
          "${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}";
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existingTask != null;

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isEdit ? "Update project" : "Add Project",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 26),

              // ------------ Title ------------
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: "Project Title",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? "Title is required" : null,
              ),

              const SizedBox(height: 10),

              // ------------ Employee Dropdown ------------
              BlocBuilder<TaskmanagerBloc, TaskManagerState>(
                builder: (context, state) {
                  if (state is TaskDataLoaded) {
                    return DropdownButtonFormField<int>(
                      value: selectedEmployeeId,
                      decoration: const InputDecoration(
                        labelText: "Employee",
                        border: OutlineInputBorder(),
                      ),
                      items: state.employees
                          .map(
                            (e) => DropdownMenuItem<int>(
                              value: e.employeeID,
                              child: Text(e.fullName),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedEmployeeId = value;
                        });
                      },
                      validator: (value) =>
                          value == null ? "Employee is required" : null,
                    );
                  }
                  return const SizedBox();
                },
              ),

              const SizedBox(height: 14),

              // ------------ Priority ------------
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
                onChanged: (value) {
                  setState(() {
                    priority = value!;
                  });
                },
              ),

              const SizedBox(height: 14),

              // ------------ Start Date ------------
              TextFormField(
                controller: startDateController,
                readOnly: true,
                onTap: pickDate,
                decoration: const InputDecoration(
                  labelText: "Start Date",
                  suffixIcon: Icon(Icons.calendar_today),
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.isEmpty
                    ? "Start date required"
                    : null,
              ),

              const SizedBox(height: 14),

              // ------------ Duration ------------
              TextFormField(
                controller: durationController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Duration (days)",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? "Duration required" : null,
              ),

              const SizedBox(height: 14),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: quill.QuillSimpleToolbar(controller: _quillController),
              ),
              const SizedBox(height: 8),

              // ------------ Description Editor ------------
              Container(
                height: 90,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        12,
                        24,
                        12,
                        8,
                      ),
                      child: quill.QuillEditor(
                        controller: _quillController,
                        focusNode: _focusNode,
                        scrollController: _scrollController,
                      ),
                    ),
                    IgnorePointer(
                      child: AnimatedPositioned(
                        duration: const Duration(milliseconds: 200),
                        left: 12,
                        top: (_quillController.document
                                    .toPlainText()
                                    .trim()
                                    .isEmpty &&
                                !_focusNode.hasFocus)
                            ? 30
                            : 4,
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: TextStyle(
                            fontSize: (_quillController.document
                                        .toPlainText()
                                        .trim()
                                        .isEmpty &&
                                    !_focusNode.hasFocus)
                                ? 14
                                : 12,
                            color: Colors.grey,
                          ),
                          child: Container(
                            color: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: const Text("Remarks"),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // ------------ Buttons -----------
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: BlocBuilder<TaskmanagerBloc, TaskManagerState>(
                      builder: (context, state) {
                        final isLoading = state is TaskActionLoading;

                        return ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () {
                                  if (_formKey.currentState!.validate()) {
                                    final task = TaskEntity(
                                      id: widget.existingTask?.id ?? 0,
                                      title: titleController.text,
                                      cluster: clusterController.text,
                                      // projectInfoId: widget.projectInfoId,
                                      projectHeadId: selectedEmployeeId!,
                                      startDate: startDateController.text,
                                      duration: int.parse(
                                        durationController.text,
                                      ),
                                      remarks: jsonEncode(
                                        _quillController.document
                                            .toDelta()
                                            .toJson(),
                                      ),
                                      priority: priority,
                                    );

                                    if (isEdit) {
                                      context.read<TaskmanagerBloc>().add(
                                            UpdateTaskEvent(task),
                                          );
                                    } else {
                                      context.read<TaskmanagerBloc>().add(
                                            AddTaskEvent(task),
                                          );
                                    }

                                    Navigator.pop(context);
                                  }
                                },
                          child: isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(isEdit ? "Update Project" : "Add Project"),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
