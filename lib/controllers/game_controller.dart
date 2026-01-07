import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum GameState { betting, revealing, result }

class CoinBet {
  final int value;
  final String image;

  CoinBet(this.value, this.image);
}

class GameController extends GetxController {
  // Game state
  var gameState = GameState.betting.obs;
  var roundTimer = 23.obs;
  var totalCoins = 5000000.obs;

  // Selected coin
  var selectedCoinValue = 0.obs;
  var selectedCoinImage = ''.obs;

  // Bets on each block
  var blockABets = <CoinBet>[].obs;
  var blockBBets = <CoinBet>[].obs;
  var blockCBets = <CoinBet>[].obs;

  // Cards for reveal
  var blockACard = ''.obs;
  var blockBCard = ''.obs;
  var blockCCard = ''.obs;

  var winningBlock = ''.obs;

  // Animation states
  var showCards = false.obs;
  var isFlipping = false.obs;

  Timer? _timer;
  final Random _random = Random();

  @override
  void onInit() {
    super.onInit();
    startNewRound();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void startNewRound() {
    gameState.value = GameState.betting;
    roundTimer.value = 23;
    showCards.value = false;
    isFlipping.value = false;

    // Clear bets
    blockABets.clear();
    blockBBets.clear();
    blockCBets.clear();

    // Clear cards
    blockACard.value = '';
    blockBCard.value = '';
    blockCCard.value = '';
    winningBlock.value = '';

    // Start countdown
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (roundTimer.value > 0) {
        roundTimer.value--;
      } else {
        timer.cancel();
        revealCards();
      }
    });
  }

  void selectCoin(int value, String image) {
    if (gameState.value != GameState.betting) return;
    selectedCoinValue.value = value;
    selectedCoinImage.value = image;
  }

  void placeBet(String block) {
    if (gameState.value != GameState.betting) return;
    if (selectedCoinValue.value == 0) return;
    if (totalCoins.value < selectedCoinValue.value) {
      Get.snackbar(
        'Insufficient Coins',
        'You don\'t have enough coins!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.7),
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    totalCoins.value -= selectedCoinValue.value;

    final bet = CoinBet(selectedCoinValue.value, selectedCoinImage.value);

    switch (block) {
      case 'A':
        blockABets.add(bet);
        break;
      case 'B':
        blockBBets.add(bet);
        break;
      case 'C':
        blockCBets.add(bet);
        break;
    }

    // Keep selection active - don't clear after placing bet
  }

  void revealCards() {
    gameState.value = GameState.revealing;
    isFlipping.value = true;

    // Generate random cards
    final winCardIndex = _random.nextInt(26) + 1; // 1-26
    final normalCard1Index = _random.nextInt(53) + 1; // 1-53
    var normalCard2Index = _random.nextInt(53) + 1;

    // Make sure two normal cards are different
    while (normalCard2Index == normalCard1Index) {
      normalCard2Index = _random.nextInt(53) + 1;
    }

    final winCard = 'assets/images/win_card/wc$winCardIndex.png';
    final normalCard1 = 'assets/images/normal_card/nc$normalCard1Index.png';
    final normalCard2 = 'assets/images/normal_card/nc$normalCard2Index.png';

    // Randomly assign winning block
    final blocks = ['A', 'B', 'C'];
    winningBlock.value = blocks[_random.nextInt(3)];

    // Assign cards to blocks
    final cards = [winCard, normalCard1, normalCard2];
    cards.shuffle(_random);

    switch (winningBlock.value) {
      case 'A':
        blockACard.value = winCard;
        final otherCards = [normalCard1, normalCard2]..shuffle(_random);
        blockBCard.value = otherCards[0];
        blockCCard.value = otherCards[1];
        break;
      case 'B':
        blockBCard.value = winCard;
        final otherCards = [normalCard1, normalCard2]..shuffle(_random);
        blockACard.value = otherCards[0];
        blockCCard.value = otherCards[1];
        break;
      case 'C':
        blockCCard.value = winCard;
        final otherCards = [normalCard1, normalCard2]..shuffle(_random);
        blockACard.value = otherCards[0];
        blockBCard.value = otherCards[1];
        break;
    }

    // Flip animation
    Future.delayed(const Duration(milliseconds: 500), () {
      showCards.value = true;
      isFlipping.value = false;
    });

    // Show results after cards are revealed
    Future.delayed(const Duration(seconds: 3), () {
      calculateResults();
    });
  }

  void calculateResults() {
    gameState.value = GameState.result;

    int winAmount = 0;

    switch (winningBlock.value) {
      case 'A':
        for (var bet in blockABets) {
          winAmount += bet.value * 2; // Double the bet amount
        }
        break;
      case 'B':
        for (var bet in blockBBets) {
          winAmount += bet.value * 2;
        }
        break;
      case 'C':
        for (var bet in blockCBets) {
          winAmount += bet.value * 2;
        }
        break;
    }

    if (winAmount > 0) {
      totalCoins.value += winAmount;
      Get.snackbar(
        '🎉 You Won!',
        'Block ${winningBlock.value} won! You earned $winAmount coins!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green.withOpacity(0.8),
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
    } else {
      Get.snackbar(
        '😔 Better Luck Next Time',
        'Block ${winningBlock.value} won! Try again!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.orange.withOpacity(0.8),
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
    }

    // Start new round after 5 seconds
    Future.delayed(const Duration(seconds: 5), () {
      startNewRound();
    });
  }

  int getBlockTotal(String block) {
    List<CoinBet> bets;
    switch (block) {
      case 'A':
        bets = blockABets;
        break;
      case 'B':
        bets = blockBBets;
        break;
      case 'C':
        bets = blockCBets;
        break;
      default:
        return 0;
    }

    return bets.fold(0, (sum, bet) => sum + bet.value);
  }
}