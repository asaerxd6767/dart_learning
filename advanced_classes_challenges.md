# Advanced Classes Challenges - Dart Apprentice

Congratulations on finishing the **Advanced Classes** section! Here are four challenges designed to test your knowledge of Mixins, Extensions, Generics, and Operator Overloading.

---

## Challenge 1: The Generic Storage
**Topic:** Generics

Create a class called `Storage<T>` that can hold a list of items of any type.
- The class should have a private list `_items`.
- Add a method `addItem(T item)` to add an item to the list.
- Add a method `getItem(int index)` that returns the item at a specific index.
- Add a getter `totalItems` that returns the count of items in the storage.

### Solution Steps
1. Define the class using the generic syntax `class Storage<T>`.
2. Initialize a private list `final List<T> _items = [];`.
3. Implement `addItem(T item)` to call `_items.add(item)`.
4. Implement `getItem(int index)` to return `_items[index]`.
5. Implement the getter `int get totalItems => _items.length;`.

---

## Challenge 2: The Precision Extension
**Topic:** Extensions

Create an extension on the `double` type called `Precision`.
- Add a method `roundTo(int places)` that returns the double rounded to the specified number of decimal places.
- Example: `3.14159.roundTo(2)` should return `3.14`.

### Solution Steps
1. Define the extension: `extension Precision on double`.
2. Inside the extension, create the `roundTo(int places)` method.
3. Use the formula: `(this * pow(10, places)).round() / pow(10, places)`.
4. (Note: You'll need to import `dart:math` for the `pow` function).

---

## Challenge 3: Mixin for Logging
**Topic:** Mixins

Create a mixin called `Logger`.
- It should have a method `log(String message)`.
- The method should print the message along with the name of the class using it (use `runtimeType`).
- Create a class `Database` that uses this mixin and has a `save()` method that calls `log()`.

### Solution Steps
1. Define the mixin: `mixin Logger`.
2. Implement `log(String message)` using `print('[$runtimeType]: $message');`.
3. Define the class `class Database with Logger`.
4. Inside `Database`, create `save()` and call `log('Data saved successfully');`.

---

## Challenge 4: Operator Overloading for Money
**Topic:** Operator Overloading

Create a `Money` class to represent currency.
- It should have `amount` (int, representing cents) and `currency` (String, e.g., 'USD').
- Overload the `+` operator so you can add two `Money` objects together.
- **Important:** If the currencies are different, throw an `ArgumentError`.

### Solution Steps
1. Define the class `Money` with `final int amount;` and `final String currency;`.
2. Add a constructor.
3. Implement the `+` operator: `Money operator +(Money other)`.
4. Check if `currency == other.currency`.
5. If they match, return a new `Money` object with the summed amounts.
6. If they don't match, `throw ArgumentError('Currencies do not match');`.

---

## Bonus Challenge: Enhanced Enums
**Topic:** Enums

Create an enhanced enum called `NetworkState`.
- It should have values: `loading`, `success`, and `error`.
- Each value should have a `String description`.
- Add a getter `isFinalState` that returns `true` for `success` and `error`, but `false` for `loading`.

### Solution Steps
1. Define the enum: `enum NetworkState`.
2. Add the field `final String description;`.
3. Create a `const` constructor to initialize the description.
4. Assign descriptions to each value (e.g., `loading('Fetching data...')`).
5. Implement the getter `bool get isFinalState => this != NetworkState.loading;`.
