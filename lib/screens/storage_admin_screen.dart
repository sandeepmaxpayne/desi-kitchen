import 'package:flutter/material.dart';

import '../models/storage_item.dart';
import '../services/firebase_bootstrap.dart';
import '../services/storage_service.dart';

class StorageAdminScreen extends StatefulWidget {
  const StorageAdminScreen({super.key});

  @override
  State<StorageAdminScreen> createState() => _StorageAdminScreenState();
}

class _StorageAdminScreenState extends State<StorageAdminScreen> {
  final StorageService _storageService = StorageService();
  final TextEditingController _fileNameController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  List<StorageItem> _items = const [];
  bool _loading = false;
  String? _message;
  String? _editingPath;

  @override
  void initState() {
    super.initState();
    if (!FirebaseBootstrap.hasPlaceholderConfig) {
      _loadItems();
    }
  }

  Future<void> _loadItems() async {
    setState(() {
      _loading = true;
      _message = null;
    });
    try {
      final items = await _storageService.listItems();
      setState(() {
        _items = items;
      });
    } catch (error) {
      setState(() {
        _message = 'Could not load Firebase Storage items: $error';
      });
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  Future<void> _submit() async {
    final name = _fileNameController.text.trim();
    final content = _contentController.text.trim();
    if (name.isEmpty || content.isEmpty) {
      setState(() {
        _message = 'Enter both a file name and content.';
      });
      return;
    }

    setState(() {
      _loading = true;
      _message = null;
    });

    try {
      if (_editingPath == null) {
        await _storageService.createItem(fileName: name, content: content);
      } else {
        await _storageService.updateItem(path: _editingPath!, content: content);
      }
      _fileNameController.clear();
      _contentController.clear();
      _editingPath = null;
      await _loadItems();
      setState(() {
        _message = 'Saved successfully.';
      });
    } catch (error) {
      setState(() {
        _message = 'Save failed: $error';
      });
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  Future<void> _openForEdit(StorageItem item) async {
    setState(() {
      _loading = true;
      _message = null;
    });
    try {
      final content = await _storageService.readItem(item.path);
      _fileNameController.text = item.name.replaceAll('.txt', '');
      _contentController.text = content;
      _editingPath = item.path;
    } catch (error) {
      setState(() {
        _message = 'Read failed: $error';
      });
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  Future<void> _delete(StorageItem item) async {
    setState(() {
      _loading = true;
      _message = null;
    });
    try {
      await _storageService.deleteItem(item.path);
      await _loadItems();
      setState(() {
        _message = 'Deleted ${item.name}.';
      });
    } catch (error) {
      setState(() {
        _message = 'Delete failed: $error';
      });
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _fileNameController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasPlaceholder = FirebaseBootstrap.hasPlaceholderConfig;

    return Scaffold(
      appBar: AppBar(title: const Text('Firebase Storage CRUD')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          if (hasPlaceholder)
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 18),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEDD5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Firebase is scaffolded but still using placeholder config. Add your google-services.json, GoogleService-Info.plist, and web Firebase values to finish the live connection.',
                style: TextStyle(
                  color: Color(0xFF9A3412),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _editingPath == null ? 'Create item' : 'Update item',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _fileNameController,
                  decoration: const InputDecoration(
                    labelText: 'File name',
                    hintText: 'example: today-special',
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _contentController,
                  maxLines: 6,
                  decoration: const InputDecoration(
                    labelText: 'Content',
                    hintText: 'Write the content you want to store in Firebase Storage.',
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    FilledButton(
                      onPressed: hasPlaceholder || _loading ? null : _submit,
                      child: Text(_editingPath == null ? 'Create' : 'Update'),
                    ),
                    const SizedBox(width: 12),
                    TextButton(
                      onPressed: () {
                        _editingPath = null;
                        _fileNameController.clear();
                        _contentController.clear();
                        setState(() {});
                      },
                      child: const Text('Reset'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Text(
                'Stored files',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              IconButton(
                onPressed: hasPlaceholder || _loading ? null : _loadItems,
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
          if (_message != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                _message!,
                style: const TextStyle(color: Color(0xFF9A3412)),
              ),
            ),
          if (_loading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_items.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Text('No files loaded yet.'),
            )
          else
            ..._items.map(
              (item) => Card(
                child: ListTile(
                  title: Text(item.name),
                  subtitle: Text(item.path),
                  trailing: Wrap(
                    spacing: 8,
                    children: [
                      IconButton(
                        onPressed: () => _openForEdit(item),
                        icon: const Icon(Icons.edit_rounded),
                      ),
                      IconButton(
                        onPressed: () => _delete(item),
                        icon: const Icon(Icons.delete_rounded),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
