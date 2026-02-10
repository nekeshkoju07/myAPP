import 'package:app1/pages/auth_service.dart';
import 'package:app1/provider/todolist_notifier.dart';
import 'package:flutter/material.dart';
import 'login_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // 1. Add this
import '../provider/todolist_provider.dart'; // 2. Import your todo class/provider

// Change to ConsumerStatefulWidget
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    final User? user = _auth.getCurrentUser();

    // 3. Watch the todo list from Riverpod
    final todoList = ref.watch(todoListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Home",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 10, 32, 105),
            fontSize: 24,
          ),
        ),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(user?.email ?? "Guest"),
              accountEmail: const Text("nekeshkoju@gmail.com"),
              currentAccountPicture: const CircleAvatar(
                backgroundImage: AssetImage("assets/images/770321.jpg"),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Log Out"),
              onTap: () {
                _auth.signout(); // Ensure you actually sign out!
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              },
            ),
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Hello Header Section (Kept Intact)
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text.rich(
              TextSpan(
                text: "Hello",
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
                children: [
                  TextSpan(
                    text: " Nekesh Koju",
                    style: TextStyle(fontSize: 20, color: Colors.blue[800]),
                  ),
                ],
              ),
            ),
          ),

          // Dynamic Todo List Section
          Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              child: SizedBox(
                width: 250,
                height: 300,
                child: todoList.isEmpty
                    ? const Center(child: Text("No tasks yet!"))
                    : ListView.builder(
                        // 4. Changed to ListView.builder for dynamic content
                        itemCount: todoList.length,
                        itemBuilder: (context, index) {
                          final todo = todoList[index];
                          return ListTile(
                            title: Text(
                              todo.title,
                              style: TextStyle(
                                decoration: todo.isCompleted
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            trailing: IconButton(
                              icon: Icon(
                                todo.isCompleted
                                    ? Icons.check_box
                                    : Icons.check_box_outline_blank,
                                color: todo.isCompleted ? Colors.blue : null,
                              ),
                              onPressed: () {
                                // 5. Toggle completion
                                ref
                                    .read(todoListProvider.notifier)
                                    .toggleTodo(todo.id);
                              },
                            ),
                            onLongPress: () {
                              // 6. Delete on long press
                              ref
                                  .read(todoListProvider.notifier)
                                  .removeTodo(todo.id);
                            },
                          );
                        },
                      ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // 7. Show a dialog to add a new task
          _showAddTodoDialog(context);
        },
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddTodoDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("New Task"),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: "Enter task name"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                ref.read(todoListProvider.notifier).addTodo(controller.text);
                Navigator.pop(context);
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }
}
