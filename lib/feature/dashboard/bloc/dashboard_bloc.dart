import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../api_test/repository/weather_repository.dart';


part 'dashboard_event.dart';

part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final WeatherRepository repository;

  DashboardBloc(this.repository) : super(DashboardInitial()) {
    on<WeatherPageOpened>(_onWeatherPageOpened);
  }

  Future<void> _onWeatherPageOpened(
    WeatherPageOpened event,
    Emitter<DashboardState> emit,
  ) async {
    emit(DashboardLoading());
    try {
      final weather = await repository.getWeather('Tokio');
      emit(DashboardSuccess(weather.temp, 'Tokio',weather.date));
    } catch (e) {
      emit(DashboardError('Something went wring'));
    }
  }
}
