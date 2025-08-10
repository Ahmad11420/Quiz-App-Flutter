import 'package:flutter/material.dart';

class PracAni extends StatefulWidget {
  const PracAni({super.key});

  @override
  State<PracAni> createState() => _PracAniState();
}

class _PracAniState extends State<PracAni> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );

    _animation = Tween<double>(
      begin: 0.5,
      end: 2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.bounceInOut));
    _controller.addListener(() {
      setState(() {});
    });

    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void my_animation() {
    print("Button pressed. Controller status: ${_controller.status}");
    if (_controller.status == AnimationStatus.completed) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: RotationTransition(
              turns: _animation,
              // builder: (context, child) {
              //   return Transform.scale(scale: _animation.value, child: child);
              // },
              child: Container(
                height: 300,
                width: 10,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          //  FilledButton(onPressed: my_animation, child: Text("Animation")),
        ],
      ),
    );
  }
}
