import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:http/http.dart' as http;
import 'package:islamic_course_app/ui/prayer_times_page.dart';
import 'package:islamic_course_app/ui/surat_page.dart';

import '../common/contants.dart';
import '../cubit/azkar/azkar_cubit.dart';
import '../cubit/prayer_times/prayer_times_cubit.dart';
import '../cubit/surat/surat_cubit.dart';
import '../data/api_service/api_service.dart';
import '../data/repositories/azkar_repository.dart';
import '../data/repositories/prayer_times_repository.dart';
import '../data/repositories/surat_repository.dart';
import 'azkar_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'بالقرآن نهتدي',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      backgroundColor: AppColors.background,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.sp, vertical: 16.sp),
        child: ListView(
          children: [
            SizedBox(
              height: 156.h,
              width: size.width - 24.w - 24.w,
              child: Stack(
                children: [
                  Positioned(
                    top: 16.sp,
                    child: Container(
                      height: 140.h,
                      width: size.width - 24.w - 24.w,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(18.r),
                        image: const DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage('assets/motivasi.png'),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(24.sp),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.menu_book,
                                  color: AppColors.white,
                                  size: 20.sp,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  'حديث عن العمل',
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              'لَأَنْ يَأْخُذَ أَحَدُكُمْ حَبْلَهُ فَيَحْتَطِبَ فَيَبِيعَ خَيْرٌ لَهُ مِنْ أَنْ يَسْأَلَ النَّاسَ فَيُعْطُوهُ أَوْ يَمْنَعُوهُ (أبو هريرة رضي الله عنه)',
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 12.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 24.sp,
                    child: SizedBox(
                      width: 40.w,
                      height: 32.h,
                      child: SvgPicture.asset('assets/petik.svg'),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 28.h),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _bigItem(
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BlocProvider(
                              create: (context) => SuratCubit(
                                SuratRepository(
                                  ApiService(client: http.Client()),
                                ),
                              )..getAllSurat(),
                              child: const SuratPage(),
                            ),
                          ),
                        );
                      },
                      'القرآن',
                      'assets/quran.svg',
                    ),
                    _smallItem(() {}, 'الأحاديث', 'assets/brain.svg'),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _smallItem(
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BlocProvider(
                              create: (context) => AzkarCubit(
                                azkarRepository: AzkarRepository(
                                  apiService: ApiService(client: http.Client()),
                                ),
                              )..getAllAzkar(),
                              child: AzkarScreen(),
                            ),
                          ),
                        );
                      },
                      'أذكار الصباح',
                      'assets/pray.svg',
                    ),
                    _bigItem(
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BlocProvider(
                              create: (context) =>
                                  PrayerTimesCubit(
                                    repository: PrayerTimesRepository(),
                                  )..getPrayerTimes(
                                    36.2021,
                                    37.1343,
                                  ), // Mecca coordinates
                              child: const PrayerTimesPage(),
                            ),
                          ),
                        );
                      },
                      'اوقات الصلاة',
                      'assets/book.svg',
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _bigItem(VoidCallback onTap, String title, String assetName) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 186.h,
        width: MediaQuery.sizeOf(context).width / 2 - 24.w - 10.w,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.only(top: 24.sp, start: 24.sp),
                  child: SvgPicture.asset(
                    assetName,
                    fit: BoxFit.fitHeight,
                    color: AppColors.white,
                    height: 52.h,
                    width: 44.w,
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.only(
                    bottom: 24.sp,
                    start: 24.sp,
                  ),
                  child: Text(
                    title,
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              bottom: 0,
              child: SvgPicture.asset(
                'assets/ornament.svg',
                color: AppColors.white.withOpacity(0.3),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _smallItem(VoidCallback onTap, String title, String assetName) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: MediaQuery.sizeOf(context).width / 2 - 24.w - 10.w,
        height: 155.h,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(color: AppColors.primary),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.only(start: 16.sp),
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 24.sp),
                    child: SvgPicture.asset(
                      assetName,
                      fit: BoxFit.fitHeight,
                      color: AppColors.primary,
                      height: 52.h,
                      width: 44.w,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 24.sp),
                    child: Text(
                      title,
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                bottom: 0,
                child: SizedBox(
                  child: SvgPicture.asset(
                    'assets/ornament.svg',
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
