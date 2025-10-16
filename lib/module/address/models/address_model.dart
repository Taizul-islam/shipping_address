class AddressModel {
  int memberShippingAddressId;
  int memberId;
  String firstName;
  String lastName;
  String email;
  String mobileNo;
  String phoneCode;
  String addressLine1;
  String addressLine2;
  int cityId;
  int countryId;
  String zipCode;
  bool isDefault;

  AddressModel({
    required this.memberShippingAddressId,
    required this.memberId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.mobileNo,
    required this.phoneCode,
    required this.addressLine1,
    required this.addressLine2,
    required this.cityId,
    required this.countryId,
    required this.zipCode,
    required this.isDefault,
  });

  factory AddressModel.fromJson(Map<String, dynamic> j) => AddressModel(
    memberShippingAddressId: j['memberShippingAddressId'] ?? 0,
    memberId: j['memberId'] ?? 0,
    firstName: j['firstName'] ?? '',
    lastName: j['lastName'] ?? '',
    email: j['email'] ?? '',
    mobileNo: j['mobileNo'] ?? '',
    phoneCode: j['phoneCode'] ?? '',
    addressLine1: j['addressLine1'] ?? '',
    addressLine2: j['addressLine2'] ?? '',
    cityId: j['cityId'] ?? 0,
    countryId: j['countryId'] ?? 0,
    zipCode: j['zipCode'] ?? '',
    isDefault: j['isDefault'] ?? false,
  );

  Map<String, dynamic> toJson() => {
    "memberShippingAddressId": memberShippingAddressId,
    "memberId": memberId,
    "firstName": firstName,
    "lastName": lastName,
    "email": email,
    "mobileNo": mobileNo,
    "phoneCode": phoneCode,
    "addressLine1": addressLine1,
    "addressLine2": addressLine2,
    "cityId": cityId,
    "countryId": countryId,
    "zipCode": zipCode,
    "isDefault": isDefault
  };
}
