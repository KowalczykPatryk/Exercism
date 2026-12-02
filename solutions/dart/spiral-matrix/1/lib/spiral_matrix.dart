
// Matrix can be think of as a board 
// on which there is 4 possible directions to move
// [(0, 1), (1, 0), (0, -1), (-1, 0)]
// The decision when to change direction to the next
// can be encoded using two approaches:
// - storing 4 limiting variables: top, bottom, left, right | and then restrict them
// - limiting variables are matrix size and already visited fields (fields that are not 0 for example)

// in dart there is no tuple type
// There is sth similar: Record
// Syntax:
// (String, int) user = ('Alice', 30);
// print(user.$1); Alice

// ({String name, int age}) user = (name: 'Bob', age: 25);
// print(user.name);

// (String, {int age}) mixed = ('Charlie', age: 40);
// print(mixed.$1);
// print(mixed.age);

// (double, double) getCoordinates() {
//   return (50.0647, 19.9450);
// }
// var (lat, lng) = getCoordinates();

// typedef Point = (int x, int y);
// Point origin = (0, 0);

typedef Direction = (int dx, int dy);

class SpiralMatrix {
  int size;
  List<Direction> directions = [(0, 1), (1, 0), (0, -1), (-1, 0)];
  late List<List<int>> matrix;
  SpiralMatrix(this.size)
  {
      this.matrix = List.generate(
        this.size,
        (_) => List.filled(this.size, 0),
      );
  }
  static List<int> moveInDirection(List<int> from, Direction direction)
  {
    return [from[0]+direction.$1, from[1]+direction.$2];
  }
  bool illegalPosition(List<int> position)
  {
    if (position[0] < 0 || position[0] >= this.size || position[1] < 0 || position[1] >= this.size)
    {
      return true;
    }
    if (this.matrix[position[0]][position[1]] != 0)
    {
      return true;
    }
    return false;
  }
  List toList()
  {
    if (this.size == 0) return [];
    if (this.size == 1) return [[1]];
    int i = 1;
    int directionIdx = 0;
    List<int> position = [0,0];
    this.matrix[position[0]][position[1]] = i;
    i++;
    while(i <= this.size*this.size)
    {
      if (illegalPosition(moveInDirection(position, directions[directionIdx])))
      {
        directionIdx++;
        if (directionIdx >= directions.length)
        {
          directionIdx = 0;
        }
      }
      position = moveInDirection(position, directions[directionIdx]);
      this.matrix[position[0]][position[1]] = i;
      i++;
    }
    return this.matrix;
  }
}
