import 'package:flutter_bloc/flutter_bloc.dart';

// Eventos
sealed class CounterEvent {}

// Implementación de eventos

//  - Evento para incrementar el contador
final class IncrementEvent extends CounterEvent {}

// - Evento para decrementar el contador
final class DecrementEvent extends CounterEvent {}

// Implementación del Bloc

class CounterBloc extends Bloc<CounterEvent, int> {
  CounterBloc() : super(0) {
    on<IncrementEvent>((event, emit) {
      // Logica para incrementar el contador
      final newValue = state + 1;
      emit(newValue);
    });

    on<DecrementEvent>((event, emit) {
      // Logica para decrementar el contador
      final newValue = state - 1;
      emit(newValue);
    });
  }
}
