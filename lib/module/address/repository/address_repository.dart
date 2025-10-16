import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import '../models/address_model.dart';
import '../models/country_model.dart';
import '../models/city_model.dart';

class AddressRepository {
  final String baseUrl;
  final Map<String, String> defaultHeaders;

  AddressRepository({required this.baseUrl, Map<String, String>? headers})
    : defaultHeaders = headers ?? {'Content-Type': 'application/json'};

  Future<List<AddressModel>> getAddressesByMember(int memberId) async {
    final url = Uri.parse('$baseUrl/membershipAddress/GetByMember/$memberId');
    final res = await http.get(url, headers: defaultHeaders);
    if (res.statusCode == 200) {
      final List data = json.decode(res.body);
      return data.map((e) => AddressModel.fromJson(e)).toList();
    }
    throw Exception('Failed to load addresses: ${res.statusCode}');
  }

  Future<AddressModel?> getDefaultAddressByMember(int memberId) async {
    final url = Uri.parse(
      '$baseUrl/membershipAddress/GetByMemberDefault/$memberId',
    );
    final res = await http.get(url, headers: defaultHeaders);
    if (res.statusCode == 200) {
      final dynamic data = json.decode(res.body);
      if (data == null) return null;
      return AddressModel.fromJson(data);
    }
    throw Exception('Failed to load default address: ${res.statusCode}');
  }

  Future<Map<String, dynamic>> addAddress(AddressModel model) async {
    final url = Uri.parse('$baseUrl/membershipAddress/Add');
    final res = await http.post(
      url,
      headers: defaultHeaders,
      body: json.encode(model.toJson()),
    );
    log("message created res ${res.body}");

    if (res.statusCode == 200 || res.statusCode == 201) {
      return json.decode(res.body); // returns {"message": "...", "id": 1068}
    }
    throw Exception('Failed to add address: ${res.statusCode} ${res.body}');
  }

  Future<AddressModel> editAddress(int id, AddressModel model) async {
    final url = Uri.parse('$baseUrl/membershipAddress/Edit/$id');
    final res = await http.put(
      url,
      headers: defaultHeaders,
      body: json.encode(model.toJson()),
    );
    if (res.statusCode == 200) {
      return AddressModel.fromJson(json.decode(res.body));
    }
    throw Exception('Failed to edit address: ${res.statusCode}');
  }

  Future<void> deleteAddress(int id, int memberId) async {
    final url = Uri.parse('$baseUrl/membershipAddress/delete/$id/$memberId');
    final res = await http.delete(url, headers: defaultHeaders);
    if (res.statusCode == 200 || res.statusCode == 204) return;
    throw Exception('Failed to delete address: ${res.statusCode}');
  }

  Future<List<CountryModel>> getAllCountries() async {
    final url = Uri.parse('$baseUrl/countries/all');
    final res = await http.get(url, headers: defaultHeaders);
    log("message res of co ${res.body}");

    if (res.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(res.body);

      // Extract the 'data' list
      final List<dynamic> dataList = jsonData['data'] ?? [];

      // Map to CountryModel
      return dataList.map((e) => CountryModel.fromJson(e)).toList();
    }

    throw Exception('Failed to load countries');
  }

  Future<List<CityModel>> getAllCities() async {
    final url = Uri.parse('$baseUrl/cities/GetAll');
    final res = await http.get(url, headers: defaultHeaders);

    if (res.statusCode == 200) {
      final List<dynamic> dataList = json.decode(res.body);
      return dataList.map((e) => CityModel.fromJson(e)).toList();
    }

    throw Exception('Failed to load cities');
  }

  Future<List<CityModel>> getCitiesByCountry(int countryId) async {
    // If your API expects POST or query param change accordingly.
    final url = Uri.parse(
      '$baseUrl/cities/GetAllByCountry?countryId=$countryId',
    );
    final res = await http.get(url, headers: defaultHeaders);
    if (res.statusCode == 200) {
      final List data = json.decode(res.body);
      return data.map((e) => CityModel.fromJson(e)).toList();
    }
    throw Exception('Failed to load cities by country');
  }

  Future<CityModel> getCityById(int cityId) async {
    final url = Uri.parse('$baseUrl/cities/GetById/$cityId');
    final res = await http.get(url, headers: defaultHeaders);
    if (res.statusCode == 200) {
      return CityModel.fromJson(json.decode(res.body));
    }
    throw Exception('Failed to load city');
  }
}
