import 'package:flutter/material.dart';
import 'package:flutter_application_1/database/app_database.dart';
import 'package:flutter_application_1/database/note_repository.dart';
import 'package:flutter_application_1/add/add_note_page.dart';
import 'package:flutter_application_1/details/note_detail_page.dart'; // путь изменен

class HomePage extends StatefulWidget {
  final NoteRepository repository;

  const HomePage({Key? key, required this.repository}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Note> _notes = [];
  List<Note> _filteredNotes = [];
  bool _isLoading = true;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadNotes();
    _searchController.addListener(_filterNotes);
  }

  Future<void> _loadNotes() async {
    setState(() => _isLoading = true);
    try {
      final notes = await widget.repository.getList();
      setState(() {
        _notes = notes;
        _filteredNotes = notes;
        _isLoading = false;
      });
    } catch (e) {
      print('Ошибка загрузки: $e');
      setState(() => _isLoading = false);
    }
  }

  void _filterNotes() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredNotes = _notes;
      } else {
        _filteredNotes = _notes.where((note) =>
          note.title.toLowerCase().contains(query) ||
          note.description.toLowerCase().contains(query)
        ).toList();
      }
    });
  }

  Future<void> _deleteNote(int id) async {
    try {
      await widget.repository.deleteNote(id);
      _loadNotes();
    } catch (e) {
      print('Ошибка удаления: $e');
    }
  }

  String _formatDate(String createdAt) {
    try {
      final date = DateTime.parse(createdAt);
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      
      if (date.isAfter(today)) {
        return 'Сегодня • ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
      } else {
        return '${date.day}.${date.month}.${date.year}';
      }
    } catch (e) {
      return createdAt;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(
          'Заметки',
          style: TextStyle(
            fontSize: 28, // чуть больше как на фото
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: false,
        elevation: 0, // убираем стандартную тень
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(75),// увеличиваем высоту
          child: Column(
            children: [
              // Черная полоска как на фото
              Container(
                height: 1,
                color: Colors.black,
              ),
              // Поиск
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(10), // менее круглые как на фото
                  ),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Поиск',
                      hintStyle: TextStyle(color: Colors.grey.shade600),
                      prefixIcon: Icon(Icons.search, color: Colors.grey.shade600, size: 20),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _filteredNotes.isEmpty
              ? Center(
                  child: Text(
                    _searchController.text.isEmpty
                        ? 'У вас нет заметок\nНажмите + чтобы добавить'
                        : 'Ничего не найдено',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                  ),
                )
              : ListView.separated(
                  padding: EdgeInsets.all(16),
                  itemCount: _filteredNotes.length,
                  separatorBuilder: (_, _) => Divider(
                    height: 1,
                    color: Colors.grey.shade300,
                  ),
                  itemBuilder: (context, index) {
                    final note = _filteredNotes[index];
                    return ListTile(
                      contentPadding: EdgeInsets.all(15),
                      title: Text(
                        note.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 4),
                          Text(
                            note.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.grey.shade700,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerLeft,
                          child: Text(
                            _formatDate(note.createdAt),
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade600,
                            ),
                          ),)
                        ],
                      ),
                    
                      onTap: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NoteDetailPage(
                              repository: widget.repository,
                              note: note,
                            ),
                          ),
                        );
                        if (result == true) {
                          _loadNotes();
                        }
                      },
                      trailing: PopupMenuButton<String>(
                        icon: Icon(Icons.more_horiz),
                        onSelected: (value) {
                          if (value == 'delete') {
                            _deleteNote(note.id);
                          }
                        },
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            value: 'delete',
                            child: Row(
                              children: [
                                Icon(Icons.delete, color: Colors.red, size: 20),
                                SizedBox(width: 8),
                                Text('Удалить'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
      // FAB делаем синим как стандартный
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddNotePage(
                repository: widget.repository,
              ),
            ),
          );
          
          if (result == true) {
            _loadNotes();
          }
        },
        child: Icon(Icons.add, color: Colors.white, ),
        backgroundColor: Colors.blue, // синий цвет
        shape: CircleBorder(),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}