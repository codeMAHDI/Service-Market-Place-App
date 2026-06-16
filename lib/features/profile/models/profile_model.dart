class ProfileModel {
  String? id;
  String? name;
  String? photo;
  String? dateOfBirth;
  String? country;
  String? phoneNumber;
  String? createdAt;
  String? updatedAt;

  ProfileModel({
    this.id,
    this.name,
    this.photo,
    this.dateOfBirth,
    this.country,
    this.phoneNumber,
    this.createdAt,
    this.updatedAt,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['_id'] ?? json['id'],
      name: json['name'],
      photo: json['photo'],
      dateOfBirth: json['dateOfBirth'],
      country: json['country'],
      phoneNumber: json['phoneNumber'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }
}
