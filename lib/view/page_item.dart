import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PageItem extends StatefulWidget {
  final Map<String, dynamic> data;

  const PageItem({super.key, required this.data});

  @override
  State<PageItem> createState() => _PageItemState();
}

class _PageItemState extends State<PageItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<Offset> _text1Slide;
  late Animation<Offset> _text2Slide;
  late Animation<Color?> _text1Color;
  bool _showText2 = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    _text1Slide = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
        .animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );

    _text2Slide = Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
        .animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
      ),
    );

    _text1Color = ColorTween(begin: Colors.white, end: Colors.black).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.6, 1.0)),
    );
    _controller.addListener(() {
      if (_controller.value >= 0.5 && !_showText2) {
        setState(() {
          _showText2 = true;
        });
      }
    });
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SlideTransition(
              position: _text1Slide,
              child: AnimatedBuilder(
                animation: _text1Color,
                builder: (context, child) {
                  return Text(
                    widget.data["q"],
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: _text1Color.value,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            if (_showText2)
              SlideTransition(
                position: _text2Slide,
                child: Text(
                  widget.data["a"],
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}