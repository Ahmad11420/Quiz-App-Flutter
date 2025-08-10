import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zoo_tune/GetX%20Files/counter_getX.dart';

// ignore: must_be_immutable
class Counter extends StatefulWidget {
  Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  CounterGetx _counterGetx = Get.put(CounterGetx());

  @override
  Widget build(BuildContext context) {
    print("now");
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Column(
              children: [
                Obx(
                  () =>
                      Text(" 'The counter is now: ${_counterGetx.counterx}',"),
                ),
                FilledButton(
                  onPressed: () {
                    _counterGetx.increment();
                  },
                  child: Text("+"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
