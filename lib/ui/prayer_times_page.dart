import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../common/contants.dart';
import '../cubit/prayer_times/prayer_times_cubit.dart';
import '../cubit/prayer_times/prayer_times_states.dart';

class PrayerTimesPage extends StatelessWidget {
  const PrayerTimesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Prayer Times",
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
            fontSize: 22.sp,
          ),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.primary),
        ),
      ),
      body: BlocBuilder<PrayerTimesCubit, PrayerTimesStates>(
        builder: (context, state) {
          if (state is PrayerTimesLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }
          if (state is PrayerTimesLoaded) {
            final prayerTimes = state.prayerTimes;
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
              child: Column(
                children: [
                  _buildNextPrayerCard(prayerTimes),
                  SizedBox(height: 24.h),
                  _buildPrayerTimeRow("Fajr", prayerTimes.fajr, Icons.wb_twilight),
                  _buildPrayerTimeRow("Sunrise", prayerTimes.sunrise, Icons.wb_sunny_outlined),
                  _buildPrayerTimeRow("Dhuhr", prayerTimes.dhuhr, Icons.wb_sunny),
                  _buildPrayerTimeRow("Asr", prayerTimes.asr, Icons.cloud_outlined),
                  _buildPrayerTimeRow("Maghrib", prayerTimes.maghrib, Icons.wb_twilight_outlined),
                  _buildPrayerTimeRow("Isha", prayerTimes.isha, Icons.nightlight_round),
                ],
              ),
            );
          }
          if (state is PrayerTimesError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }
          return const Center(child: Text("Loading prayer times..."));
        },
      ),
    );
  }

  Widget _buildNextPrayerCard(dynamic prayerTimes) {
    // A simple calculation for demonstration, usually handled by a helper
    final now = DateTime.now();
    String nextPrayerName = "Next Prayer";
    DateTime nextPrayerTime = prayerTimes.fajr;

    if (now.isBefore(prayerTimes.fajr)) {
      nextPrayerName = "Fajr";
      nextPrayerTime = prayerTimes.fajr;
    } else if (now.isBefore(prayerTimes.dhuhr)) {
      nextPrayerName = "Dhuhr";
      nextPrayerTime = prayerTimes.dhuhr;
    } else if (now.isBefore(prayerTimes.asr)) {
      nextPrayerName = "Asr";
      nextPrayerTime = prayerTimes.asr;
    } else if (now.isBefore(prayerTimes.maghrib)) {
      nextPrayerName = "Maghrib";
      nextPrayerTime = prayerTimes.maghrib;
    } else if (now.isBefore(prayerTimes.isha)) {
      nextPrayerName = "Isha";
      nextPrayerTime = prayerTimes.isha;
    } else {
      nextPrayerName = "Fajr";
      nextPrayerTime = prayerTimes.fajr.add(const Duration(days: 1));
    }

    final format = DateFormat('hh:mm a');

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        gradient: const LinearGradient(
          colors: [AppColors.primary, Color(0xffE6A078)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            nextPrayerName,
            style: TextStyle(
              color: AppColors.white.withOpacity(0.9),
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            format.format(nextPrayerTime),
            style: TextStyle(
              color: AppColors.white,
              fontSize: 32.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.location_on, color: AppColors.white, size: 16),
              SizedBox(width: 4.w),
              Text(
                "Current Location",
                style: TextStyle(
                  color: AppColors.white.withOpacity(0.8),
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPrayerTimeRow(String name, DateTime? time, IconData icon) {
    if (time == null) return const SizedBox.shrink();
    final format = DateFormat('hh:mm a');
    
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(15.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 24.sp),
          SizedBox(width: 16.w),
          Text(
            name,
            style: TextStyle(
              color: AppColors.black,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          Text(
            format.format(time),
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
