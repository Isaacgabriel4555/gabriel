import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather/weather.dart';

import 'consts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final WeatherFactory _wf = WeatherFactory(OPENWEATHER_API_KEY);

  Weather? _weather;

  @override
  void initState() {
    super.initState();
    _wf.currentWeatherByCityName('Lagos').then((w) {
      setState(() {
        _weather = w;
        print("The weather: $_weather");
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _buildUI());
  }

  Widget _buildUI() {
    if (_weather == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return SizedBox(
      width: MediaQuery
          .sizeOf(context)
          .width,
      height: MediaQuery
          .sizeOf(context)
          .height,
      child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _locationHeader(),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.08,
            ),
            _dateTimeInfo(),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.05,),
            _weatherIcon(),
          ]
      ),
    );
  }

  Widget _locationHeader() {
    return Text(_weather?.areaName ?? '',
      style: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 20
      ),
    );
  }
  Widget _dateTimeInfo(){
    DateTime now = _weather!.date!;
    print("This is now date: $now");
    return Column(
      children: [
        Text (DateFormat('h:mm a').format(now),
          style: TextStyle(
            fontSize: 35,

          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text (DateFormat.yMMMEd().format(now),
              style: const TextStyle(
                  fontWeight: FontWeight.w700
              ),
            ),
          ],
        )
      ],
    );
  }
  Widget _weatherIcon(){
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,

      children: [
        if(_weather?.weatherMain != null && _weather?.weatherMain == "Clouds")...[
          Image.asset("assets/images/rain.jpg", height: 40, width: 40,)
        ]

      ],
    );
  }
}