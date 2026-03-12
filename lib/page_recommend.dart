import 'package:flutter/material.dart';

class PageRecommend extends StatelessWidget {
  final double temperature;
  final String sky;

  const PageRecommend({
    super.key,
    required this.temperature,
    required this.sky,
  });

  List<String> getRecommendations() {
    List<String> tips = [];

    if (sky == "Rain") {
      tips.add("☔ Carry an umbrella");
      tips.add("🧥 Wear a raincoat");
      tips.add("👟 Wear waterproof shoes");
    }

    if (temperature >= 37) {
      tips.add("☀️ Very hot outside");
      tips.add("🧴 Apply sunscreen before going out");
      tips.add("🧢 Wear a cap or hat");
      tips.add("💧 Drink plenty of water");
      tips.add("🧣 Cover your hands or face with scarf");
    } else if (temperature >= 33) {
      tips.add("🔥 Hot weather");
      tips.add("👕 Wear light cotton clothes");
      tips.add("🧴 Apply sunscreen");
      tips.add("🧢 Use sunglasses or cap");
    } else if (temperature >= 20) {
      tips.add("😊 Pleasant weather");
      tips.add("👕 T-shirt and jeans are comfortable");
    } else if (temperature >= 10) {
      tips.add("🌤 Cool weather");
      tips.add("🧥 Wear a light jacket");
    } else {
      tips.add("❄️ Cold weather");
      tips.add("🧥 Wear jacket or hoodie");
      tips.add("🧤 Keep yourself warm");
    }

    return tips;
  }

  @override
  Widget build(BuildContext context) {
    final tips = getRecommendations();

    return Scaffold(
      appBar: AppBar(title: const Text("Clothing & Safety Advice")),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.checkroom, size: 80, color: Colors.blue),
            const SizedBox(height: 20),

            const Text(
              "Today's Recommendations",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: tips.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        tips[index],
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
