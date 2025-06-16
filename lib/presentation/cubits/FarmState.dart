import 'package:equatable/equatable.dart';

abstract class FarmState extends Equatable {
  const FarmState();

  @override
  List<Object> get props => [];
}

class FarmInitial extends FarmState {}

class FarmLoading extends FarmState {}

class FarmLoaded extends FarmState {
  final Map<String, dynamic> farmData;
  final double temperature;
  final String weatherIcon;
 

   FarmLoaded(
    this.farmData,
     this.weatherIcon,  
      {required this.temperature,
     });

  @override
  List<Object> get props => [temperature];
}

class FarmError extends FarmState {
  final String message;

  const FarmError({required this.message});

  @override
  List<Object> get props => [message];
}
