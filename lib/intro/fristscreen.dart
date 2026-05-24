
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
import 'package:flutter/material.dart';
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
}
