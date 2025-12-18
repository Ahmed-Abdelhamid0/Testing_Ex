
import 'package:flutter_testing/counter.dart';
import 'package:test/test.dart';

void main (){
group('value should be increment and decrement by 1 and start with 0', (){

  test('value should be 0',(){
   Counter counter = Counter();

   counter.value;

   expect(counter.value, 0);
  });
  
test('counter val should be decrement by 1', (){
    Counter counter =Counter();
    counter.decrementValue();

    expect(counter.value, -1);
  });


test('counter val should be increment by 1', (){
    Counter counter =Counter();
    counter.inccrementValue();

    expect(counter.value, 1);
  });


});
  
  
  

}