import 'package:flutter/material.dart';

class AnimatedBuilderExample extends StatefulWidget {
  @override
  _AnimatedBuilderExampleState createState() => _AnimatedBuilderExampleState();
}

class _AnimatedBuilderExampleState extends State<AnimatedBuilderExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    _scaleAnimation = Tween<double>(
      begin: .1,
      end: 2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: AnimatedBuilder(
          animation: _scaleAnimation,
          builder: (context, child) {
            return Transform.scale(scale: _scaleAnimation.value, child: child);
          },
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(60),
              color: Colors.amber,
            ),
          ),
        ),
      ),
    );
  }
}

// class ExplicitExample extends StatefulWidget {
//   @override
//   State<ExplicitExample> createState() => _ExplicitExampleState();
// }

// class _ExplicitExampleState extends State<ExplicitExample>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _animation;

//   @override
//   void initState() {
//     super.initState();

//     // 1. Animation Controller
//     _controller = AnimationController(
//       vsync: this,
//       duration: Duration(seconds: 2),
//     );

//     // 2. Tween (define range)
//     _animation = Tween<double>(
//       begin: 1.0,
//       end: 2.0,
//     ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

//     // 3. Optional: Listen to animation value
//     _controller.addListener(() {
//       setState(() {}); // to rebuild when value changes
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   void _startAnimation() {
//     if (_controller.status == AnimationStatus.completed) {
//       _controller.reverse();
//     } else {
//       _controller.forward();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Center(
//         child: Transform.scale(
//           scale: _animation.value,
//           child: Container(width: 100, height: 100, color: Colors.green),
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _startAnimation,
//         child: Icon(Icons.play_arrow),
//       ),
//     );
//   }
// }
