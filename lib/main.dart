// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// void main() {
//   runApp(const FarmerConnectApp());
// }

// class FarmerConnectApp extends StatelessWidget {
//   const FarmerConnectApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Farmer Connect',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primaryColor: const Color(0xFF2E7D32), // Agricultural green
//         scaffoldBackgroundColor: const Color(0xFFF5F5F5),
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color(0xFF2E7D32),
//           brightness: Brightness.light,
//         ),
//         textTheme: GoogleFonts.nunitoTextTheme(),
//         useMaterial3: true,
//       ),
//       home: const HomeScreen(),
//     );
//   }
// }

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   int _selectedIndex = 0;

//   final List<Widget> _screens = [
//     const MainHomeScreen(),
//     const SchemesScreen(),
//     const VideosScreen(),
//     const ProfileScreen(),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _screens[_selectedIndex],
//       bottomNavigationBar: Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.1),
//               blurRadius: 10,
//               offset: const Offset(0, -2),
//             ),
//           ],
//         ),
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _buildNavItem(Icons.home_rounded, 'होम', 0),
//                 _buildNavItem(Icons.account_balance_rounded, 'योजनाएं', 1),
//                 _buildNavItem(Icons.play_circle_outline_rounded, 'वीडियो', 2),
//                 _buildNavItem(Icons.person_rounded, 'प्रोफाइल', 3),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildNavItem(IconData icon, String label, int index) {
//     final isSelected = _selectedIndex == index;
//     return InkWell(
//       onTap: () => setState(() => _selectedIndex = index),
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         decoration: BoxDecoration(
//           color: isSelected ? const Color(0xFF2E7D32).withOpacity(0.1) : Colors.transparent,
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(
//               icon,
//               color: isSelected ? const Color(0xFF2E7D32) : Colors.grey,
//               size: 28,
//             ),
//             const SizedBox(height: 4),
//             Text(
//               label,
//               style: TextStyle(
//                 color: isSelected ? const Color(0xFF2E7D32) : Colors.grey,
//                 fontSize: 12,
//                 fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class MainHomeScreen extends StatelessWidget {
//   const MainHomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header Section
//               Container(
//                 padding: const EdgeInsets.all(20),
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [Color(0xFF2E7D32), Color(0xFF4CAF50)],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'नमस्ते! 🙏',
//                               style: GoogleFonts.nunito(
//                                 fontSize: 28,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.white,
//                               ),
//                             ),
//                             const SizedBox(height: 4),
//                             Text(
//                               'आपकी खेती के साथी',
//                               style: GoogleFonts.nunito(
//                                 fontSize: 16,
//                                 color: Colors.white.withOpacity(0.9),
//                               ),
//                             ),
//                           ],
//                         ),
//                         Container(
//                           padding: const EdgeInsets.all(8),
//                           decoration: BoxDecoration(
//                             color: Colors.white.withOpacity(0.2),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Stack(
//                             children: [
//                               const Icon(
//                                 Icons.notifications_rounded,
//                                 color: Colors.white,
//                                 size: 28,
//                               ),
//                               Positioned(
//                                 right: 0,
//                                 top: 0,
//                                 child: Container(
//                                   padding: const EdgeInsets.all(4),
//                                   decoration: const BoxDecoration(
//                                     color: Colors.red,
//                                     shape: BoxShape.circle,
//                                   ),
//                                   child: const Text(
//                                     '3',
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 10,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 20),
//                     // Search Bar
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 16),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(15),
//                       ),
//                       child: TextField(
//                         decoration: InputDecoration(
//                           hintText: 'योजनाएं खोजें...',
//                           hintStyle: GoogleFonts.nunito(color: Colors.grey),
//                           border: InputBorder.none,
//                           icon: const Icon(Icons.search, color: Color(0xFF2E7D32)),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // Featured Video Section
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'आज का विशेष वीडियो',
//                       style: GoogleFonts.nunito(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     Container(
//                       height: 200,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(15),
//                         gradient: const LinearGradient(
//                           colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
//                           begin: Alignment.topLeft,
//                           end: Alignment.bottomRight,
//                         ),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.blue.withOpacity(0.3),
//                             blurRadius: 10,
//                             offset: const Offset(0, 5),
//                           ),
//                         ],
//                       ),
//                       child: Stack(
//                         children: [
//                           Positioned.fill(
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(15),
//                               child: Container(
//                                 color: Colors.black.withOpacity(0.2),
//                               ),
//                             ),
//                           ),
//                           Center(
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Container(
//                                   padding: const EdgeInsets.all(16),
//                                   decoration: BoxDecoration(
//                                     color: Colors.white.withOpacity(0.3),
//                                     shape: BoxShape.circle,
//                                   ),
//                                   child: const Icon(
//                                     Icons.play_arrow_rounded,
//                                     size: 50,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 12),
//                                 Text(
//                                   'PM-KISAN योजना की पूरी जानकारी',
//                                   textAlign: TextAlign.center,
//                                   style: GoogleFonts.nunito(
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   '5 मिनट | हिंदी',
//                                   style: GoogleFonts.nunito(
//                                     fontSize: 14,
//                                     color: Colors.white.withOpacity(0.9),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 24),

//               // Quick Actions
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'त्वरित सेवाएं',
//                       style: GoogleFonts.nunito(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     GridView.count(
//                       shrinkWrap: true,
//                       physics: const NeverScrollableScrollPhysics(),
//                       crossAxisCount: 2,
//                       crossAxisSpacing: 12,
//                       mainAxisSpacing: 12,
//                       childAspectRatio: 1.1,
//                       children: [
//                         _buildQuickActionCard(
//                           'नई योजनाएं',
//                           Icons.new_releases_rounded,
//                           const Color(0xFFFF6B6B),
//                           '12 नई',
//                         ),
//                         _buildQuickActionCard(
//                           'मेरी योजनाएं',
//                           Icons.bookmark_rounded,
//                           const Color(0xFF4ECDC4),
//                           '5 सक्रिय',
//                         ),
//                         _buildQuickActionCard(
//                           'सहायता',
//                           Icons.help_outline_rounded,
//                           const Color(0xFFFFD93D),
//                           '24/7',
//                         ),
//                         _buildQuickActionCard(
//                           'भाषा बदलें',
//                           Icons.language_rounded,
//                           const Color(0xFF95E1D3),
//                           'हिंदी',
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 24),

