import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:untitled16/core/api/api_client.dart';

part 'splash_event.dart';

part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final WeatherRepository repository;


  SplashBloc(this.repository) : super(SplashInitial()) {
    on<ForecastReportPress>(_onForecastReportPress);
  }

  Future<void> _onForecastReportPress(ForecastReportPress event,
      Emitter<SplashState> emit,) async {
    emit(SplashLoading());

    try {
      final weather = await repository.getWeather('Tokio');

        emit(SplashSuccess(weather.temp,'Tokio'));
      }

    catch (e) {
      emit(SplashError(e.toString()));
    }
  }
}
