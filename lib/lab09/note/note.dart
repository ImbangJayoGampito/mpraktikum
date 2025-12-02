import 'package:appmob/lab09/db/note_dao.dart';
import 'package:appmob/lab09/db/user_dao.dart';
import 'package:appmob/lab09/note/edit.dart';
import 'package:appmob/lab09/note/create.dart';
import 'package:flutter/material.dart';

class Note extends StatefulWidget {
  const Note({super.key});
  @override
  State<Note> createState() => _NoteState();
}

class _NoteState extends State<Note> {
  final NoteDAO noteDao = NoteDAO();
  final UserDAO userDao = UserDAO();
  List<Map<String, dynamic>> notes = [];
  List<Map<String, dynamic>> users = [];
  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    getNotes();
  }

  void getNotes() async {
    final notes = await noteDao.getNotes();
    setState(() {
      this.notes = notes;
      isLoading = false;
    });
  }

  void deleteNote(int id) async {
    await noteDao.deleteNote(id);
    setState(() => isLoading = true);
    getNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CreateNote(),
                      ),
                    ).then((value) => getNotes());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Create Note'),
                ),
              ),
              const SizedBox(height: 16),
              Text('Total Notes: ${notes.length}'),
              const SizedBox(height: 16),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.7,
                child: isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : notes.isEmpty
                    ? const Center(child: Text('No notes found'))
                    : ListView.builder(
                        itemCount: notes.length,
                        itemBuilder: (context, index) {
                          return Card(
                            child: ListTile(
                              title: Text(notes[index]['title']),
                              subtitle: Text(notes[index]['content']),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit),
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              Edit(note: notes[index]),
                                        ),
                                      ).then((value) => getNotes());
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete),
                                    onPressed: () {
                                      deleteNote(notes[index]['id']);
                                    },
                                  ),
                                ],
                              ),
                            ),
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
