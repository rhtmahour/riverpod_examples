//how to create the instance of the item class
Item item1 = Item(name: 'googlepixel', id: 1, favourite: false);
//change the name and id of the item1 instance and make it favourite using copywith method
final name = item1.copyWith(name: 'iphone17');

class Item {
  final String name;
  final int id;
  final bool favourite;

  Item({required this.name, required this.id, required this.favourite});

  Item copyWith({String? name, int? id, bool? favourite}) {
    return Item(
      name: name ?? this.name,
      id: id ?? this.id,
      favourite: favourite ?? this.favourite,
    );
  }
}
