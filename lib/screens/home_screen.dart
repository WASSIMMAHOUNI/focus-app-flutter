import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:focusapp/data/categories_data.dart';
import 'package:focusapp/widgets/category_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4F0),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              Text(
                'Focus\nEnvironments',
                style: GoogleFonts.cormorantGaramond(
                  fontSize: 40,
                  fontWeight: FontWeight.w300,
                  color: const Color(0xFF2A2520),
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'CHOOSE YOUR SPACE',
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 1.5,
                  color: Colors.grey[500],
                ),
              ),
              const SizedBox(height: 28),
              Expanded(
                child: ListView.separated(
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, i) => CategoryCard(
                    category: categories[i],
                    onTap: () => context.push('/sounds/${categories[i].id}'),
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