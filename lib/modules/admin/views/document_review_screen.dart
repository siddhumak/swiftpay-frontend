import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/document_review_controller.dart';

class DocumentReviewScreen extends GetView<DocumentReviewController> {
  const DocumentReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(DocumentReviewController());
    return Scaffold(
      appBar: AppBar(title: const Text('Document Review')),
      body: Obx(() => ListView.builder(
            itemCount: ctrl.items.length,
            itemBuilder: (_, i) {
              final it = ctrl.items[i];
              return ListTile(
                title: Text(it['id']!),
                subtitle: Text('Status: ${it['status']}'),
                trailing: Wrap(children: [
                  TextButton(onPressed: () => it['status'] = 'APPROVED', child: const Text('Approve')),
                  TextButton(onPressed: () => it['status'] = 'REJECTED', child: const Text('Reject')),
                ]),
              );
            },
          )),
    );
  }
}

