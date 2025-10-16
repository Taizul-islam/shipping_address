class CountryModel {
  int countryId;
  String countryKey;
  String countryName;
  String? iso;
  String flag;

  CountryModel({
    required this.countryId,
    required this.countryKey,
    required this.countryName,
    this.iso,
    required this.flag,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) => CountryModel(
    countryId: json['countryId'] ?? 0,
    countryKey: json['countryKey'] ?? '',
    countryName: json['countryName'] ?? '',
    iso: json['iso'], // can be null
    flag: json['flag'] ?? '',
  );
}

