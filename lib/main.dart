import 'package:data_flows_dev_test/features/home/presentation/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'features/home/data/apis/home_api.dart';
import 'features/mall/data/apis/products_api.dart';
import 'features/mall/presentation/mall_screen.dart';

void main() {
  runApp(const ProviderScope(
    child: MyApp(),
  ),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Data Flow Dev Test",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false
      ),
      home: const DataFlowApp(),
    );
  }
}

class DataFlowApp extends ConsumerStatefulWidget {

  const DataFlowApp({Key? key}) : super(key: key);

  @override
  ConsumerState<DataFlowApp> createState() => _DataFlowAppState();
}

class _DataFlowAppState extends ConsumerState<DataFlowApp> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    HomeScreen(),
    MallScreen(),
  ];

  void _onItemTapped(int index) {
    if (index < 2) {
      if (_selectedIndex == index) {
        return;
      }
      if (_selectedIndex == 0) {
        ref.read(homeApisProvider.notifier).getHomeData();
      }
      else if (_selectedIndex == 1) {
        ref.read(productApisProvider.notifier).getProducts();
      }
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Column(children: [Image.asset(_selectedIndex == 0 ? 'assets/images/Nav Icon - Home Green.png' : 'assets/images/Nav Icon - Home.png'
                , width: 24, height: 24),
              SizedBox(height: 5),
              Text('Home', style: TextStyle(
                fontSize: 12,
                color: _selectedIndex == 0 ? Color(0xFF4b6a5d) : Color(
                    0xFFcbcbcb),
              ),)
            ]),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Column(children: [
              Image.asset(_selectedIndex == 1
                  ? 'assets/images/Nav Icon - Mall Green.png'
                  : 'assets/images/Nav Icon - Mall.png'
                  , width: 24, height: 24),
              SizedBox(height: 5),
              Text('MALL', style: TextStyle(
                fontSize: 12,
                color: _selectedIndex == 1 ? Color(0xFF4b6a5d) : Color(
                    0xFFcbcbcb),
              ),)
            ]),
            label: '',
          ),
          BottomNavigationBarItem(
              icon: Column(children: [
                Image.asset('assets/images/Nav Icon - Discover.png'
                    , width: 24, height: 24),
                SizedBox(height: 5),
                Text('DISCOVERY', style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFFcbcbcb),
                ),)
              ]),
              label: ''
          ),
          BottomNavigationBarItem(
            icon: Column(children: [
              Image.asset('assets/images/Nav Icon - Inbox.png'
                  , width: 24, height: 24),
              SizedBox(height: 5),
              Text('INBOX', style: TextStyle(
                fontSize: 12,
                color: Color( 0xFFcbcbcb),
              ),)
            ]),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Column(children: [
              Image.asset('assets/images/Nav Icon - Account.png'
                  , width: 24, height: 24),
              SizedBox(height: 5),
              Text('ACCOUNT', style: TextStyle(
                fontSize: 12,
                color: Color( 0xFFcbcbcb),
              ),)
            ]),
            label: '',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
      )
      ,
    );
  }
}
