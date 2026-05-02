mixin EggLayer {
  void layEggs() {
    print('Plop plop');
  }
}
mixin Flyer {
  void fly() {
    print('Swoosh swoosh');
  }
}

abstract class Animal {
  bool isAlive = true;
  void eat();
  void move();
  @override
  String toString() {
    return "I'm a $runtimeType";
  }
}

class Platypus extends Animal with EggLayer implements Comparable<Platypus> {
  Platypus({this.weight = 0});

  @override
  void eat() {
    print('Munch munch');
  }

  @override
  void move() {
    print('Glide glide');
  }

  int weight;
  
  @override
  int compareTo(Platypus other) {
    return weight.compareTo(other.weight);
  }

  @override
  String toString() {
    return "Platypus(weight: $weight)";
  }
}

abstract class Bird {
  void fly();
  void layEggs();
}

class Robin extends Bird with Flyer, EggLayer {}
