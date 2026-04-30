import 'dart:ui';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled16/core/router/app_router.gr.dart';
import 'package:untitled16/feature/api_test/models/weather_model.dart';
import 'package:untitled16/feature/splash_page/mixins/notification_mixin.dart';

import '../../../core/api/api_client.dart';
@RoutePage(name: 'SplashPageRoute')
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});


  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with NotificationMixin {
  WeatherModel? weatherModel;
  bool  isLoading = false;

  final repo = WeatherRepository();

  @override
  void initState() {
    super.initState();
    loadWeather();
  }
  Future<void> loadWeather() async{
    setState(() {
      isLoading=true;
    });
    try {
      weatherModel = await repo.getWeather("Tashkent");
      print('------ ${weatherModel}');
    }
    catch (e){
      print(e);
    } finally {
      setState(() {
        isLoading=false;
      }); } }
  Widget build(BuildContext context) {
    if(isLoading){
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(),),
      );
    }
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF47BFDF), Color(0xFF4A91FF)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.location_on_sharp, color: Colors.white),
                  ),
                  Text(
                    '${weatherModel?.city } ',
                    style: GoogleFonts.overpass(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 120),
                  IconButton(
                    onPressed: () {
                      showNotification(context);
                      context.router.maybePop();
                    },
                    icon: Icon(Icons.notifications, color: Colors.white),
                  ),
                ],
              ),
              SizedBox(height: 60),
              SizedBox(
                width: 200,
                height: 150,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      top: 0,
                      left: 50,
                      child: Image.asset(
                        'assets/image/sun.png',
                        width: 50,
                        height: 80,
                      ),
                    ),
                    Positioned(
                      child: Image.asset('assets/image/union.png', width: 180),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    height: 353,
                    width: 353,
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(51),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.white.withOpacity(0.3)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Today, 12 September',
                            style: GoogleFonts.overpass(
                              fontSize: 18,
                              fontWeight: FontWeight.normal,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.only(left: 68),
                            child: Text(
                             '${weatherModel?.temp}',
                              style: GoogleFonts.overpass(
                                fontSize: 100,
                                height: 1.0,
                                fontWeight: FontWeight.w300,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withAlpha(40),
                                    offset: Offset(4, 10),
                                    blurRadius: 20,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Cloudy',
                            style: GoogleFonts.overpass(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 24),
                          Padding(
                            padding: EdgeInsets.only(left: 40),
                            child: Row(
                              children: <Widget>[
                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.air, color: Colors.white),
                                ),
                                SizedBox(width: 15),
                                Text(
                                  'Wind',
                                  style: GoogleFonts.overpass(
                                    fontSize: 18,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 20),
                                Text(
                                  '|',
                                  style: GoogleFonts.overpass(
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 20),
                                Text(
                                  '10 km/h',
                                  style: GoogleFonts.overpass(
                                    fontSize: 18,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 40),
                            child: Row(
                              children: <Widget>[
                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(
                                    Icons.water_drop_outlined,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 15),
                                Text(
                                  'Hum',
                                  style: GoogleFonts.overpass(
                                    fontSize: 18,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 20),
                                Text(
                                  '|',
                                  style: GoogleFonts.overpass(
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 25),
                                Text(
                                  '54 %',
                                  style: GoogleFonts.overpass(
                                    fontSize: 18,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),

                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12,),
              GestureDetector(
                onTap: () {
                  context.router.push(DashboardPageRoute());
                },
                child: Container(
                  height: 64,
                  width: 240,
                  padding: EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(20),
                        blurRadius: 20,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[

                      Text(

                        'Forecast report',
                        style: GoogleFonts.overpass(
                          fontSize: 18,
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(width: 12,),
                      Icon(Icons.keyboard_arrow_up_outlined)
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
