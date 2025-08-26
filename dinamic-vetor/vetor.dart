class DynamicVector<T> {
  List<T?> _data;
  int _size = 0;

  DynamicVector([int initialCapacity = 4])
      : assert(initialCapacity >= 1, 'Initial capacity must be at least 1'),
        _data = List<T?>.filled(initialCapacity, null, growable: false);

  int size() => _size;

  bool isEmpty() => _size == 0;

  int capacity() => _data.length;

  T operator [](int index) {
    if (index < 0 || index >= _size) {
      throw RangeError.index(index, this, 'index', null, _size);
    }
    return _data[index] as T;
  }

  void operator []=(int index, T value) {
    if (index < 0 || index >= _size) {
      throw RangeError.index(index, this, 'index', null, _size);
    }
    _data[index] = value;
  }

  void add(T value) {
    _ensureCapacity(_size + 1);
    _data[_size] = value;
    _size++;
  }

  void insert(int index, T value) {
    if (index < 0 || index > _size) {
      throw RangeError.index(index, this, 'index', null, _size + 1);
    }
    _ensureCapacity(_size + 1);
    for (int i = _size; i > index; i--) {
      _data[i] = _data[i - 1];
    }
    _data[index] = value;
    _size++;
  }

  T removeAt(int index) {
    if (index < 0 || index >= _size) {
      throw RangeError.index(index, this, 'index', null, _size);
    }
    final removedValue = _data[index] as T;
    for (int i = index; i < _size - 1; i++) {
      _data[i] = _data[i + 1];
    }
    _data[_size - 1] = null;
    _size--;
    return removedValue;
  }

  void clear() {
    for (int i = 0; i < _size; i++) {
      _data[i] = null;
    }
    _size = 0;
  }

  int indexOf(T value) {
    for (int i = 0; i < _size; i++) {
      if (_data[i] == value) return i;
    }
    return -1;
  }

  bool contains(T value) => indexOf(value) != -1;

  @override
  String toString() {
    final elements = <String>[];
    for (int i = 0; i < _size; i++) {
      elements.add(_data[i].toString());
    }
    return '[${elements.join(', ')}]';
  }

  void _ensureCapacity(int minCapacity) {
    if (_data.length >= minCapacity) return;
    int newCapacity = _data.length;
    while (newCapacity < minCapacity) {
      newCapacity *= 2;
    }
    final newList = List<T?>.filled(newCapacity, null, growable: false);
    for (int i = 0; i < _size; i++) {
      newList[i] = _data[i];
    }
    _data = newList;
  }
}

void main() {
  // Testing with int
  final intVector = DynamicVector<int>();
  print('Empty intVector: $intVector');
  print('Initial capacity: ${intVector.capacity()}');
  print('Is empty? ${intVector.isEmpty()}');

  intVector.add(10);
  intVector.add(20);
  intVector.add(30);
  intVector.add(40);
  print('After adding 4 elements: $intVector');
  print('Capacity: ${intVector.capacity()}');

  intVector.add(50); // Should double capacity
  print('After adding 5th element: $intVector');
  print('Capacity: ${intVector.capacity()}');

  intVector.insert(2, 25);
  print('After inserting 25 at position 2: $intVector');

  print('Element at position 3: ${intVector[3]}');
  intVector[3] = 35;
  print('After updating position 3 to 35: $intVector');

  print('Index of 25: ${intVector.indexOf(25)}');
  print('Contains 40? ${intVector.contains(40)}');
  print('Contains 99? ${intVector.contains(99)}');

  print('Removing element at position 1: ${intVector.removeAt(1)}');
  print('After removal: $intVector');

  intVector.clear();
  print('After clearing: $intVector');
  print('Is empty? ${intVector.isEmpty()}');
  print('Capacity after clearing: ${intVector.capacity()}');

  // Testing with String
  final stringVector = DynamicVector<String>(2);
  stringVector.add('a');
  stringVector.add('b');
  stringVector.add('c');
  print('\nstringVector: $stringVector');
  stringVector.insert(1, 'x');
  print('After inserting "x" at position 1: $stringVector');
  print('Removing position 2: ${stringVector.removeAt(2)}');
  print('After removal: $stringVector');
  print('Index of "x": ${stringVector.indexOf('x')}');
  print('Contains "b"? ${stringVector.contains('b')}');
  stringVector.clear();
  print('After clearing: $stringVector');
}