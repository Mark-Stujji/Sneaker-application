class   Product{

  final String name;
  final String price;
  final String size;
  final String description;
  final String category;
  final List<String>images;



  Product({
    required this.name,
    required this.price,
    required this.size,
    required this.description,
    required this.category,
    required this.images


   });
  Product copyWith({String? size}) {
    return Product(
      name: name,
      price: price,
      size: size ?? this.size,
      description: description,
      category: category,
      images: images,
    );
  }












}