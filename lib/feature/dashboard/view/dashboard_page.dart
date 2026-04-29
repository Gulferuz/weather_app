import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:untitled16/feature/api_test/models/weather_model.dart';

import '../../api_test/repository/weather_repository.dart';
import 'package:intl/intl.dart';

@RoutePage(name: 'DashboardPageRoute')
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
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
                children: <Widget>[
                  IconButton(
                    onPressed: () {
                      context.router.pop();
                    },
                    icon: Icon(Icons.arrow_back_ios, color: Colors.white),
                  ),
                  Text(
                    'Back',
                    style: GoogleFonts.overpass(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.settings, color: Colors.white),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      'Today',
                      style: GoogleFonts.overpass(
                        fontSize: 24,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      DateFormat('MMMM, d').format(weatherModel!.date),
                      style: GoogleFonts.overpass(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 27,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 70,
                      margin: EdgeInsets.only(right: 10),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(44),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Text(
                            '${weatherModel?.temp ?? "__"}°',
                            style: GoogleFonts.overpass(
                              fontSize: 10,
                              fontWeight: FontWeight.normal,
                              color: Colors.white,
                            ),
                          ),
                          Spacer(),
                          // SizedBox(height: 5,),
                          Image.asset('assets/image/union.png'),
                          Spacer(),
                          Text(
                            '${weatherModel?.date.hour}:${weatherModel?.date.minute}',
                            style: GoogleFonts.overpass(
                              fontSize: 12,
                              fontWeight: FontWeight.normal,
                              color: Colors.white,
                            ),
                          ),
                          // child: Image.asset('assets/image/cloudsun.png',width: 28,)),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      'Next Forecast',
                      style: GoogleFonts.overpass(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.calendar_month_rounded,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: 7,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.only(bottom: 5),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(44),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            DateFormat('MMMM, d').format(weatherModel!.date),
                            style: GoogleFonts.overpass(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Image.asset(
                            'assets/image/union.png',
                            width: 30,
                            height: 30,
                          ),
                          Text(
                            '${weatherModel?.temp}',
                            style: GoogleFonts.overpass(
                              fontSize: 18,
                              fontWeight: FontWeight.normal,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  IconButton(onPressed: () {}, icon: Icon(Icons.sunny,color: Colors.white,)),
                  Text('AccuWeather',style: GoogleFonts.overpass(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                      color: Colors.white
                  ),)
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
