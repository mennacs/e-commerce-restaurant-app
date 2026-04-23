import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yumquick/core/utils/app_assets.dart';
import '../cubit/onboarding_cubit.dart';
import '../cubit/onboarding_state.dart';
import '../widgets/dot_indicator.dart';
import '../widgets/onboarding_page_item.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  final List<Map<String, String>> pages = [
    {
      "image": AppAssets.pizza,
      "title": "Order For Food",
      "description": "Choose your favorite meals easily.",
    },
    {
      "image": AppAssets.cake,
      "title": "Easy Payment",
      "description": "Pay quickly and securely.",
    },
    {
      "image": AppAssets.coffe,
      "title": "Fast Delivery",
      "description": "Get your order instantly.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(),
      child: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          final cubit = context.read<OnboardingCubit>();

          return Scaffold(
            body: Stack(
              children: [
                PageView.builder(
                  controller: cubit.pageController,
                  itemCount: pages.length,
                  onPageChanged: cubit.changePage,
                  itemBuilder: (context, index) {
                    return OnboardingPageItem(
                      image: pages[index]["image"]!,
                      title: pages[index]["title"]!,
                      description: pages[index]["description"]!,
                    );
                  },
                ),

                Positioned(
                  bottom: 80,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      pages.length,
                      (index) =>
                          DotIndicator(isActive: cubit.currentIndex == index),
                    ),
                  ),
                ),

                Positioned(
                  bottom: 25,
                  left: 40,
                  right: 40,
                  child: ElevatedButton(
                    onPressed: cubit.nextPage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: Text(
                      cubit.currentIndex == pages.length - 1
                          ? "Get Started"
                          : "Next",
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
