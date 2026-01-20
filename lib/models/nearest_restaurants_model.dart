class NearestRestaurantsModel {
  int? id;
  List<String>? images;
  String? distance;
  String? name;
  String? description;
  String? contactEmail;
  String? address;
  String? verificationStatus;
  String? location;
  String? createdAt;
  String? updatedAt;
  String? source;
  List<String>? cuisine;
  bool? isHalalCertified;
  dynamic user;
  List<dynamic>? services;
  dynamic certifications;
  bool? isFav;

  NearestRestaurantsModel({
    this.id,
    this.images,
    this.distance,
    this.name,
    this.description,
    this.contactEmail,
    this.address,
    this.verificationStatus,
    this.location,
    this.createdAt,
    this.updatedAt,
    this.source,
    this.cuisine,
    this.isHalalCertified,
    this.user,
    this.services,
    this.certifications,
    this.isFav,
  });

  NearestRestaurantsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    images = json['images'] != null ? List<String>.from(json['images']) : null;
    distance = json['distance'];
    name = json['name'];
    description = json['description'];
    contactEmail = json['contact_email'];
    address = json['address'];
    verificationStatus = json['verification_status'];
    location = json['location'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    isFav = json['is_favourite'];
    source = json['source'];
    cuisine =
        json['cuisine'] != null ? List<String>.from(json['cuisine']) : null;
    isHalalCertified = json['is_halal_certified'];
    user = json['user'];
    services = json['services'];
    certifications = json['certifications'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'images': images,
      'distance': distance,
      'name': name,
      'description': description,
      'contact_email': contactEmail,
      'address': address,
      'verification_status': verificationStatus,
      'location': location,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'source': source,
      'cuisine': cuisine,
      'is_halal_certified': isHalalCertified,
      'user': user,
      'services': services,
      'certifications': certifications,
    };
  }
}
