import 'dart:developer';

import 'package:get/get.dart';
import '../models/address_model.dart';
import '../models/country_model.dart';
import '../models/city_model.dart';
import '../repository/address_repository.dart';

class AddressController extends GetxController {
  final AddressRepository repository;
  final int memberId;

  AddressController({required this.repository, required this.memberId});

  // State
  var isLoading = false.obs;
  var addresses = <AddressModel>[].obs;
  var defaultAddress = Rxn<AddressModel>();
  var countries = <CountryModel>[].obs;
  var cities = <CityModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchAll();
    fetchCountries();
    fetchCities();
  }

  Future<void> fetchAll() async {
    try {
      isLoading.value = true;
      final list = await repository.getAddressesByMember(memberId);
      addresses.assignAll(list);
      final def = list.firstWhereOrNull((a) => a.isDefault);
      defaultAddress.value = def;
    } catch (e) {
      // handle/log
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchDefault() async {
    try {
      final def = await repository.getDefaultAddressByMember(memberId);
      defaultAddress.value = def;
    } catch (e) {
      // ignore or log
    }
  }

  Future<void> addAddress(AddressModel model) async {
    try {
      isLoading.value = true;
      final res = await repository.addAddress(model);
      final message = res['message'] ?? 'Address added';
      final id = res['id'] ?? 0;

      if (id > 0) {
        model.memberShippingAddressId = id;

        if (model.isDefault) {
          for (var a in addresses) {
            a.isDefault = false;
          }
        }

        addresses.add(model);
        addresses.refresh();

        // Navigate back first
        Get.back();
        // Then show snackbar
        Get.snackbar("Success", message, snackPosition: SnackPosition.BOTTOM);
      } else {
        Get.snackbar(
          "Error",
          "Failed to create address",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> editAddress(AddressModel model) async {
    try {
      isLoading.value = true;
      final updated = await repository.editAddress(
        model.memberShippingAddressId,
        model,
      );
      final idx = addresses.indexWhere(
        (a) => a.memberShippingAddressId == updated.memberShippingAddressId,
      );
      if (idx >= 0) addresses[idx] = updated;
      if (updated.isDefault) {
        for (var a in addresses) {
          if (a.memberShippingAddressId != updated.memberShippingAddressId) {
            a.isDefault = false;
          }
        }
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteAddress(int id) async {
    try {
      isLoading.value = true;
      await repository.deleteAddress(id, memberId);
      addresses.removeWhere((a) => a.memberShippingAddressId == id);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchCountries() async {
    try {
      final list = await repository.getAllCountries();
      countries.assignAll(list);
      log("message all countries ${countries.length}");
    } catch (e) {
      log("message all countries err ${countries.length}");
    }
  }

  Future<void> fetchCities() async {
    try {
      final list = await repository.getAllCities();
      cities.assignAll(list);
      log("message all cities ${cities.length}");
    } catch (e) {
      log("message all cities err ${cities.length}");
    }
  }

  Future<void> fetchCitiesByCountry(int countryId) async {
    try {
      final list = await repository.getCitiesByCountry(countryId);
      cities.assignAll(list);
    } catch (e) {
      //
    }
  }
}
