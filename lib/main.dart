import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yumquick/features/auth/cubits/auth_cubit.dart';
import 'package:yumquick/features/auth/data/repo/auth_repo.dart';
import 'package:yumquick/features/first_screen_views/first_screen_view.dart';

void main() {
  final dio = Dio();
  final authRepo = AuthRepo(dio);

  // Then provide the Cubit to your app
  BlocProvider(create: (context) => AuthCubit(authRepo));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(393, 852), // حسب تصميمك
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: FirstScreenView(),
        );
      },
    );
  }
}
