class Animal {
  void sound() {
    print("animal with soung");
  }
}

class Dog extends Animal {
  @override
  void sound() {
    print("wan wan");
  }
}

void main() {
  Dog dog = Dog();
  dog.sound();
}