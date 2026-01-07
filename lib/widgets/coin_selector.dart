import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/game_controller.dart';

class CoinSelector extends StatelessWidget {
  const CoinSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final GameController controller = Get.find();

    final coins = [
      {'value': 100, 'image': 'assets/images/coin_100.png'},
      {'value': 1000, 'image': 'assets/images/coin_1k.png'},
      {'value': 10000, 'image': 'assets/images/coin_10k.png'},
      {'value': 50000, 'image': 'assets/images/coin_50K.png'},
      {'value': 100000, 'image': 'assets/images/coin_100k.png'},
      {'value': 0, 'image': 'assets/images/coin_result.png'}, // Next page button
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.blue.shade900.withOpacity(0.6),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: Colors.blue.shade300, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: coins.map((coin) {
          final value = coin['value'] as int;
          final image = coin['image'] as String;

          return Obx(() {
            final isSelected = controller.selectedCoinValue.value == value;
            final isNextPageButton = value == 0;

            return GestureDetector(
              onTap: () {
                if (isNextPageButton) {
                  // Future feature - do nothing for now
                  Get.snackbar(
                    'Coming Soon',
                    'This feature will be available in the next update!',
                    snackPosition: SnackPosition.TOP,
                    backgroundColor: Colors.blue.withOpacity(0.8),
                    colorText: Colors.white,
                    duration: const Duration(seconds: 2),
                  );
                } else if (controller.gameState.value == GameState.betting) {
                  controller.selectCoin(value, image);
                }
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.all(isSelected ? 3 : 0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: isSelected
                      ? Border.all(color: Colors.yellow, width: 2.5)
                      : null,
                  boxShadow: isSelected
                      ? [
                    BoxShadow(
                      color: Colors.yellow.withOpacity(0.6),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ]
                      : null,
                ),
                child: Image.asset(
                  image,
                  width: isNextPageButton ? 38 : 42,
                  height: isNextPageButton ? 38 : 42,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 42,
                      height: 42,
                      decoration: const BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          isNextPageButton ? '→' : '${value ~/ 1000}K',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          });
        }).toList(),
      ),
    );
  }
}