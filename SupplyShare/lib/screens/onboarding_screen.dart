import 'package:material_ui/material_ui.dart';
import 'package:supplyshare/navigation/app_routes.dart';
import 'package:supplyshare/themes/app_colors.dart';
import 'package:supplyshare/themes/app_icons.dart';

class _OnboardingPageData {
  const _OnboardingPageData({
    required this.badgeLabel,
    required this.title,
    required this.description,
    required this.primaryColor,
    required this.secondaryColor,
    required this.centerIcon,
    required this.orbitIconTop,
    required this.orbitIconBottom,
  });

  final String badgeLabel;
  final String title;
  final String description;
  final Color primaryColor;
  final Color secondaryColor;
  final IconData centerIcon;
  final IconData orbitIconTop;
  final IconData orbitIconBottom;
}

/// Three-step illustrated onboarding flow for SupplyShare.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const List<_OnboardingPageData> _pages = [
    _OnboardingPageData(
      badgeLabel: '01 • SHARE SUPPLIES',
      title: 'List & Share Critical Aid',
      description:
          'Post surplus food, clean water, medical kits, and blankets so nearby relief hubs can claim them immediately.',
      primaryColor: AppColors.rescueOrange,
      secondaryColor: AppColors.cautionAmber,
      centerIcon: Icons.inventory_2_rounded,
      orbitIconTop: Icons.water_drop_rounded,
      orbitIconBottom: Icons.medical_services_rounded,
    ),
    _OnboardingPageData(
      badgeLabel: '02 • LOCATE HUBS',
      title: 'Track Active Relief Hubs',
      description:
          'Discover verified shelters and distribution points in real time with live inventory needs and priority alerts.',
      primaryColor: AppColors.reliefTealBright,
      secondaryColor: AppColors.reliefTeal,
      centerIcon: AppIcons.locationHub,
      orbitIconTop: Icons.night_shelter_rounded,
      orbitIconBottom: Icons.bolt_rounded,
    ),
    _OnboardingPageData(
      badgeLabel: '03 • RAPID DISPATCH',
      title: 'Coordinate Fast Response',
      description:
          'Connect donors, volunteers, and emergency teams in one unified network when every minute counts.',
      primaryColor: AppColors.alertCrimson,
      secondaryColor: AppColors.rescueOrangeDeep,
      centerIcon: AppIcons.dispatch,
      orbitIconTop: AppIcons.sosAlert,
      orbitIconBottom: AppIcons.brandBeacon,
    ),
  ];

  final PageController _pageController = PageController();
  int _currentPage = 0;

  bool get _isLastPage => _currentPage == _pages.length - 1;

  void _completeOnboarding() {
    Navigator.of(context).pushReplacementNamed(AppRoutes.login);
  }

  void _handleNext() {
    if (_isLastPage) {
      _completeOnboarding();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top bar with Skip button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'SupplyShare',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                    ),
                  ),
                  if (!_isLastPage)
                    TextButton(
                      onPressed: _completeOnboarding,
                      child: const Text('Skip'),
                    )
                  else
                    const SizedBox(height: 48),
                ],
              ),
            ),

            // Illustrated pages
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _OnboardingIllustration(data: page),
                        const SizedBox(height: 36),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: page.primaryColor.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            page.badgeLabel,
                            style: textTheme.labelSmall?.copyWith(
                              color: page.primaryColor,
                              letterSpacing: 1.1,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          page.title,
                          textAlign: TextAlign.center,
                          style: textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          page.description,
                          textAlign: TextAlign.center,
                          style: textTheme.bodyLarge?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bottom indicator dots + Next / Get Started button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: List.generate(_pages.length, (index) {
                      final isActive = index == _currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.only(right: 8),
                        height: 8,
                        width: isActive ? 26 : 8,
                        decoration: BoxDecoration(
                          color: isActive
                              ? _pages[_currentPage].primaryColor
                              : colorScheme.outlineVariant,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      );
                    }),
                  ),
                  FilledButton.icon(
                    onPressed: _handleNext,
                    style: FilledButton.styleFrom(
                      backgroundColor: _pages[_currentPage].primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    icon: Icon(
                      _isLastPage
                          ? Icons.rocket_launch_rounded
                          : Icons.arrow_forward_rounded,
                      size: 18,
                    ),
                    label: Text(_isLastPage ? 'Get Started' : 'Next'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingIllustration extends StatelessWidget {
  const _OnboardingIllustration({required this.data});

  final _OnboardingPageData data;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      height: 240,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Soft concentric radar rings
          CustomPaint(
            size: const Size(240, 240),
            painter: _RadarRingsPainter(color: data.primaryColor),
          ),
          // Central gradient emblem
          Container(
            width: 112,
            height: 112,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [data.primaryColor, data.secondaryColor],
              ),
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(
                  color: data.primaryColor.withValues(alpha: 0.35),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Icon(
              data.centerIcon,
              size: 54,
              color: Colors.white,
            ),
          ),
          // Top-right orbiting badge
          Positioned(
            top: 22,
            right: 20,
            child: _OrbitIconBadge(
              icon: data.orbitIconTop,
              color: data.primaryColor,
            ),
          ),
          // Bottom-left orbiting badge
          Positioned(
            bottom: 22,
            left: 20,
            child: _OrbitIconBadge(
              icon: data.orbitIconBottom,
              color: data.secondaryColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _OrbitIconBadge extends StatelessWidget {
  const _OrbitIconBadge({
    required this.icon,
    required this.color,
  });

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color ?? Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: color.withValues(alpha: 0.35), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.slate950.withValues(alpha: 0.10),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(icon, color: color, size: 22),
    );
  }
}

class _RadarRingsPainter extends CustomPainter {
  const _RadarRingsPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    for (final factor in [0.46, 0.36, 0.27]) {
      final paint = Paint()
        ..color = color.withValues(alpha: 0.14)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5;
      canvas.drawCircle(center, size.width * factor, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _RadarRingsPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
