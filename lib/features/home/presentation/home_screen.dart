import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/apiState.dart';
import '../../../core/constants/colours.dart';
import '../../../core/constants/textStyles.dart';
import '../data/apis/home_api.dart';
import '../data/state/home_state.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(homeApisProvider.notifier).getHomeData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final HomeState homeState = ref.watch(homeApisProvider);

    return SafeArea(child: Scaffold(
      backgroundColor: Colors.white,
      body: homeState.statusState == ApiState.loading
            ? Center(child: const CircularProgressIndicator())
            : homeState.statusState == ApiState.error
            ? Center(child: Text('Error: ${homeState.error}'))
            : SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 0.0,
                        vertical: 15.0,
                      ),
                      color: AppColors.topHomeColor,
                      child: Column(
                        children: [
                          Center(
                            child: Text(
                              'LOGO',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              const Expanded(
                                child: Divider(
                                  color: Colors.white,
                                  thickness: 1,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10.0,
                                ),
                                child: Text(
                                  'Next Appointment',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const Expanded(
                                child: Divider(
                                  color: Colors.white,
                                  thickness: 1,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/images/Icon - Calender.png',
                                width: 16,
                                height: 16,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                homeState.userData?.nextAppointment.date ?? '',
                                style: appTextStyles.appointment,
                              ),
                              const SizedBox(width: 10),
                              Image.asset(
                                'assets/images/Icon -Clock.png',
                                width: 16,
                                height: 16,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                homeState.userData?.nextAppointment.time ?? '',
                                style: appTextStyles.appointment,
                              ),
                              const SizedBox(width: 10),
                              Image.asset(
                                'assets/images/Icon -Location.png',
                                width: 16,
                                height: 16,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                homeState.userData?.nextAppointment.location ??
                                    '',
                                style: appTextStyles.appointment,
                              ),
                              const SizedBox(width: 5),
                              Image.asset(
                                'assets/images/Icon -Arrow.png',
                                width: 32,
                                height: 32,
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Container(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                            ),
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25.0),
                              color: Colors.white,
                            ),
                            child: Row(
                              mainAxisAlignment: .spaceEvenly,
                              crossAxisAlignment: .center,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'CREDIT',
                                      style: appTextStyles.userPointHL,
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      'RM ${homeState.userData?.credit ?? 0.00}',
                                      style: appTextStyles.userPointValue,
                                    ),
                                  ],
                                ),
                                VerticalDivider(
                                  color: Colors.grey,
                                  thickness: 1,
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'POINTS',
                                      style: appTextStyles.userPointHL,
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      '${homeState.userData?.points ?? 0}',
                                      style: appTextStyles.userPointValue,
                                    ),
                                  ],
                                ),
                                VerticalDivider(
                                  color: Colors.grey,
                                  thickness: 1,
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'PACKAGE',
                                      style: appTextStyles.userPointHL,
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      '${homeState.userData?.package_count ?? 0}',
                                      style: appTextStyles.userPointValue,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Image.asset(
                      'assets/images/Home Banner.jpg',
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          child: const Center(
                            child: Text(
                              'Shop',
                              style: appTextStyles.shopButton,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            fixedSize: Size(100, 50),
                            backgroundColor: AppColors.bottonColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () {},
                          child: const Center(
                            child: Text(
                              'Services',
                              style: appTextStyles.shopButton,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            fixedSize: Size(100, 50),
                            backgroundColor: AppColors.bottonColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () {},
                          child: const Center(
                            child: Text(
                              'Posts',
                              style: appTextStyles.shopButton,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            fixedSize: Size(100, 50),
                            backgroundColor: AppColors.bottonColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
