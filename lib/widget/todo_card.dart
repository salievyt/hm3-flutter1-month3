import 'package:flutter/material.dart';
import 'package:flutter_month3/model/todo_model.dart';

class TodoCard extends StatefulWidget {
  const TodoCard({super.key, required this.todoModel, required this.onDelete, required this.edit});
  final TodoModel todoModel;
  final VoidCallback onDelete;
  final Function(int count , String name) edit;

  @override
  State<TodoCard> createState() => _TodoCardState();
}

class _TodoCardState extends State<TodoCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Text(widget.todoModel.title),
          Spacer(),
          Checkbox(
            value: widget.todoModel.done,
            onChanged: (value) {
              setState(() {
                widget.todoModel.done = !widget.todoModel.done;
              });
            },
          ),
          SizedBox(width: 4),
          IconButton(
            onPressed: widget.onDelete,
            icon: const Icon(Icons.delete),
          ),
          SizedBox(width: 4),
          IconButton(
            onPressed: () {
              widget.edit(1, "New name");
            },
            icon: const Icon(Icons.edit),
          ),
        ],
      ),
    );
  }
}
