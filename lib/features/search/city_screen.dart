import 'package:flutter/material.dart';
import 'package:weather/features/detail/detail_screen.dart';
import 'package:weather/features/search/city_service.dart';
import 'package:weather/models/city.dart';

class CitySearchScreen extends StatefulWidget {
  const CitySearchScreen({super.key});

  @override
  State<CitySearchScreen> createState() => _CitySearchScreenState();
}

class _CitySearchScreenState extends State<CitySearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  List<City> _allCities = [];
  List<City> _filteredCities = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    await CityDataService().loadCities();
    setState(() {
      _allCities = CityDataService.cities;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: TextField(
          controller: _searchController,
          onChanged: _onSearchChanged, // 입력할 때마다 필터링 함수 호출
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: '지역 검색 (예: 소공동)',
            hintStyle: TextStyle(color: Colors.grey),
            border: InputBorder.none,
          ),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _buildResultList(),
    );
  }

  void _onSearchChanged(String query) {
    if (query.isEmpty) {
      setState(() => _filteredCities = []);
      return;
    }

    final results = _allCities.where((city) {
      final searchTarget = "${city.sido} ${city.sgg} ${city.eupMyeon} ${city.ri}".toLowerCase();
      final input = query.toLowerCase();
      return searchTarget.contains(input);
    }).take(30).toList();

    setState(() {
      _filteredCities = results;
    });
  }

  Widget _buildResultList() {
    if (_searchController.text.isEmpty) {
      return const Center(child: Text("지역을 입력하세요.", style: TextStyle(color: Colors.grey)));
    }

    if (_filteredCities.isEmpty) {
      return const Center(child: Text("검색 결과가 없습니다.", style: TextStyle(color: Colors.grey)));
    }

    return ListView.builder(
      itemCount: _filteredCities.length,
      itemBuilder: (context, index) {
        final city = _filteredCities[index];
        return ListTile(
          title: Text("${city.sido} ${city.sgg} ${city.eupMyeon} ${city.ri}".trim(),
              style: const TextStyle(color: Colors.white)),
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              enableDrag: false,
              isDismissible: true,
              backgroundColor: Colors.transparent,
              builder: (context) {
                return WillPopScope(
                  onWillPop: () async => true,
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.9,
                    decoration: const BoxDecoration(
                      color: Color(0xFF1A1A1A), // 시트의 실제 배경색
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16), // 왼쪽 상단
                        topRight: Radius.circular(16), // 오른쪽 상단
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    // child: WeatherDetailScreen(city: city, isPreview: true),
                    child: WeatherDetailScreen(city: city, isPreview: true,),
                  ),
                );
              }
            );
          },
        );
      },
    );
  }
}