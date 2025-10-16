import 'package:get/get.dart';

import '../controllers/address_controller.dart';
import '../repository/address_repository.dart';

class AddressBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () =>
          AddressRepository(baseUrl: 'https://iconiccollectors.r-y-x.net/api'),
    );
    Get.lazyPut(
      () => AddressController(repository: Get.find(), memberId: 1004),
    );
  }
}
