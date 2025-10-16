class CityModel {
  int cityId;
  String cityName;
  String arabicCityName;
  int countryId;
  String countryName;
  String countryNameAr;
  String icon;

  CityModel({
    required this.cityId,
    required this.cityName,
    required this.arabicCityName,
    required this.countryId,
    required this.countryName,
    required this.countryNameAr,
    required this.icon,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) => CityModel(
    cityId: json['cityId'] ?? 0,
    cityName: json['cityName'] ?? '',
    arabicCityName: json['arabicCityName'] ?? '',
    countryId: json['countryId'] ?? 0,
    countryName: json['countryName'] ?? '',
    countryNameAr: json['countryNameAr'] ?? '',
    icon: json['icon'] ?? '',
  );
}

