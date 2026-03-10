import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/weather_view_model.dart';
import 'widgets/weather_card.dart';
import 'widgets/forecast_list.dart';

class WeatherHomeScreen extends StatefulWidget {
  const WeatherHomeScreen({super.key});

  @override
  State<WeatherHomeScreen> createState() => _WeatherHomeScreenState();
}

class _WeatherHomeScreenState extends State<WeatherHomeScreen> {
  @override
  void initState() {
    super.initState();
    // Use addPostFrameCallback to trigger initial fetch after first build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WeatherViewModel>().fetchWeather("Accra");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("SkyCast Premium", style: TextStyle(fontWeight: FontWeight.w300, color: Colors.white70)),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () => context.read<WeatherViewModel>().refresh(),
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0F2027),
              Color(0xFF203A43),
              Color(0xFF2C5364),
            ],
          ),
        ),
        child: SafeArea(
          child: Consumer<WeatherViewModel>(
            builder: (context, vm, child) {
              if (vm.status == WeatherStatus.loading) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.cyanAccent),
                );
              }

              if (vm.status == WeatherStatus.error) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, color: Colors.redAccent, size: 60),
                      const SizedBox(height: 16),
                      Text(vm.errorMessage ?? "An error occurred", style: const TextStyle(color: Colors.white)),
                      ElevatedButton(
                        onPressed: () => vm.fetchWeather("Accra"),
                        child: const Text("Retry"),
                      )
                    ],
                  ),
                );
              }

              if (vm.status == WeatherStatus.loaded && vm.currentWeather != null) {
                return RefreshIndicator(
                  onRefresh: () => vm.refresh(),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        WeatherCard(weather: vm.currentWeather!),
                        const SizedBox(height: 40),
                        ForecastList(forecast: vm.forecast),
                      ],
                    ),
                  ),
                );
              }

              return const Center(child: Text("Welcome! Search for a city.", style: TextStyle(color: Colors.white)));
            },
          ),
        ),
      ),
    );
  }
}
