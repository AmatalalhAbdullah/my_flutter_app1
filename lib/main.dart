import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'المسبحة الإلكترونية',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // يستخدم الخط الافتراضي للنظام تلقائيًا
      ),
      home: const TasbihScreen(),
    );
  }
}

class TasbihScreen extends StatefulWidget {
  const TasbihScreen({super.key});

  @override
  State<TasbihScreen> createState() => _TasbihScreenState();
}

class _TasbihScreenState extends State<TasbihScreen> {
  String currentName = "ابدأ بالضغط على زر";
  int counter = 0;

  void updateCounter(String name) {
    setState(() {
      currentName = name;
      counter += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87, // خلفية داكنة للنصوص البيضاء
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // اسم الذكر
            Text(
              currentName,
              style: const TextStyle(fontSize: 32, color: Colors.white),
            ),
            const SizedBox(height: 10),
            // العداد
            Text(
              "$counter",
              style: const TextStyle(fontSize: 28, color: Colors.white),
            ),
            const SizedBox(height: 30),
            // ثلاثة أزرار جنب بعض
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => updateCounter("الله اكبر"),
                      child: const Text("الله اكبر", style: TextStyle(fontSize: 18)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => updateCounter("الحمدلله"),
                      child: const Text("الحمدلله", style: TextStyle(fontSize: 18)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => updateCounter("سبحان الله"),
                      child: const Text("سبحان الله", style: TextStyle(fontSize: 18)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}