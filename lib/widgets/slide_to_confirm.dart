import 'package:flutter/material.dart';

class SlideToConfirmWidget extends StatefulWidget {
  final VoidCallback onConfirm;

  const SlideToConfirmWidget({super.key, required this.onConfirm});

  @override
  State<SlideToConfirmWidget> createState() => _SlideToConfirmWidgetState();
}

class _SlideToConfirmWidgetState extends State<SlideToConfirmWidget> {
  double _dragPosition = 0;
  bool _confirmed = false;
  final double _thumbSize = 60.0;

  @override
  Widget build(BuildContext context) {
    final double maxDrag = MediaQuery.of(context).size.width - 32 - _thumbSize; // 16 padding on each side
    
    return Container(
      height: _thumbSize,
      decoration: BoxDecoration(
        color: Colors.green[700],
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        children: [
          Center(
            child: Text(
              _confirmed ? 'CONFIRMÉ' : 'GLISSER POUR TERMINER',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
                letterSpacing: 1.5,
              ),
            ),
          ),
          Positioned(
            left: _dragPosition,
            child: GestureDetector(
              onHorizontalDragUpdate: (details) {
                setState(() {
                  _dragPosition += details.delta.dx;
                  _dragPosition = _dragPosition.clamp(0, maxDrag);
                });
              },
              onHorizontalDragEnd: (details) {
                if (_dragPosition >= maxDrag * 0.95) {
                  setState(() {
                    _confirmed = true;
                     _dragPosition = maxDrag;
                  });
                  widget.onConfirm();
                } else {
                  setState(() {
                    _dragPosition = 0;
                  });
                }
              },
              child: Container(
                width: _thumbSize,
                height: _thumbSize,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Colors.green[700],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
