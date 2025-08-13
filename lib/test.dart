import 'package:flutter/material.dart';

class ExpandedVsFlexible extends StatefulWidget {
  const ExpandedVsFlexible({super.key});
  @override
  State<ExpandedVsFlexible> createState() => _ExpandedVsFlexibleState();
}

class _ExpandedVsFlexibleState extends State<ExpandedVsFlexible> {
  bool isDark = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      body: Container(
        color: Colors.amber,
        child: Row(
          children: [
            // Expanded: fills all available space
            Expanded(
              flex: 3,
              child: Container(
                color: Colors.red,
                height: 100,
                child: const Center(
                  child: Text('Expanded\n(Fills)', textAlign: TextAlign.center),
                ),
              ),
            ),

            // Flexible: keeps its own size if possible
            Flexible(
              flex: 1,
              fit: FlexFit.tight,
              child: Container(
                color: Colors.blue,
                width: 60, // Will try to keep this width
                height: 100,
                child: const Center(
                  child: Text(
                    'Flexible\n(Keeps Size)',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),

            // Just to show leftover space
            Container(
              color: Colors.green,
              width: 40,
              height: 100,
              child: const Center(child: Text('Fixed')),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            isDark = !isDark;
          });
        },
      ),
    );
  }
}
