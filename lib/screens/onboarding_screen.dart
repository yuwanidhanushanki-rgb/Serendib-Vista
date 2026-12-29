import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/localization/app_strings.dart';
import '../core/widgets/serendib_logo.dart';
import '../providers/locale_provider.dart';
import 'auth_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  static const _slides = [
    (
      image: 'assets/images/sigiriya.jpg',
      titleEn: 'Explore Iconic Sri Lanka',
      titleSi: 'ශ්‍රී ලංකාවේ අසිරිය සොයා යන්න',
      titleTa: 'இலங்கையின் அழகை ஆராயுங்கள்',
      subEn:
          '17+ curated destinations from Sigiriya & Kandy to Jaffna & Nilaveli — all ready offline.',
      subSi:
          'සීගිරිය, මහනුවර, යාපනය සහ නිලාවේලි ඇතුළු ගමනාන්ත 17+ නොබැඳිවම නරඹන්න.',
      subTa:
          'சிகிரியா, கண்டி, யாழ்ப்பாணம், நிலாவெளி உள்ளிட்ட 17+ இடங்கள் ஆஃப்லைனிலும் கிடைக்கும்.',
    ),
    (
      image: 'assets/images/ella_nine_arch.jpg',
      titleEn: 'AI Planner & Budget Optimizer',
      titleSi: 'AI සැලසුම් සහ අයවැය කළමනාකරණය',
      titleTa: 'AI திட்டமிடல் & பட்ஜெட்',
      subEn:
          'Generate itineraries, compare trains/stays/safaris, log expenses & share trips via QR code.',
      subSi:
          'කාලසටහන්, දුම්රිය හා හෝටල් ගාස්තු සසඳා QR කේත මගින් සංචාර බෙදාගන්න.',
      subTa: 'பயணத் திட்டங்கள், செலவு கணக்கு மற்றும் QR பகிர்வு வசதிகள்.',
    ),
    (
      image: 'assets/images/trincomalee.jpg',
      titleEn: 'Offline Audio Guides & Community',
      titleSi: 'නොබැඳි ශ්‍රව්‍ය මාර්ගෝපදේශ සහ ප්‍රජාව',
      titleTa: 'ஆஃப்லைன் ஒலி வழிகாட்டி & சமூகம்',
      subEn:
          'Listen to destination stories in English, Sinhala & Tamil, connect with buddies & ask locals.',
      subSi:
          'ඉංග්‍රීසි, සිංහල, දෙමළ භාෂාවලින් ශ්‍රව්‍ය විස්තර අසා දේශීය ප්‍රජාව සමඟ සම්බන්ධ වන්න.',
      subTa:
          'ஆங்கிலம், சிங்களம், தமிழில் ஒலி வழிகாட்டி கேட்டு உள்ளூர் மக்களுடன் இணையுங்கள்.',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goToAuth() {
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const AuthScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final locale = context.watch<LocaleProvider>();
    final lang = locale.langCode;

    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: _slides.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (_, i) {
              final slide = _slides[i];
              final title =
                  lang == 'si'
                      ? slide.titleSi
                      : lang == 'ta'
                      ? slide.titleTa
                      : slide.titleEn;
              final sub =
                  lang == 'si'
                      ? slide.subSi
                      : lang == 'ta'
                      ? slide.subTa
                      : slide.subEn;

              return Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    slide.image,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (_, _, _) => Container(color: AppColors.emeraldDark),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.25),
                          Colors.black.withValues(alpha: 0.35),
                          Colors.black.withValues(alpha: 0.88),
                        ],
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 130),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const SerendibLogo(size: 40),
                              TextButton(
                                onPressed: _goToAuth,
                                child: Text(
                                  s.skip,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Text(
                            title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.w800,
                              height: 1.18,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            sub,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.9),
                              fontSize: 15,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          Positioned(
            left: 24,
            right: 24,
            bottom: 30,
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (final opt in const [
                        ('en', 'English'),
                        ('si', 'සිංහල'),
                        ('ta', 'தமிழ்'),
                      ])
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: ChoiceChip(
                            label: Text(opt.$2),
                            selected: lang == opt.$1,
                            onSelected: (_) => locale.setLocale(opt.$1),
                            selectedColor: AppColors.saffron,
                            labelStyle: TextStyle(
                              color:
                                  lang == opt.$1
                                      ? Colors.white
                                      : Colors.black87,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Row(
                        children: List.generate(
                          _slides.length,
                          (i) => AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            margin: const EdgeInsets.only(right: 6),
                            height: 6,
                            width: i == _index ? 26 : 8,
                            decoration: BoxDecoration(
                              color:
                                  i == _index
                                      ? AppColors.saffronLight
                                      : Colors.white54,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.saffron,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          if (_index < _slides.length - 1) {
                            _controller.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                            );
                          } else {
                            _goToAuth();
                          }
                        },
                        icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                        label: Text(
                          _index < _slides.length - 1 ? s.next : s.getStarted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
