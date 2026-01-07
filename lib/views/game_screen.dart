import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/game_controller.dart';
import '../widgets/game_header.dart';
import '../widgets/card_display.dart';
import '../widgets/betting_blocks.dart';
import '../widgets/coin_selector.dart';
import '../widgets/coin_balance.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GameController controller = Get.put(GameController());

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/bg.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 5),
              // Header with logo and timer
              const GameHeader(),

              const SizedBox(height: 20),

              // Card displays
              const CardDisplay(),

              const SizedBox(height: 20),

              // Betting blocks with chairs
              const BettingBlocks(),

              const Spacer(),

              // Coin selector
              const CoinSelector(),

              const SizedBox(height: 15),

              // Coin balance
              const CoinBalance(),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}