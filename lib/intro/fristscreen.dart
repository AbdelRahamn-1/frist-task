
//with Grid VIew
/*import 'package:flutter/material.dart';
import 'package:frist_task/core/constant/funcation.dart';
import 'package:frist_task/core/constant/select_type.dart';
import 'package:frist_task/core/constant/typ.dart';
import 'package:frist_task/core/widget/History.dart';
import 'package:frist_task/core/widget/geograph.dart';
import 'package:frist_task/core/widget/science.dart';
import 'package:frist_task/core/widget/sport.dart';

class Fristscreen extends StatefulWidget {
  const Fristscreen({super.key});

  @override
  State<Fristscreen> createState() => _FristscreenState();
}

class _FristscreenState extends State<Fristscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'welcome',
          style: TextStyle(color: Colors.black, fontSize: 30),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
          ),
          itemCount: type.length,
          itemBuilder: (BuildContext context, int index) {
            return GestureDetector(
              onTap: () {
                if (type[index] == 'sport') {
                   context.pushReplacement(const Sport ());
                } else if (type[index] == 'science') {
                  context.pushReplacement(const science());
                } else if (type[index] == 'History') {
                   context.pushReplacement(const history());
                } else if (type[index] == 'geography') {
                   context.pushReplacement(const geography());
                }
              },
              child: SelectType(text: type[index]),
            );
          },
        ),
      ),
    );
  }
}*/


//with list
/*import 'package:flutter/material.dart';
import 'package:frist_task/core/constant/funcation.dart';
import 'package:frist_task/core/constant/select_type.dart';
import 'package:frist_task/core/constant/typ.dart';
import 'package:frist_task/core/widget/History.dart';
import 'package:frist_task/core/widget/geograph.dart';
import 'package:frist_task/core/widget/science.dart';
import 'package:frist_task/core/widget/sport.dart';

class Fristscreen extends StatefulWidget {
  const Fristscreen({super.key});

  @override
  State<Fristscreen> createState() => _FristscreenState();
}

class _FristscreenState extends State<Fristscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'welcome',
          style: TextStyle(color: Colors.black, fontSize: 30),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.separated(
          itemCount: type.length,
          separatorBuilder: (context, index) => const SizedBox(height: 10),
          itemBuilder: (BuildContext context, int index) {
            return GestureDetector(
              onTap: () {
                if (type[index] == 'sport') {
                  context.pushReplacement(const Sport());
                } else if (type[index] == 'science') {
                  context.pushReplacement(const Science());
                } else if (type[index] == 'History') {
                  context.pushReplacement(const History());
                } else if (type[index] == 'geography') {
                  context.pushReplacement(const Geography());
                }
              },
              child: SelectType(text: type[index]),
            );
          },
        ),
      ),
    );
  }
}*/
//with grid viwe and icon
import 'package:flutter/material.dart';
import 'package:frist_task/core/widget/geograph.dart';
import 'package:frist_task/core/widget/history.dart';
import 'package:frist_task/core/widget/science.dart';
import 'package:frist_task/core/widget/slect_wdiget.dart';
import 'package:frist_task/core/widget/sport.dart';

class Fristscreen extends StatefulWidget {
  const Fristscreen({super.key});

  @override
  State<Fristscreen> createState() => _FristscreenState();
}

class _FristscreenState extends State<Fristscreen> {
  final List<Map<String, dynamic>> categories = [
    {
      "title": "Sports",
      "icon": Icons.sports_soccer,
      "color": Colors.orange,
      "page": const Sport(),
    },
    {
      "title": "Science",
      "icon": Icons.science,
      "color": Colors.blue,
      "page": const Science(),
    },
    {
      "title": "History",
      "icon": Icons.history_edu,
      "color": Colors.brown,
      "page": const History(),
    },
    {
      "title": "Geography",
      "icon": Icons.public,
      "color": Colors.green,
      "page": const Geography(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.white,

        title: const Text(
          "Quiz App",
          style: TextStyle(
            color: Colors.black,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "Choose Your Category",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Test your knowledge with fun quiz cards",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 25),

            Expanded(
              child: slect_wdiget(categories: categories),
            ),
          ],
        ),
      ),
    );
  }
}
