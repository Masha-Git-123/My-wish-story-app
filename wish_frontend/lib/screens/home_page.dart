import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../widgets/custom_button.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController story = TextEditingController();

  String selectedCategory = "Dream";

  @override
  void initState() {
    super.initState();
    // ❌ No loadStories() needed anymore
  }

  // 💾 SAVE STORY (ONLY STORE + POPUP)
  void save() async {
    if (story.text.isEmpty) return;

    String formatted = "$selectedCategory||${story.text}";
    await StorageService.saveStory(formatted);

    story.clear();

    // 🎉 POPUP ONLY (NO BOTTOM DISPLAY)
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text("✨ Thank you for sharing"),
        content: Text(
          "Your experience has been saved safely.\n\n"
          "Every story matters in your life journey 💫",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // 🌈 BACKGROUND
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF8E1), Color(0xFFFFE0B2), Color(0xFF1A1A2E)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 20),

              // 🌟 TITLE
              Text(
                "Life Experience Journal ✨",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),

              SizedBox(height: 20),

              // 🎯 CATEGORY SELECTOR
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    categoryChip("Dream"),
                    categoryChip("Wish"),
                    categoryChip("Horror"),
                    categoryChip("Success"),
                    categoryChip("Motivation"),
                  ],
                ),
              ),

              SizedBox(height: 30),

              // 💡 CENTER INPUT CARD
              Expanded(
                child: Center(
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.85,

                    padding: EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.92),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 20,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),

                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // ✍️ TEXT INPUT
                        TextField(
                          controller: story,
                          maxLines: 6,
                          decoration: InputDecoration(
                            hintText: "Write your life experience here...",
                            border: InputBorder.none,
                          ),
                        ),

                        SizedBox(height: 20),

                        // 💾 SAVE BUTTON (COMPACT)
                        ElevatedButton(
                          onPressed: save,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            padding: EdgeInsets.symmetric(
                              horizontal: 30,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: Text(
                            "Save Experience ✨",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🎯 CATEGORY CHIP
  Widget categoryChip(String name) {
    bool selected = selectedCategory == name;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = name;
        });
      },
      child: Container(
        margin: EdgeInsets.only(right: 10),
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? Colors.deepPurple : Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          name,
          style: TextStyle(color: selected ? Colors.white : Colors.black),
        ),
      ),
    );
  }
}
