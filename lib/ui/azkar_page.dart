import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../common/contants.dart';
import '../cubit/azkar/azkar_cubit.dart';
import '../cubit/azkar/azkar_states.dart';

class AzkarScreen extends StatelessWidget {
  const AzkarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("اذكار الصباح", style: TextStyle(color: AppColors.primary)),
        centerTitle: true,
      ),
      body: BlocConsumer<AzkarCubit, AzkarStates>(
        listener: (context, state) {
          if (state is AzkarInitial) {
            context.read<AzkarCubit>().getAllAzkar();
          }
        },
        builder: (context, state) {
          if (state is AzkarCurrentZekr) {
            final cubit = context.read<AzkarCubit>();
            final azkar = cubit.azkar;
            if (azkar == null || azkar.contents.isEmpty) {
              return Center(child: Text("لا توجد أذكار"));
            }
            if (state.index >= azkar.contents.length) {
              return Center(
                child: Text(
                  "تم إنهاء أذكار الصباح تقبل الله منكم",
                  style: TextStyle(fontSize: 18.sp, color: AppColors.primary),
                  textAlign: TextAlign.center,
                ),
              );
            }
            final currentAzkar = azkar.contents[state.index];
            return Center(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: InkWell(
                  onTap: () {
                    cubit.nextZekr();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(color: AppColors.primary, width: 2.w),
                    ),
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          currentAzkar.zekr,
                          style: TextStyle(fontSize: 16.sp),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          "عدد التكرار: ${state.repeat}",
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }
          if (state is AzkarFinished) {
            return Center(
              child: Text(
                "تم إنهاء أذكار الصباح تقبل الله منكم",
                style: TextStyle(fontSize: 18.sp, color: AppColors.primary),
                textAlign: TextAlign.center,
              ),
            );
          }
          if (state is AzkarError) {
            return Center(child: Text(state.error));
          }
          if (state is AzkarLoading) {
            return Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }
          return Center(child: Text("unknown State"));
        },
      ),
    );
  }
}
