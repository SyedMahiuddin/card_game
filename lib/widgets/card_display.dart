import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/game_controller.dart';
import 'flip_card_widget.dart';

class CardDisplay extends StatelessWidget {
  const CardDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final GameController controller = Get.find();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Card A
          Expanded(
            child: Obx(() => FlipCardWidget(
              showFront: !controller.showCards.value,
              isFlipping: controller.isFlipping.value,
              frontImage: 'assets/images/card_back.png',
              backImage: controller.blockACard.value.isEmpty
                  ? 'assets/images/card_back.png'
                  : controller.blockACard.value,
            )),
          ),

          const SizedBox(width: 10),

          // Card B
          Expanded(
            child: Obx(() => FlipCardWidget(
              showFront: !controller.showCards.value,
              isFlipping: controller.isFlipping.value,
              frontImage: 'assets/images/card_back.png',
              backImage: controller.blockBCard.value.isEmpty
                  ? 'assets/images/card_back.png'
                  : controller.blockBCard.value,
            )),
          ),

          const SizedBox(width: 10),

          // Card C
          Expanded(
            child: Obx(() => FlipCardWidget(
              showFront: !controller.showCards.value,
              isFlipping: controller.isFlipping.value,
              frontImage: 'assets/images/card_back.png',
              backImage: controller.blockCCard.value.isEmpty
                  ? 'assets/images/card_back.png'
                  : controller.blockCCard.value,
            )),
          ),
        ],
      ),
    );
  }
}