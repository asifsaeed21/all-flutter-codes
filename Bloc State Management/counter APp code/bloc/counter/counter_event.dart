import'package:equatable/equatable.dart';
abstract class CounterEvent extends Equatable{// act as a base class   they can not be initalized
const CounterEvent();
  @override
  List<Object> get props => [];

}
class IncrementCounter extends CounterEvent{}

class DecrementCounter extends CounterEvent{}