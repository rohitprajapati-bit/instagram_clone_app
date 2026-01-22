part of 'navigation_bloc.dart';

abstract class NavigationEvent {}

class NavigationItemSelectedEvent extends NavigationEvent {
  final int index;
  NavigationItemSelectedEvent(this.index);
}

class NavigationPageSwiped extends NavigationEvent {
  final int index;
  NavigationPageSwiped(this.index);
}
