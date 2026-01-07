import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/game_controller.dart';
import '../helpers/number_formatter.dart';

class BettingBlocks extends StatelessWidget {
  const BettingBlocks({super.key});

  @override
  Widget build(BuildContext context) {
    final GameController controller = Get.find();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Block A
          Expanded(
            child: _buildBlock(
              context,
              controller,
              'A',
              'assets/images/chair_a.png',
              'assets/images/block_a.png',
            ),
          ),

          const SizedBox(width: 8),

          // Block B
          Expanded(
            child: _buildBlock(
              context,
              controller,
              'B',
              'assets/images/chair_b.png',
              'assets/images/block_b.png',
            ),
          ),

          const SizedBox(width: 8),

          // Block C
          Expanded(
            child: _buildBlock(
              context,
              controller,
              'C',
              'assets/images/chair_c.png',
              'assets/images/block_c.png',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBlock(
      BuildContext context,
      GameController controller,
      String blockName,
      String chairImage,
      String blockImage,
      ) {
    return GestureDetector(
      onTap: () {
        if (controller.gameState.value == GameState.betting) {
          controller.placeBet(blockName);
        }
      },
      child: Column(
        children: [
          // Chair
          Image.asset(
            chairImage,
            height: 80,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 80,
                color: Colors.brown,
                child: const Icon(Icons.chair, color: Colors.white),
              );
            },
          ),

          const SizedBox(height: 5),

          // Block with label
          Stack(
            alignment: Alignment.topCenter,
            children: [
              // Block background
              Column(
                children: [
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.purple.shade800,
                          Colors.purple.shade900,
                        ],
                      ),
                      border: Border.all(
                        color: Colors.yellow.shade700,
                        width: 3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 12),
                        // Display bets
                        Expanded(
                          child: Obx(() {
                            List<CoinBet> bets;
                            switch (blockName) {
                              case 'A':
                                bets = controller.blockABets;
                                break;
                              case 'B':
                                bets = controller.blockBBets;
                                break;
                              case 'C':
                                bets = controller.blockCBets;
                                break;
                              default:
                                bets = [];
                            }

                            if (bets.isEmpty) {
                              return const Center(
                                child: Text(
                                  'Tap to bet',
                                  style: TextStyle(
                                    color: Colors.white60,
                                    fontSize: 11,
                                  ),
                                ),
                              );
                            }

                            return Center(
                              child: SingleChildScrollView(
                                child: Wrap(
                                  alignment: WrapAlignment.center,
                                  spacing: 3,
                                  runSpacing: 3,
                                  children: bets.map((bet) {
                                    return Image.asset(
                                      bet.image,
                                      width: 24,
                                      height: 24,
                                    );
                                  }).toList(),
                                ),
                              ),
                            );
                          }),
                        ),

                        // Total amount
                        Obx(() {
                          final total = controller.getBlockTotal(blockName);
                          return Container(
                            margin: const EdgeInsets.all(6),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              NumberFormatter.format(total),
                              style: const TextStyle(
                                color: Colors.yellow,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ],
              ),

              // Block label
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.yellow.shade700,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 5,
                    ),
                  ],
                ),
                child: Text(
                  blockName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}