//               // Recent Schemes
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           'लोकप्रिय योजनाएं',
//                           style: GoogleFonts.nunito(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black87,
//                           ),
//                         ),
//                         TextButton(
//                           onPressed: () {},
//                           child: Text(
//                             'सभी देखें',
//                             style: GoogleFonts.nunito(
//                               color: const Color(0xFF2E7D32),
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 12),
//                     _buildSchemeCard(
//                       'PM-KISAN सम्मान निधि',
//                       '₹6000/वर्ष की सहायता',
//                       Icons.account_balance_wallet_rounded,
//                       const Color(0xFF2E7D32),
//                     ),
//                     const SizedBox(height: 12),
//                     _buildSchemeCard(
//                       'फसल बीमा योजना',
//                       'प्राकृतिक आपदा से सुरक्षा',
//                       Icons.security_rounded,
//                       const Color(0xFF1565C0),
//                     ),
//                     const SizedBox(height: 12),
//                     _buildSchemeCard(
//                       'मृदा स्वास्थ्य कार्ड',
//                       'मिट्टी की जांच मुफ्त',
//                       Icons.eco_rounded,
//                       const Color(0xFFFF6B6B),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildQuickActionCard(String title, IconData icon, Color color, String subtitle) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           borderRadius: BorderRadius.circular(15),
//           onTap: () {},
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: color.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Icon(icon, color: color, size: 32),
//                 ),
//                 const SizedBox(height: 12),
//                 Text(
//                   title,
//                   textAlign: TextAlign.center,
//                   style: GoogleFonts.nunito(
//                     fontSize: 14,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   subtitle,
//                   style: GoogleFonts.nunito(
//                     fontSize: 12,
//                     color: Colors.grey,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSchemeCard(String title, String subtitle, IconData icon, Color color) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           borderRadius: BorderRadius.circular(15),
//           onTap: () {},
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: color.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Icon(icon, color: color, size: 28),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         title,
//                         style: GoogleFonts.nunito(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black87,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         subtitle,
//                         style: GoogleFonts.nunito(
//                           fontSize: 14,
//                           color: Colors.grey,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey[400], size: 18),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // Placeholder screens
// class SchemesScreen extends StatelessWidget {
//   const SchemesScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('सभी योजनाएं', style: GoogleFonts.nunito(fontWeight: FontWeight.bold)),
//         backgroundColor: const Color(0xFF2E7D32),
//         foregroundColor: Colors.white,
//       ),
//       body: const Center(child: Text('योजनाएं स्क्रीन - जल्द आ रहा है')),
//     );
//   }
// }

// class VideosScreen extends StatelessWidget {
//   const VideosScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('वीडियो', style: GoogleFonts.nunito(fontWeight: FontWeight.bold)),
//         backgroundColor: const Color(0xFF2E7D32),
//         foregroundColor: Colors.white,
//       ),
//       body: const Center(child: Text('वीडियो स्क्रीन - जल्द आ रहा है')),
//     );
//   }
// }

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('प्रोफाइल', style: GoogleFonts.nunito(fontWeight: FontWeight.bold)),
//         backgroundColor: const Color(0xFF2E7D32),
//         foregroundColor: Colors.white,
//       ),
//       body: const Center(child: Text('प्रोफाइल स्क्रीन - जल्द आ रहा है')),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yojna_setu/ProfileScreen.dart';
import 'dart:ui';

