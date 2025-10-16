import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/address_controller.dart';
import '../widgets/address_card.dart';
import 'address_form_page.dart';

class AddressListPage extends StatelessWidget {
  const AddressListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AddressController>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Shipping Addresses',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF0B3D91),
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.addresses.isEmpty) {
          return Center(child: CircularProgressIndicator());
        }

        return RefreshIndicator(
          onRefresh: controller.fetchAll,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0B3D91),
                ),
                onPressed: () {
                  Get.to(() => AddressFormPage(controller: controller));
                },
                icon: Icon(Icons.add, color: Colors.white),
                label: Text(
                  'Add New Address',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(height: 12),
              if (controller.addresses.isEmpty)
                Center(child: Text('No addresses yet. Add one.')),
              ...controller.addresses
                  .map((a) => AddressCard(a, controller))
                  ,
              const SizedBox(height: 40),
            ],
          ),
        );
      }),
    );
  }
}
