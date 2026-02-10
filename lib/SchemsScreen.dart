import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SchemesScreen extends StatelessWidget {
  const SchemesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: CustomScrollView(
        slivers: [
          // 1. Organic Sliver Header
          SliverAppBar(
            expandedHeight: 120.0,
            floating: true,
            pinned: true,
            backgroundColor: const Color(0xFF0F4C35),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'सरकारी योजनाएं',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  fontSize: 16, // Adjusted for Sliver
                ),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0F4C35), Color(0xFF1B5E20)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
          ),

          // 2. Filter Chips (Horizontal Scroll)
          SliverToBoxAdapter(
            child: Container(
              height: 60,
              padding: const EdgeInsets.only(top: 15, bottom: 5),
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _FilterChip(label: 'सभी (All)', isSelected: true),
                  _FilterChip(label: 'कृषि (Agriculture)', isSelected: false),
                  _FilterChip(label: 'बीमा (Insurance)', isSelected: false),
                  _FilterChip(label: 'ऋण (Loan)', isSelected: false),
                ],
              ),
            ),
          ),

          // 3. Schemes List
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 100), // Bottom padding for nav bar
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _SchemeCardLarge(
                  title: 'PM-KISAN सम्मान निधि',
                  desc: 'छोटे और सीमांत किसानों को आर्थिक सहायता।',
                  amount: '₹6,000 / वर्ष',
                  tag: 'POPULAR',
                  color: const Color(0xFFE8F5E9),
                  accent: const Color(0xFF2E7D32),
                ),
                const SizedBox(height: 15),
                _SchemeCardLarge(
                  title: 'फसल बीमा योजना',
                  desc: 'प्राकृतिक आपदाओं से होने वाले नुकसान की भरपाई।',
                  amount: 'सुरक्षा कवर',
                  tag: 'INSURANCE',
                  color: const Color(0xFFE3F2FD),
                  accent: const Color(0xFF1565C0),
                ),
                const SizedBox(height: 15),
                _SchemeCardLarge(
                  title: 'कृषि सिंचाई योजना',
                  desc: 'हर खेत को पानी - सिंचाई उपकरणों पर सब्सिडी।',
                  amount: '50% सब्सिडी',
                  tag: 'SUBSIDY',
                  color: const Color(0xFFFFF3E0),
                  accent: const Color(0xFFEF6C00),
                ),
                 const SizedBox(height: 15),
                _SchemeCardLarge(
                  title: 'किसान क्रेडिट कार्ड (KCC)',
                  desc: 'किसानों के लिए कम ब्याज पर ऋण सुविधा।',
                  amount: '4% ब्याज',
                  tag: 'LOAN',
                  color: const Color(0xFFFFEBEE),
                  accent: const Color(0xFFC62828),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _FilterChip({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF0F4C35) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? Colors.transparent : Colors.grey.shade300,
        ),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: const Color(0xFF0F4C35).withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ]
            : [],
      ),
      child: Center(
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : Colors.grey.shade700,
          ),
        ),
      ),
    );
  }
}

class _SchemeCardLarge extends StatelessWidget {
  final String title;
  final String desc;
  final String amount;
  final String tag;
  final Color color;
  final Color accent;

  const _SchemeCardLarge({
    required this.title,
    required this.desc,
    required this.amount,
    required this.tag,
    required this.color,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Top Part
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: accent.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        tag,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: accent,
                        ),
                      ),
                    ),
                    Icon(Icons.bookmark_border_rounded, color: Colors.grey.shade400),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  desc,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          // Divider Line
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(height: 1, color: Colors.grey.shade200),
          ),
          // Bottom Part
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.monetization_on_outlined, size: 18, color: accent),
                    const SizedBox(width: 8),
                    Text(
                      amount,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: accent,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      'Apply Now',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF0F4C35),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.arrow_forward_rounded, size: 16, color: Color(0xFF0F4C35)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}