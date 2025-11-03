import 'package:get/get.dart';

class DocumentReviewController extends GetxController {
  final items = <Map<String, String>>[].obs;
  @override
  void onInit() {
    super.onInit();
    items.assignAll(List.generate(8, (i) => {'id': 'doc_$i', 'status': 'PENDING'}));
  }
}

