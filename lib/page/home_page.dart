import 'package:flutter/material.dart';
import 'package:flutter_month3/model/user_model.dart';
import 'package:flutter_month3/widget/user_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<UserModel> users = [
    UserModel(name: 'John'),
    UserModel(name: 'Jane'),
  ];

  final TextEditingController nameController = TextEditingController();
  int editingIndex = -1;

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  void _showEmptyNameMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Введите имя')),
    );
  }

  void _saveUser() {
    final name = nameController.text.trim();
    if (name.isEmpty) {
      _showEmptyNameMessage();
      return;
    }

    setState(() {
      if (editingIndex > -1) {
        users[editingIndex].name = name;
        editingIndex = -1;
      } else {
        users.add(UserModel(name: name));
      }
      nameController.clear();
    });
  }

  Future<void> _showDeleteDialog(int index) async {
    final isConfirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Удаление'),
          content: Text('Вы действительно хотите удалить?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text('Нет'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text('Да'),
            ),
          ],
        );
      },
    );

    if (isConfirmed == true) {
      setState(() {
        users.removeAt(index);
        if (editingIndex == index) {
          editingIndex = -1;
          nameController.clear();
        } else if (editingIndex > index) {
          editingIndex--;
        }
      });
    }
  }

  void _startEdit(int index) {
    nameController.text = users[index].name;
    setState(() {
      editingIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Список имен'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  hintText: 'Введите имя',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveUser,
                  child: Text(editingIndex > -1 ? 'Редактировать' : 'Добавить'),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    return UserCard(
                      user: users[index],
                      onEdit: () => _startEdit(index),
                      onDelete: () => _showDeleteDialog(index),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
