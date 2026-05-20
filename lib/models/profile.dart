class Profile {
  final String name;
  final String jobTitle;
  final String profileImageUrl;
  final String email;
  final String phone;
  final String address;

  Profile({
    required this.name,
    required this.jobTitle,
    required this.profileImageUrl,
    required this.email,
    required this.phone,
    required this.address,
  });
  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      name: json['name'] ?? 'Unknown Name',
      jobTitle: json['designation'] ?? 'Unknown Designation',
      profileImageUrl: json['imageUrl'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      address: json['address'] ?? ' ',
    );
  }
}