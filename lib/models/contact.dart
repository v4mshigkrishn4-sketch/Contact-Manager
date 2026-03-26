class Contact {
  String name;
  String phone;
  bool isFav;

  Contact({required this.name, required this.phone, this.isFav = false});

  Contact copyWith({String? name, String? phone, bool? isFav}) {
    return Contact(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      isFav: isFav ?? this.isFav,
    );
  }
}
