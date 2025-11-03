import 'package:get/get.dart';

class MandatesController extends GetxController {
  final mandates = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    await Future.delayed(const Duration(milliseconds: 250));
    mandates.assignAll(List.generate(10, (i) => {
          'id': 'mdt_$i',
          'status': i % 2 == 0 ? 'PENDING' : 'ACTIVE',
        }));
  }
}

