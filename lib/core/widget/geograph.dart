import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';
import 'package:frist_task/core/widget/card_widget.dart';
import 'package:frist_task/core/widget/qualist.dart';
import 'package:frist_task/intro/fristscreen.dart';

class geography extends StatefulWidget {
  const geography({super.key});

  @override
  State<geography> createState() => _geographyState();
}

class _geographyState extends State<geography> {
  final PageController _pageController = PageController();
  int currentPage = 0;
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
        ],
      ),

      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              scrollDirection: Axis.horizontal,
              itemCount: geographyQA.length,
              pageSnapping: true,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 20,
                  ),
                  child: FlipCard(
                    speed: 600,
                    direction: FlipDirection.HORIZONTAL,
                    front: CardWidget(
                      text: geographyQA[index]["question"]!,
                      color: Colors.blue,
                    ),
                    back: CardWidget(
                      text: geographyQA[index]["answer"]!,
                      color: Colors.green,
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
                  "${currentPage + 1} / ${geographyQA.length}",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward, size: 40),
                  onPressed: () {
                    if (currentPage < geographyQA.length - 1) {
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
}
