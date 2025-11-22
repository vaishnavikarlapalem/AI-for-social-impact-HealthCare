class UserModel {
	final String id;
	final String name;
	final String email;
	final String phone;
	final String? photoUrl;   // optional
	final String? address;    // optional

	UserModel({
		required this.id,
		required this.name,
		required this.email,
		required this.phone,
		this.photoUrl,
		this.address,
	});

	// Convert UserModel → Map (for saving or API)
	Map<String, dynamic> toMap() {
		return {
			'id': id,
			'name': name,
			'email': email,
			'phone': phone,
			'photoUrl': photoUrl,
			'address': address,
		};
	}

	// Convert Map → UserModel
	factory UserModel.fromMap(Map<String, dynamic> map) {
		return UserModel(
			id: map['id'] ?? '',
			name: map['name'] ?? '',
			email: map['email'] ?? '',
			phone: map['phone'] ?? '',
			photoUrl: map['photoUrl'],
			address: map['address'],
		);
	}
}
