import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/address_controller.dart';
import '../models/address_model.dart';
import '../views/address_form_page.dart';

class AddressCard extends StatelessWidget {
  final AddressModel model;
  final AddressController controller;

  const AddressCard(this.model, this.controller, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: const Color(0xFF0B3D91),
              child: Text(
                model.firstName.isNotEmpty
                    ? model.firstName[0].toUpperCase()
                    : '?',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${model.firstName} ${model.lastName}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (model.isDefault)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Default',
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    model.addressLine1 +
                        (model.addressLine2.isNotEmpty
                            ? ', ${model.addressLine2}'
                            : ''),
                  ),
                  SizedBox(height: 6),
                  Text(
                    '${model.mobileNo} • ${model.email}',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                IconButton(
                  onPressed: () {
                    Get.to(
                      () => AddressFormPage(
                        controller: controller,
                        address: model,
                      ),
                    );
                  },
                  icon: Icon(Icons.edit, color: Colors.grey[700]),
                ),
                IconButton(
                  onPressed: () async {
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder:
                          (_) => AlertDialog(
                            title: Text('Delete address?'),
                            content: Text(
                              'Are you sure you want to delete this address?',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context, false),
                                child: Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(context, true),
                                child: Text('Delete'),
                              ),
                            ],
                          ),
                    );
                    if (confirmed == true) {
                      await controller.deleteAddress(
                        model.memberShippingAddressId,
                      );
                      Get.snackbar('Deleted', 'Address removed');
                    }
                  },
                  icon: Icon(Icons.delete, color: Colors.red[400]),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
