import 'package:get/get.dart';

class CounterGetx extends GetxController {
  // variabes
   Rx<int> counterx = 0.obs;

  void increment() {
    counterx.value++;
  }
}
