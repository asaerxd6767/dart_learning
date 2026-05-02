import 'node.dart';

class LinkedList1<T> {
  Node<T>? _head;
  Node<T>? _tail;
  Node<T>? get head => _head;
  Node<T>? get tail => _tail;

  void addFirst(T data) {
    Node<T> newnode = Node<T>(data);
    if (_head == null) {
      _tail = _head = newnode;
    } else {
      newnode.next = _head;
      _head = newnode;
    }
  }

  void deleteFirst() {
    if (_head == null) {
      throw Error();
    } else {
      _head = _head?.next as Node<T>?;
      if(_head == null){
        _tail = null;
      }
    }
  }

  void addLast(T data) {
    Node<T> newnode = Node<T>(data);
    if (_tail == null) {
      _head = _tail = newnode;
    } else {
      _tail!.next = newnode;
      _tail = newnode;
    }
  }

  void deleteLast() {
    if (_head == null) {
      throw Error();
    } else if (_head == _tail) {
      _head = _tail = null;
    } else {
      Node<T>? current = _head;
      while (current!.next != _tail) {
        current = current.next as Node<T>?;
      }
      current.next = null;
      _tail = current;
    }
  }

  void displayList() {
    Node<T>? current = _head;
    while(current != null) {
      print(current.data);
      current = current.next as Node<T>?;
    }
  }
}
