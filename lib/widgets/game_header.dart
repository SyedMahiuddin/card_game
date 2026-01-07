import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/game_controller.dart';

class GameHeader extends StatelessWidget {
  const GameHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final GameController controller = Get.find();

    return Column(
      children: [


        const SizedBox(height: 50),

        // Timer
        Obx(() {
          final timer = controller.roundTimer.value;
          final gameState = controller.gameState.value;

          String displayText = '';
          Color bgColor = Colors.green;

          if (gameState == GameState.betting) {
            displayText = 'Selection Time: ${timer}s';
            bgColor = timer <= 5 ? Colors.red : Colors.green;
          } else if (gameState == GameState.revealing) {
            displayText = 'Card Reveal';
            bgColor = Colors.orange;
          } else {
            displayText = 'Round Complete';
            bgColor = Colors.blue;
          }

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: BoxDecoration(
              color: bgColor.withOpacity(0.8),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: bgColor.withOpacity(0.5),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Text(
              displayText,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          );
        }),

        const SizedBox(height: 100),
      ],
    );
  }
}