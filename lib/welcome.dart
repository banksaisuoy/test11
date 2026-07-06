import 'package:flutter/material.dart';
import 'FoodMeun.dart';
import 'package:test11/widgets.dart';

class WelcomeScreen extends StatelessWidget {
  WelcomeScreen({Key? key}) : super(key: key);

  final List<FoodMeun> menu = [
    FoodMeun("กุ้งเผา", "500", "assets/images/picture1.jpg"),
    FoodMeun("กะเพราหมู", "50", "assets/images/picture2.jpg"),
    FoodMeun("ส้มตำ", "60", "assets/images/picture3.jpg"),
    FoodMeun("ผัดไทย", "50", "assets/images/picture4.jpg")
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          "เลือกเมนู",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () {
              Navigator.pop(context);
            },
          )
        ],
      ),
      body: BackgroundWrapper(
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
          itemCount: menu.length,
          itemBuilder: (BuildContext context, int index) {
            FoodMeun food = menu[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: _MenuCard(food: food),
            );
          }
        ),
      ),
    );
  }
}

class _MenuCard extends StatefulWidget {
  final FoodMeun food;

  const _MenuCard({Key? key, required this.food}) : super(key: key);

  @override
  __MenuCardState createState() => __MenuCardState();
}

class __MenuCardState extends State<_MenuCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        print("เลือกเมนู= " + widget.food.name);
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(content: Text('Selected: ${widget.food.name}')),
        );
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: GlassCard(
          padding: 12.0,
          borderRadius: 20.0,
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                child: Image.asset(
                  widget.food.img,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.food.name,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "ราคา ${widget.food.price} บาท",
                      style: const TextStyle(
                        fontSize: 16,
                        color: Color(0xFF60A5FA), // Blue 400
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.white54,
                size: 20,
              ),
              const SizedBox(width: 8),
            ],
          ),
        ),
      ),
    );
  }
}
