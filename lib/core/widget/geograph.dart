import 'dart:convert';
import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';
import 'package:frist_task/core/storage/local_storage.dart';
import 'package:frist_task/core/widget/card_widget.dart';
import 'package:frist_task/core/widget/qualist.dart';
import 'package:frist_task/intro/fristscreen.dart';

class Geography extends StatefulWidget {
  const Geography({super.key});

  @override
  State<Geography> createState() => _GeographyState();
}

class _GeographyState extends State<Geography> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  List<Map<String, String>> localGeographyQA = [];

  final TextEditingController questionController = TextEditingController();
  final TextEditingController answerController = TextEditingController();

  // ── Storage helpers ──────────────────────────────────────────────────────

  void _persistCards() {
    final encoded = jsonEncode(localGeographyQA);
    LocalStorage.cachdata("geography_cards", encoded);
  }

  List<Map<String, String>> _loadCards() {
    final raw = LocalStorage.getdata("geography_cards");
    if (raw != null && raw.isNotEmpty) {
      final List decoded = jsonDecode(raw);
      return decoded.map((e) => Map<String, String>.from(e)).toList();
    }
    // First launch — seed with defaults and persist them.
    final defaults = List<Map<String, String>>.from(geographyQA);
    LocalStorage.cachdata("geography_cards", jsonEncode(defaults));
    return defaults;
  }

  // ────────────────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    LocalStorage.init();
    localGeographyQA = _loadCards();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Quiz Cards',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const Fristscreen()),
                (Route<dynamic> route) => false,
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showAddDialog,
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              if (localGeographyQA.isNotEmpty) {
                _showDeleteDialog(currentPage);
              }
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              scrollDirection: Axis.horizontal,
              itemCount: localGeographyQA.length,
              pageSnapping: true,
              onPageChanged: (index) {
                setState(() => currentPage = index);
              },
              itemBuilder: (context, index) {
                return GestureDetector(
                  onLongPress: () => _showDeleteDialog(index),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 20,
                    ),
                    child: FlipCard(
                      speed: 600,
                      direction: FlipDirection.HORIZONTAL,
                      front: CardWidget(
                        text: localGeographyQA[index]["question"]!,
                        color: Colors.blue,
                      ),
                      back: CardWidget(
                        text: localGeographyQA[index]["answer"]!,
                        color: Colors.green,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, size: 40),
                  onPressed: () {
                    if (currentPage > 0) {
                      _pageController.previousPage(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                ),
                Text(
                  "${currentPage + 1} / ${localGeographyQA.length}",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward, size: 40),
                  onPressed: () {
                    if (currentPage < localGeographyQA.length - 1) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Dialogs ──────────────────────────────────────────────────────────────

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add New Question"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: questionController,
              decoration: const InputDecoration(labelText: "Question"),
            ),
            TextField(
              controller: answerController,
              decoration: const InputDecoration(labelText: "Answer"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (questionController.text.isEmpty ||
                  answerController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("⚠️ Cannot add empty question!"),
                    backgroundColor: Colors.red,
                  ),
                );
              } else {
                setState(() {
                  localGeographyQA.add({
                    "question": questionController.text,
                    "answer": answerController.text,
                  });
                  _persistCards(); // ✅ save whole list
                  questionController.clear();
                  answerController.clear();
                });
                Navigator.pop(context);
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirm Delete"),
        content: Text(
          "Are you sure you want to delete:\n\n${localGeographyQA[index]["question"]}",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                localGeographyQA.removeAt(index);
                _persistCards(); // ✅ save whole list — deletion is permanent
                if (currentPage > 0) currentPage--;
              });
              Navigator.pop(context);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("✅ Question deleted successfully"),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }
}