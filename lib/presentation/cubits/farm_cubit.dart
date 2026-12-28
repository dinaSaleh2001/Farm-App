
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:farmapp/presentation/cubits/FarmState.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

//part 'farm_state.dart';

/// Passed at build time, see "Getting Started" in the README.
const String openWeatherApiKey = String.fromEnvironment('OPENWEATHER_API_KEY');

class FarmCubit extends Cubit<FarmState> {
  FarmCubit() : super(FarmInitial());

  final String weatherUrl =
      "https://api.openweathermap.org/data/2.5/weather?lat=30.0444&lon=31.2357&appid=$openWeatherApiKey&units=metric";

  Future<void> fetchFarmData() async {
    emit(FarmLoading());
    try {
      final response = await http.get(Uri.parse(weatherUrl));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final double temperature = data['main']['temp'];
 final weatherIcon = data['weather'][0]['icon'] ?? '01d';        emit(FarmLoaded(
            temperature: temperature, data,weatherIcon));
      } else {
        emit(FarmError(message: "Failed to load weather data"));
      }
    } catch (e) {
      emit(FarmError(message: "Error: $e"));
    }
  }
}
