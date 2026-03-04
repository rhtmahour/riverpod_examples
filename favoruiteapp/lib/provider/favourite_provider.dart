import 'package:favoruiteapp/model/item.dart';
import 'package:favoruiteapp/provider/favourite_states.dart';
import 'package:flutter_riverpod/legacy.dart';

final favouriteProvider =
    StateNotifierProvider<FavouriteNotifier, FavouriteStates>((ref) {
      return FavouriteNotifier();
    });

class FavouriteNotifier extends StateNotifier<FavouriteStates> {
  FavouriteNotifier()
    : super(FavouriteStates(allItems: [], filteredItems: [], search: ''));

  void addItem() {
    List<Item> item = [
      Item(name: "macbook", id: 1, favourite: true),
      Item(name: "Iphone16", id: 2, favourite: false),
      Item(name: "SamsungGalaxy", id: 3, favourite: true),
      Item(name: "MotorolaEdge", id: 4, favourite: false),
      Item(name: "Vivov15", id: 5, favourite: true),
      Item(name: "Iphone17pro", id: 6, favourite: false),
      Item(name: "GooglePixel", id: 7, favourite: true),
      Item(name: "OnePlus", id: 8, favourite: true),
    ];
    state = state.copyWith(
      allItems: item.toList(),
      filteredItems: item.toList(),
    );
  }

  void filterList(String search) {
    state = state.copyWith(filteredItems: _filterItems(state.allItems, search));
  }

  void favourite(String options) {
    state = state.copyWith(
      filteredItems: _favouriteItems(state.allItems, options),
    );
  }

  List<Item> _favouriteItems(List<Item> items, String options) {
    if (options == 'All') {
      return items;
    } else if (options == 'Favourite') {
      return items.where((item) => item.favourite).toList();
    } else {
      return items
          .where(
            (items) => items.name.toLowerCase().contains(options.toLowerCase()),
          )
          .toList();
    }
  }

  List<Item> _filterItems(List<Item> items, String search) {
    if (search.isEmpty) {
      return items;
    } else {
      return items
          .where(
            (items) => items.name.toLowerCase().contains(search.toLowerCase()),
          )
          .toList();
    }
  }
}
