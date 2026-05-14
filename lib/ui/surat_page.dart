import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import '../common/contants.dart';
import '../cubit/ayat/ayat_cubit.dart';
import '../cubit/surat/surat_cubit.dart';
import '../data/api_service/api_service.dart';
import '../data/repositories/ayat_repository.dart';
import 'ayat_page.dart';

class SuratPage extends StatelessWidget {
  const SuratPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'السور',
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),

      ),
      body: BlocBuilder<SuratCubit, SuratState>(
        builder: (context, state) {
          if (state is SuratLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }
          if (state is SuratLoaded) {
            return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: state.listSurat.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return _buildHeader();
                }
                final surat = state.listSurat[index - 1];
                return Column(
                  children: [
                    _buildSuratItem(context, surat),
                    Divider(
                      color: AppColors.primary.withOpacity(0.1),
                      thickness: 1,
                      height: 1,
                    ),
                  ],
                );
              },
            );
          }

          if (state is SuratError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          return const Center(
            child: Text(
              'No data available',
              style: TextStyle(color: AppColors.black60),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 24),
      padding: const EdgeInsets.all(24),
      height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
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
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: const [
                  Icon(Icons.menu_book, color: AppColors.white, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'السور',
                    style: TextStyle(color: AppColors.white, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'سور القرآن الكريم',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                '114 سورة',
                style: TextStyle(color: AppColors.white, fontSize: 14),
              ),
            ],
          ),
          Positioned(
            right: -20,
            bottom: -30,
            child: Icon(
              Icons.auto_stories,
              size: 120,
              color: AppColors.white.withOpacity(0.2),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSuratItem(BuildContext context, dynamic surat) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BlocProvider(
              create: (context) => AyatCubit(
                AyatRepository(ApiService(client: http.Client())),
              )..getDetailSurat(surat.nomor),
              child: AyatPage(surat: surat),
            ),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Icon(Icons.brightness_7_rounded,
                    color: AppColors.primary.withOpacity(0.2), size: 45),
                Text(
                  '${surat.nomor}',
                  style: const TextStyle(
                    color: AppColors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    surat.namaLatin,
                    style: const TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        surat.tempatTurun.toString().split('.').last,
                        style: const TextStyle(
                          color: AppColors.black60,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.0),
                        child: CircleAvatar(
                          radius: 1.5,
                          backgroundColor: AppColors.brown,
                        ),
                      ),
                      Text(
                        '${surat.jumlahAyat} AYAT',
                        style: const TextStyle(
                          color: AppColors.black60,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Text(
              surat.nama,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
