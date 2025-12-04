import 'package:eventup/screens/ExploreScreen/explorescreen.dart';
import 'package:eventup/screens/FavoriteScreen/favoritesscreen.dart';
import 'package:eventup/screens/AuthScreen/getstaredscreen.dart';
import 'package:eventup/screens/HomeScreen/homepage.dart';
import 'package:eventup/screens/AuthScreen/login.dart';
import 'package:eventup/screens/HomeScreen/mainscreen.dart';
import 'package:eventup/screens/NotificationScreen/notificationscreen.dart';
import 'package:eventup/screens/ProfileScreen/profilescreen.dart';
import 'package:eventup/screens/AuthScreen/signup.dart';
import 'package:eventup/screens/SplashScreen/splashscreen.dart';
import 'package:eventup/screens/TicketScreen/ticketscreen.dart';
import 'package:eventup/services/snackbarservice.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(SnackbarService());

  runApp(
    ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,

      builder: (_, child) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        home: child,
        initialRoute: '/',
        getPages: [
          GetPage(name: '/', page: () => Splashscreen()),
          GetPage(
            name: '/getstartedscreen',
            page: () => const GetStartedScreen(),
          ),
          GetPage(name: '/login', page: () => const Login()),
          GetPage(name: '/signup', page: () => const Signup()),
          GetPage(name: '/main', page: () => const MainScreen()),
          GetPage(name: '/favorites', page: () => FavoriteScreen()),
          GetPage(name: '/homepage', page: () => Homepage()),
          GetPage(name: '/profile', page: () => const Profilescreen()),
          GetPage(name: '/ticket', page: () => const Ticketscreen()),
          GetPage(name: '/explore', page: () => Explorescreen()),
          GetPage(
            name: '/notification',
            page: () => const Notificationscreen(),
          ),
        ],
      ),

      child: const Splashscreen(),
    ),
  );
}
