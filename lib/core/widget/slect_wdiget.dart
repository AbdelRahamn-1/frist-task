
import 'package:flutter/material.dart';
import 'package:frist_task/core/constant/funcation.dart';

class slect_wdiget extends StatelessWidget {
  const slect_wdiget({
    super.key,
    required this.categories,
  });

  final List<Map<String, dynamic>> categories;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: categories.length,
    
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        childAspectRatio: 0.95,
      ),
    
      itemBuilder: (context, index) {
        final item = categories[index];
    
        return GestureDetector(
          onTap: () {
            context.pushReplacement(item["page"]);
          },
    
          child: Container(
            decoration: BoxDecoration(
              color: item["color"],
              borderRadius:
                  BorderRadius.circular(25),
    
              boxShadow: [
                BoxShadow(
                  color: item["color"]
                      .withOpacity(0.4),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
    
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,
    
              children: [
                Icon(
                  item["icon"],
                  size: 70,
                  color: Colors.white,
                ),
    
                const SizedBox(height: 20),
    
                Text(
                  item["title"],
                  style: const TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}