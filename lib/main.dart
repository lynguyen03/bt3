import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

const _dark = Color(0xFF0F172A);
const _slate = Color(0xFF64748B);
const _slate600 = Color(0xFF475569);
const _border = Color(0xFFE2E8F0);
const _light = Color(0xFFF1F5F9);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Figma line-height 100% (Inter) ≈ 1.21× font size; Material default is 1.43×.
      theme: ThemeData(
        fontFamily: 'Inter',
        textTheme: const TextTheme(bodyMedium: TextStyle(height: 1.21)),
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 44, 24, 36),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _topBar(),
            const SizedBox(height: 24),
            _profileHeader(),
            const SizedBox(height: 24),
            _statsCard(),
            const SizedBox(height: 24),
            _aboutMe(),
            const SizedBox(height: 24),
            _skills(),
            const SizedBox(height: 24),
            _featuredProjects(),
            const SizedBox(height: 24),
            _contactCard(),
          ],
        ),
      ),
    );
  }

  // 1. TopBar
  Widget _topBar() {
    return SizedBox(
      height: 48,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _squareButton(Icons.arrow_back_ios_new),
          const Text(
            'Profile',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: _dark,
            ),
          ),
          _squareButton(Icons.share),
        ],
      ),
    );
  }

  Widget _squareButton(IconData icon) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _border),
      ),
      child: Icon(icon, size: 20, color: _dark),
    );
  }

  // 2. Profile Header
  Widget _profileHeader() {
    return Column(
      children: [
        SizedBox(
          width: 140,
          height: 140,
          child: Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: _border,
                  shape: BoxShape.circle,
                ),
              ),
              Positioned(
                left: 6,
                top: 6,
                child: Container(
                  width: 128,
                  height: 128,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    // Figma: stroke 3px "Outer alignment" -> còn lại vòng xám 3px.
                    border: Border.all(
                      color: Colors.white,
                      width: 3,
                      strokeAlign: BorderSide.strokeAlignOutside,
                    ),
                    image: const DecorationImage(
                      image: AssetImage('assets/images/avatar.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 102,
                top: 102,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0284C7),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                  child: const Icon(Icons.check, size: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Nguyễn Hữu Diệu Ly',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: _dark,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'MSSV: 2380601309',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: _slate,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: _light,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _border),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.location_on, size: 14, color: _slate600),
              SizedBox(width: 6),
              Text(
                'Tokyo, Japan',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: _slate600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // 3. Stats Card
  Widget _statsCard() {
    return Container(
      height: 78,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _light),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D0F1729),
            offset: Offset(0, 8),
            blurRadius: 18,
          ),
        ],
      ),
      child: Row(
        children: [
          _stat('148', 'Projects'),
          _vDivider(),
          _stat('9 Yrs', 'Experience'),
          _vDivider(),
          _stat('4.9', 'Rating'),
        ],
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: _dark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: _slate,
            ),
          ),
        ],
      ),
    );
  }

  Widget _vDivider() => Container(width: 1, height: 28, color: _border);

  // 4. About Me
  Widget _aboutMe() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('About Me', style: _heading),
        SizedBox(height: 8),
        Text(
          'Passionate Lead Mobile Engineer specialized in Flutter, Dart, and building '
          'high-performance cross-platform applications. Focused on elegant architecture, '
          'intuitive UX, and design systems.',
          style: TextStyle(fontSize: 14, height: 21 / 14, color: _slate600),
        ),
      ],
    );
  }

  static const _heading = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: _dark,
  );

  // 5. Skills & Expertise
  Widget _skills() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Skills & Expertise', style: _heading),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _chip(
              Icons.flutter_dash,
              'Flutter',
              const Color(0xFFE0F2FE),
              const Color(0xFF0369A1),
            ),
            _chip(
              Icons.code,
              'Dart',
              const Color(0xFFDCFCE7),
              const Color(0xFF15803D),
            ),
            _chip(
              Icons.layers,
              'Clean Arch',
              const Color(0xFFFFE4E6),
              const Color(0xFFBE123C),
            ),
            _chip(
              Icons.design_services,
              'UI/UX',
              const Color(0xFFF3E8FF),
              const Color(0xFF7E22CE),
            ),
            _chip(
              Icons.local_fire_department,
              'Firebase',
              const Color(0xFFFEF3C7),
              const Color(0xFFB45309),
            ),
          ],
        ),
      ],
    );
  }

  Widget _chip(IconData icon, String label, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: fg),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }

  // 6. Featured Projects
  Widget _featuredProjects() {
    // Figma: Fixed 185 (21 + 12 + 145 = 178, dư 7px phía dưới)
    return SizedBox(
      height: 185,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Featured Projects', style: _heading),
          const SizedBox(height: 12),
          SizedBox(
            height: 145,
            child: Row(
              children: [
                _projectCard(
                  'assets/images/project_eshop.png',
                  'E-Shop Flutter',
                  'Mobile App • 2026',
                ),
                const SizedBox(width: 12),
                _projectCard(
                  'assets/images/project.png',
                  'Crypto Vault',
                  'Finance • Clean Arch',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _projectCard(String image, String title, String subtitle) {
    return Expanded(
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _border),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A0F1729),
              offset: Offset(0, 4),
              blurRadius: 10,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              image,
              height: 85,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: _dark,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 16 / 12,
                      fontWeight: FontWeight.w500,
                      color: _slate,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 7. Contact Card
  Widget _contactCard() {
    return Container(
      height: 192, // Figma: Fixed 192 (3×62 + 2 divider + 2 viền = 190, dư 2px)
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A0F1729),
            offset: Offset(0, 4),
            blurRadius: 12,
          ),
        ],
      ),
      child: Column(
        children: [
          _contactRow(
            Icons.alternate_email,
            'Contact Information',
            FontWeight.w700,
            _dark,
            const Color(0xFF334155),
          ),
          Container(height: 1, color: _light),
          _contactRow(
            Icons.email,
            'alex.rivers@email.com',
            FontWeight.w500,
            const Color(0xFF334155),
          ),
          Container(height: 1, color: _light),
          _contactRow(
            Icons.phone,
            '+81 (90) 1234-5678',
            FontWeight.w500,
            const Color(0xFF334155),
          ),
        ],
      ),
    );
  }

  Widget _contactRow(
    IconData icon,
    String text,
    FontWeight weight,
    Color color, [
    Color iconColor = _slate600,
  ]) {
    return Container(
      height: 62,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: _light,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: iconColor),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 14, fontWeight: weight, color: color),
            ),
          ),
          const Icon(Icons.chevron_right, size: 20, color: _slate),
        ],
      ),
    );
  }
}