import 'package:yojna_setu/SchemsScreen.dart';
import 'package:yojna_setu/VideosScreen.dart'; // Required for ImageFilter

void main() {
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const FarmerConnectApp());
}

class FarmerConnectApp extends StatelessWidget {
  const FarmerConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Farmer Connect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF0F4C35),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F4C35),
          secondary: const Color(0xFF8BC34A),
          brightness: Brightness.light,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const MainHomeScreen(), // This is the Home Page we built earlier
    const SchemesScreen(),  // The new Schemes Page
    const VideosScreen(),   // The new Videos Page
    const ProfileScreen(),  // The new Profile Page
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // Crucial for the glass effect behind nav bar
      body: _screens[_selectedIndex],
      bottomNavigationBar: _buildGlassBottomBar(),
    );
  }

  Widget _buildGlassBottomBar() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withOpacity(0.9)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavItem(Icons.grid_view_rounded, 0),
                _buildNavItem(Icons.spa_rounded, 1),
                _buildNavItem(Icons.play_circle_filled_rounded, 2),
                _buildNavItem(Icons.person_4_rounded, 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutBack,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0F4C35) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(
          icon,
          color: isSelected ? const Color(0xFFC6FF00) : Colors.grey.shade500,
          size: 26,
        ),
      ),
    );
  }
}

class MainHomeScreen extends StatelessWidget {
  const MainHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _ModernHeader(),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle('आज का विशेष', 'Today\'s Pick'),
                  const SizedBox(height: 16),
                  const _FeaturedVideoCard(),
                  const SizedBox(height: 30),
                  _sectionTitle('त्वरित सेवाएं', 'Quick Actions'),
                  const SizedBox(height: 16),
                  const _QuickGrid(),
                  const SizedBox(height: 30),
                  _sectionTitle('लोकप्रिय योजनाएं', 'Popular Schemes'),
                  const SizedBox(height: 16),
                  const _SchemeList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title, String subtitle) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1A1A1A),
          ),
        ),
        const SizedBox(width: 8),
        Padding(
          padding: const EdgeInsets.only(bottom: 3),
          child: Text(
            subtitle,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade400,
            ),
          ),
        ),
      ],
    );
  }
}

// class _ModernHeader extends StatelessWidget {
//   const _ModernHeader();

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         ClipPath(
//           clipper: _OrganicHeaderClipper(),
//           child: Container(
//             height: 320,
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Color(0xFF0F4C35), Color(0xFF1B5E20)],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//             child: Stack(
//               children: [
//                 // Decorative Circle 1
//                 Positioned(
//                   top: -50,
//                   right: -50,
//                   child: Container(
//                     width: 200,
//                     height: 200,
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.05),
//                       shape: BoxShape.circle,
//                     ),
//                   ),
//                 ),
//                 // Content
//                 SafeArea(
//                   child: Padding(
//                     padding: const EdgeInsets.all(24),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   'नमस्ते, किसान भाई! 👋',
//                                   style: GoogleFonts.poppins(
//                                     fontSize: 24,
//                                     fontWeight: FontWeight.w600,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                                 Text(
//                                   'आज मौसम साफ रहेगा',
//                                   style: GoogleFonts.poppins(
//                                     fontSize: 14,
//                                     color: Colors.white.withOpacity(0.8),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Container(
//                               padding: const EdgeInsets.all(10),
//                               decoration: BoxDecoration(
//                                 color: Colors.white.withOpacity(0.2),
//                                 borderRadius: BorderRadius.circular(15),
//                                 border: Border.all(color: Colors.white.withOpacity(0.1)),
//                               ),
//                               child: const Icon(Icons.notifications_active_outlined, color: Colors.white),
//                             )
//                           ],
//                         ),
//                         const Spacer(),
//                         // Floating Search Bar
//                         Container(
//                           height: 55,
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(18),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.15),
//                                 blurRadius: 20,
//                                 offset: const Offset(0, 10),
//                               ),
//                             ],
//                           ),
//                           child: TextField(
//                             decoration: InputDecoration(
//                               prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF0F4C35)),
//                               hintText: 'क्या खोजना चाहते हैं?',
//                               hintStyle: GoogleFonts.poppins(color: Colors.grey.shade400, fontSize: 14),
//                               border: InputBorder.none,
//                               contentPadding: const EdgeInsets.symmetric(vertical: 15),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 40),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

