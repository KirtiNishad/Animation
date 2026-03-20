import 'dart:async';

import 'package:animation/view/page_item.dart';
import 'package:flutter/material.dart';

const duration = Duration(milliseconds: 300);

class FigmaScrollAnimation extends StatefulWidget {
  const FigmaScrollAnimation({super.key});

  @override
  State<FigmaScrollAnimation> createState() => _FigmaScrollAnimationState();
}

class _FigmaScrollAnimationState extends State<FigmaScrollAnimation>
    with TickerProviderStateMixin {
  late final PageController _pageController;
  late final AnimationController _skipAnimationController;
  late Animation<double> _skipAnimation;
  final Duration _pageChangeDuration = Duration(seconds: 5);
  int _initialPage = 0;
  final List<Map<String, dynamic>> _screens = [
    {
      'color': Colors.red,
      'q': 'How do I minimize\nreturns and losses?',
      'a': 'With us,\nyou get fewer\nreturns and\nmore profit.',
    },
    {
      'color': Colors.green,
      'q': 'How much\nof my earnings\ndo I get to keep?',
      'a': '100%.\nWe charge zero\ncommission on\nyour sales.',
    },
    {
      'color': Colors.blue,
      'q': 'Will I get paid\non time,\nand is it safe?',
      'a': 'Always.\nPayments are\nsecure and\non-time,\nevery time.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _initialPage);
    _skipAnimationController = AnimationController(
      vsync: this,
      duration: duration,
    );
    _skipAnimation = Tween<double>(
      begin: -80,
      end: 16,
    ).animate(_skipAnimationController);
    Timer.periodic(_pageChangeDuration, (timer) {
      if (_initialPage == _screens.length - 1) {
        _initialPage = 0;
      } else {
        _initialPage++;
      }
      _pageController.animateToPage(
        _initialPage,
        duration: duration,
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            scrollDirection: Axis.vertical,
            itemCount: _screens.length,
            onPageChanged: (value) {
              if (value > 0) {
                _skipAnimationController.forward();
              } else {
                _skipAnimationController.reverse();
              }
            },
            itemBuilder: (context, index) {
              return Container(
                color: _screens[index]['color'],
                padding: EdgeInsets.all(16),
                child: PageItem(data: _screens[index]),
              );
            },
          ),
          AnimatedBuilder(
            animation: _skipAnimation,
            builder: (context, child) {
              return Positioned(
                top: 50,
                right: _skipAnimation.value,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: Colors.white12,
                  ),
                  child: const Text(
                    "SKIP",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
