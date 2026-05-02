/*
Create a class called `Storage<T>` that can hold a list of items of any type.
- The class should have a private list `_items`.
- Add a method `addItem(T item)` to add an item to the list.
- Add a method `getItem(int index)` that returns the item at a specific index.
- Add a getter `totalItems` that returns the count of items in the storage.
 */

import 'dart:math';

class Storage<T> {
  final List<T> _items = [];

  void addItem(T item) {
    _items.add(item);

    print('The item $item has been added!');
  }

  T getItem(int index) {
    if(index < 0 || index >= _items.length){
      throw RangeError('Index out of bounds');
    }
    return _items[index];
  }

  int get totalItems => _items.length;
}


/*
Create an extension on the `double` type called `Precision`.
- Add a method `roundTo(int places)` that returns the double rounded to the specified number of decimal places.
- Example: `3.14159.roundTo(2)` should return `3.14`.
*/

extension Precision on double {
  double roundTo(int places) {
    return (this * pow(10, places)).round() / pow(10, places);
  }
}

/*
Create a mixin called `Logger`.
- It should have a method `log(String message)`.
- The method should print the message along with the name of the class using it (use `runtimeType`).
- Create a class `Database` that uses this mixin and has a `save()` method that calls `log()`.
*/

mixin Logger {
  void log1(String message) {
    print('$runtimeType: $message');
  }
}

class Database with Logger {
  void save() {
    String message = 'Data saved';
    log1(message);
  }
}

/*
Create a `Money` class to represent currency.
- It should have `amount` (int, representing cents) and `currency` (String, e.g., 'USD').
- Overload the `+` operator so you can add two `Money` objects together.
- **Important:** If the currencies are different, throw an `ArgumentError`.
*/

class Money {
  final int amount;
  final String currency;

  Money({required this.amount, required this.currency});

  Money operator +(Money other) {
    if (currency != other.currency) {
      throw ArgumentError('Currencies do not match');
    }
    return Money(amount: amount + other.amount, currency: currency);
  }
}

/*
Create an enhanced enum called `NetworkState`.
- It should have values: `loading`, `success`, and `error`.
- Each value should have a `String description`.
- Add a getter `isFinalState` that returns `true` for `success` and `error`, but `false` for `loading`.
*/

enum NetworkState {
  loading, success, error;

  String get description => switch(this) {
    NetworkState.loading => 'The network is loading...',
    NetworkState.success => 'The network is successful...',
    NetworkState.error => 'The network is error...',
  };

  bool get isFinalState => this == NetworkState.success || this == NetworkState.error;
}