class _ModernHeader extends StatelessWidget {
  const _ModernHeader();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipPath(
          clipper: _OrganicHeaderClipper(),
          child: Container(
            // INCREASED HEIGHT: From 320 to 350 to prevent overflow on devices with large notches
            height: 350, 
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0F4C35), Color(0xFF1B5E20)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                // Decorative Circle
                Positioned(
                  top: -50,
                  right: -50,
                  child: Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                // Content
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'नमस्ते, किसान भाई! 👋',
                                  style: GoogleFonts.poppins(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'आज मौसम साफ रहेगा',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: Colors.white.withOpacity(0.8),
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: Colors.white.withOpacity(0.1)),
                              ),
                              child: const Icon(Icons.notifications_active_outlined, color: Colors.white),
                            )
                          ],
                        ),
                        // Using Expanded ensures the search bar stays at the bottom 
                        // without overflowing if screen space is tight
                        const Spacer(), 
                        
                        // Floating Search Bar
                        Container(
                          height: 55,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: TextField(
                            decoration: InputDecoration(
                              prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF0F4C35)),
                              hintText: 'क्या खोजना चाहते हैं?',
                              hintStyle: GoogleFonts.poppins(color: Colors.grey.shade400, fontSize: 14),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(vertical: 15),
                            ),
                          ),
                        ),
                        // REDUCED BOTTOM PADDING: From 40 to 30 to fit better
                        const SizedBox(height: 30), 
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
class _FeaturedVideoCard extends StatelessWidget {
  const _FeaturedVideoCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: Colors.black, // Fallback
        image: const DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1625246333195-78d9c38ad449?q=80&w=2070&auto=format&fit=crop'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black38, BlendMode.darken),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F4C35).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.5)),
            ),
            child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 40),
          ),
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFC6FF00),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'NEW',
                    style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w900, color: Colors.black),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'PM-KISAN योजना की नई अपडेट',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _QuickGrid extends StatelessWidget {
  const _QuickGrid();

  @override
  Widget build(BuildContext context) {
    final items = [
      {'icon': Icons.fiber_new_outlined, 'label': 'नई घोषणा', 'color': const Color(0xFFFF6B6B)},
      {'icon': Icons.receipt_long_rounded, 'label': 'मेरी योजना', 'color': const Color(0xFF4ECDC4)},
      {'icon': Icons.support_agent_rounded, 'label': 'सहायता', 'color': const Color(0xFFFFD93D)},
      {'icon': Icons.translate_rounded, 'label': 'भाषा', 'color': const Color(0xFFA8E6CF)},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 0.8,
        crossAxisSpacing: 16,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  items[index]['icon'] as IconData,
                  color: items[index]['color'] as Color,
                  size: 28,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              items[index]['label'] as String,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade700,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SchemeList extends StatelessWidget {
  const _SchemeList();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _SchemeCard(
          title: 'PM-KISAN सम्मान निधि',
          subtitle: '₹6000 वार्षिक सहायता प्राप्त करें',
          color: const Color(0xFF0F4C35),
          icon: Icons.agriculture_rounded,
        ),
        const SizedBox(height: 16),
        _SchemeCard(
          title: 'फसल बीमा योजना',
          subtitle: 'प्राकृतिक आपदाओं से फसल सुरक्षा',
          color: const Color(0xFF1565C0),
          icon: Icons.shield_moon_rounded,
        ),
        const SizedBox(height: 16),
        _SchemeCard(
          title: 'मृदा स्वास्थ्य कार्ड',
          subtitle: 'अपनी मिट्टी की मुफ्त जांच करवाएं',
          color: const Color(0xFFE65100),
          icon: Icons.eco_rounded,
        ),
      ],
    );
  }
}

class _SchemeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;

  const _SchemeCard({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey.shade400),
          )
        ],
      ),
    );
  }
}

// Custom Clipper for the organic header shape
class _OrganicHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 50);
    path.quadraticBezierTo(
      size.width / 4,
      size.height,
      size.width / 2,
      size.height - 20,
    );
    path.quadraticBezierTo(
      3 * size.width / 4,
      size.height - 40,
      size.width,
      size.height - 10,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

// // Placeholder Screens
// class SchemesScreen extends StatelessWidget {
//   const SchemesScreen({super.key});
//   @override
//   Widget build(BuildContext context) => const Center(child: Text('Schemes Page'));
// }

// class VideosScreen extends StatelessWidget {
//   const VideosScreen({super.key});
//   @override
//   Widget build(BuildContext context) => const Center(child: Text('Videos Page'));
// }

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({super.key});
//   @override
//   Widget build(BuildContext context) => const Center(child: Text('Profile Page'));
// }