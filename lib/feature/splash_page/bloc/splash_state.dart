part of 'splash_bloc.dart';

@immutable
sealed class SplashState {}

final class SplashInitial extends SplashState {}
class SplashLoading extends SplashState{}
class SplashError extends SplashState{
  SplashError(this.texterror);
  final String texterror;

}
class SplashSuccess extends SplashState{
  SplashSuccess(this.temp,this.city);
  final int temp;
  final String city;
}


