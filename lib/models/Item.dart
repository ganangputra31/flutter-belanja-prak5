class Item {
  final String name;
  final int price;
  final String image; // Menambahkan atribut gambar
  final int stock; // Menambahkan atribut stok
  final double rating; // Menambahkan atribut rating

  Item({
    required this.name,
    required this.price,
    required this.image,
    required this.stock,
    required this.rating,
  });
}
