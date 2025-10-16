import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/address_controller.dart';
import '../models/address_model.dart';
import '../widgets/custom_drop_down.dart';
import '../widgets/custom_switch.dart';
import '../widgets/custom_text_field.dart';

class AddressFormPage extends StatefulWidget {
  final AddressController controller;
  final AddressModel? address;

  const AddressFormPage({super.key, required this.controller, this.address});

  @override
  State<AddressFormPage> createState() => _AddressFormPageState();
}

class _AddressFormPageState extends State<AddressFormPage> {
  final _formKey = GlobalKey<FormState>();
  late AddressModel model;
  int selectedCountryId = 0;
  int selectedCityId = 0;

  @override
  void initState() {
    super.initState();
    model =
        widget.address ??
        AddressModel(
          memberShippingAddressId: 0,
          memberId: widget.controller.memberId,
          firstName: '',
          lastName: '',
          email: '',
          mobileNo: '',
          phoneCode: '',
          addressLine1: '',
          addressLine2: '',
          cityId: 0,
          countryId: 0,
          zipCode: '',
          isDefault: false,
        );
    selectedCountryId = model.countryId;
    selectedCityId = model.cityId;
    if (selectedCountryId != 0) {
      widget.controller.fetchCitiesByCountry(selectedCountryId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final deepBlue = const Color(0xFF0B3D91);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          model.memberShippingAddressId == 0 ? 'Add Address' : 'Edit Address',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: deepBlue,
        iconTheme: Theme.of(context).iconTheme.copyWith(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                label: "First Name",
                hint: "Enter first name",
                initialValue: model.firstName,
                validator:
                    (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                onSaved: (v) => model.firstName = v!.trim(),
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: "Last Name",
                hint: "Enter last name",
                initialValue: model.lastName,
                validator:
                    (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                onSaved: (v) => model.lastName = v!.trim(),
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: "Email",
                hint: "Enter email",
                initialValue: model.email,
                keyboardType: TextInputType.emailAddress,
                validator:
                    (v) =>
                        (v != null && v.contains('@'))
                            ? null
                            : 'Enter valid email',
                onSaved: (v) => model.email = v!.trim(),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: CustomTextField(
                      label: "Phone Code",
                      hint: "Enter code",
                      initialValue: model.phoneCode,
                      keyboardType: TextInputType.phone,
                      validator:
                          (v) =>
                              (v == null || v.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                      onSaved: (v) => model.phoneCode = v!.trim(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 5,
                    child: CustomTextField(
                      label: "Mobile Number",
                      hint: "Enter phone",
                      keyboardType: TextInputType.phone,
                      initialValue: model.mobileNo,
                      validator:
                          (v) =>
                              (v == null || v.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                      onSaved: (v) => model.mobileNo = v!.trim(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: "Address Line 1",
                hint: "Enter address line 1",
                initialValue: model.addressLine1,
                validator:
                    (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                onSaved: (v) => model.addressLine1 = v!.trim(),
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: "Address Line 2",
                hint: "Enter address line 2 (optional)",
                initialValue: model.addressLine2,
                onSaved: (v) => model.addressLine2 = v?.trim() ?? '',
              ),
              const SizedBox(height: 12),
              Obx(() {
                return Row(
                  children: [
                    Expanded(
                      child: CustomDropdown<int>(
                        label: 'Country',

                        value:
                            selectedCountryId == 0 ? null : selectedCountryId,
                        items:
                            widget.controller.countries
                                .map(
                                  (c) => DropdownMenuItem<int>(
                                    value: c.countryId,
                                    child: Text(c.countryName),
                                  ),
                                )
                                .toList(),
                        onChanged: (val) {
                          setState(() {
                            selectedCountryId = val ?? 0;
                            selectedCityId = 0;
                          });
                          widget.controller.fetchCitiesByCountry(
                            selectedCountryId,
                          );
                        },
                        validator:
                            (v) => v == null || v == 0 ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CustomDropdown<int>(
                        label: 'City',
                        value: selectedCityId == 0 ? null : selectedCityId,
                        items:
                            widget.controller.cities
                                .map(
                                  (c) => DropdownMenuItem<int>(
                                    value: c.cityId,
                                    child: Text(
                                      c.cityName,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                )
                                .toList(),
                        onChanged:
                            (val) => setState(() => selectedCityId = val ?? 0),
                        validator:
                            (v) => v == null || v == 0 ? 'Required' : null,
                      ),
                    ),
                  ],
                );
              }),
              const SizedBox(height: 12),
              CustomTextField(
                label: "ZIP / Postal code",
                hint: "Enter postal code",
                initialValue: model.zipCode,
                onSaved: (v) => model.zipCode = v?.trim() ?? '',
              ),
              const SizedBox(height: 12),
              CustomSwitch(
                value: model.isDefault,
                label: "Set as default address",
                activeColor: deepBlue,
                onChanged: (v) => setState(() => model.isDefault = v),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: Obx(
                  () => ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: deepBlue),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                        model.countryId = selectedCountryId;
                        model.cityId = selectedCityId;

                        if (model.memberShippingAddressId == 0) {
                          await widget.controller.addAddress(model);
                        } else {
                          await widget.controller.editAddress(model);
                          Get.back();
                          Get.snackbar(
                            "Success",
                            "Address updated",
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        }
                      }
                    },

                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child:
                          widget.controller.isLoading.isTrue
                              ? Center(child: CircularProgressIndicator())
                              : Text(
                                model.memberShippingAddressId == 0
                                    ? 'Save Address'
                                    : 'Update Address',
                                style: TextStyle(color: Colors.white),
                              ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
