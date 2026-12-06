import 'dart:math';

typedef Item = ({int weight, int value});

int RmaxValue(List<Item> items, int remainingWeight, int index)
{
    if (index >= items.length || remainingWeight <= 0) {
      return 0;
    }
    final currentItem = items[index];
  
    // Choice 1: Skip the current item
    int withoutItem = RmaxValue(items, remainingWeight, index + 1);
  
    // Choice 2: Include the current item (if it fits)
    int withItem = 0;
    if (currentItem.weight <= remainingWeight) {
      withItem = currentItem.value +
          RmaxValue(items, remainingWeight - currentItem.weight, index + 1);
    }
  
    return max(withoutItem, withItem);
}

class Knapsack {
  int maxWeight;
  Knapsack({required this.maxWeight});
  int maxValue(List<Item> items)
  {
    return RmaxValue(items, this.maxWeight, 0);
  }
}
