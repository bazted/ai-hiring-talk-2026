import 'package:flutter/material.dart';
import 'package:flutter_deck/flutter_deck.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const TarasPresentationApp());
}

class TarasPresentationApp extends StatelessWidget {
  const TarasPresentationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FlutterDeckApp(
      configuration: FlutterDeckConfiguration(
        background: const FlutterDeckBackgroundConfiguration(
          light: FlutterDeckBackground.gradient(
            LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFF8F9FA), Color(0xFFE8EAF6)],
            ),
          ),
          dark: FlutterDeckBackground.gradient(
            LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
            ),
          ),
        ),
        controls: const FlutterDeckControlsConfiguration(
          presenterToolbarVisible: true,
        ),
        footer: const FlutterDeckFooterConfiguration(
          showSlideNumbers: true,
          showSocialHandle: true,
        ),
        header: const FlutterDeckHeaderConfiguration(showHeader: false),
        marker: const FlutterDeckMarkerConfiguration(
          color: Color(0xFF005BBB), // UA blue
          strokeWidth: 8.0,
        ),
        progressIndicator: const FlutterDeckProgressIndicator.gradient(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF005BBB), Color(0xFFFFD500)], // UA flag colors
          ),
          backgroundColor: Colors.black,
        ),
        slideSize: FlutterDeckSlideSize.fromAspectRatio(
          aspectRatio: const FlutterDeckAspectRatio.ratio16x9(),
          resolution: const FlutterDeckResolution.fhd(),
        ),
        transition: const FlutterDeckTransition.fade(),
      ),
      darkTheme:
          FlutterDeckThemeData.fromTheme(
            ThemeData.from(
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF005BBB),
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
            ),
          ).copyWith(
            splitSlideTheme: const FlutterDeckSplitSlideThemeData(
              rightBackgroundColor: Color(0xFFF0E8E7),
              rightColor: Color(0xFF1A1A2E),
            ),
          ),
      lightTheme:
          FlutterDeckThemeData.fromTheme(
            ThemeData.from(
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF005BBB),
              ),
              useMaterial3: true,
            ),
          ).copyWith(
            splitSlideTheme: const FlutterDeckSplitSlideThemeData(
              rightBackgroundColor: Color(0xFFF0E8E7),
              rightColor: Color(0xFF1A1A2E),
            ),
          ),
      speakerInfo: const FlutterDeckSpeakerInfo(
        name: 'Taras',
        description: 'Engineering Manager @ FotoFinder',
        socialHandle: '@tbazyshyn',
        imagePath: 'assets/speaker_ava.png',
      ),
      slides: const [
        // 1. Title
        _TitleSlide(),
        _HubOverviewSlide(),
        // 2. About Taras
        _AboutTarasSlide(),
        // 3. Context — other talks today
        _ContextSlide(),
        // 4. The Problem — hiring is manual & broken
        _ProblemSlide(),
        // 5. FotoFinder branding
        // 6. What does an EM actually need?
        _WhatEmNeedsSlide(),
        // 7. Enter the AI Agent
        _EnterAiSlide(),
        // 8. Before: generic job post
        _BeforeSlide(),
        // 9. After: AI-generated profile (RoR)
        _AfterRorSlide(),
        // 10. Deep dive: Soft skill questions
        _SoftSkillsSlide(),
        // 11. Deep dive: Technical questions
        _TechnicalQuestionsSlide(),
        // 12. Comparison template
        _ComparisonTemplateSlide(),
        // 13. Scaling: Cloud Architect role
        _CloudArchitectIntroSlide(),
        // 14. Cloud Architect: what's different
        _CloudArchitectDetailsSlide(),
        // 15. Design Exercise
        _DesignExerciseSlide(),
        // 16. Time comparison
        _TimeComparisonSlide(),
        // 17. How it works
        _HowItWorksSlide(),
        // 18. What the agent gets right
        _AgentStrengthsSlide(),
        // 19. What the agent gets wrong
        _AgentWeaknessesSlide(),
        // 20. Beyond recruitment
        _BeyondRecruitmentSlide(),
        // 21. Market reality (tie to other speaker)
        _MarketRealitySlide(),
        // 22. Candidates cheating with AI
        _CandidatesUsingAiSlide(),
        // 23. Tips for candidates
        _TipsForCandidatesSlide(),
        // 24. Tips against burnout (tie to other speaker)
        _BurnoutTipsSlide(),
        // 25. We're Hiring + Feedback
        _HiringCtaSlide(),
        // 26. Q&A
        _QaSlide(),
      ],
    );
  }
}

// =============================================================================
// Slide 1: Title
// =============================================================================
class _TitleSlide extends FlutterDeckSlideWidget {
  const _TitleSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/title',
          title: 'AI в рекрутингу',
          speakerNotes: '''
- Привіт всім!
- Тема: як я використовую AI агентів для підготовки до інтерв'ю та найму.
- Ключове: AI — мій інструмент, а не мій бос.
''',
          footer: FlutterDeckFooterConfiguration(showFooter: false),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.blank(
      builder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'AI в рекрутингу:\nяк наймати з допомогою агентів',
              style: textTheme.display,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            CircleAvatar(
              radius: 48,
              backgroundImage: const AssetImage('assets/speaker_ava.png'),
            ),
            const SizedBox(height: 16),
            Text(
              'Тарас — Engineering Manager @ FotoFinder',
              style: textTheme.subtitle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _linkButton(
                  context,
                  label: 'linkedin.com/in/tbazyshyn',
                  url: 'https://linkedin.com/in/tbazyshyn',
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text('|', style: textTheme.bodyLarge),
                ),
                _linkButton(
                  context,
                  label: 'x.com/tbazyshyn',
                  url: 'https://x.com/tbazyshyn',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 2: About Taras
// =============================================================================
class _AboutTarasSlide extends FlutterDeckSlideWidget {
  const _AboutTarasSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/about',
          title: 'Чому я тут?',
          speakerNotes: '''
- Не буду повторюватись — ви вже знаєте хто я.
- Я наймаю людей. Це частина моєї роботи як EM.
- За останній рік провів 30+ інтерв'ю на різні ролі.
- Підготовка до кожного — годинник болю і generic питань.
- І ось я подумав: а що якщо AI може з цим допомогти?
- Fun fact: маю 2 кроликів — вони б пройшли будь-який HR-скринінг.
''',
          header: FlutterDeckHeaderConfiguration(title: 'Чому я тут?'),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.split(
      leftBuilder: (context) => Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              _bulletItem(context, '30+ інтерв\'ю за останній рік'),
              const SizedBox(height: 12),
              _bulletItem(context, 'Ruby on Rails, Flutter, Cloud Architect'),
              const SizedBox(height: 12),
              _bulletItem(context, 'Підготовка до кожного = години рутини'),
              const SizedBox(height: 12),
              _bulletItem(context, 'Думка: а що якщо AI допоможе?'),
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD500).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  'Fun fact: маю 2 кроликів \u{1F430}',
                  style: textTheme.bodyLarge,
                ),
              ),
            ],
          ),
        ),
      ),
      rightBuilder: (context) => Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset(
            'assets/bunny_20260308_155142.jpg',
            width: 720,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 3: Context — other talks today
// =============================================================================
class _ContextSlide extends FlutterDeckSlideWidget {
  const _ContextSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/context',
          title: 'Контекст',
          speakerNotes: '''
- Сьогодні вже говорили про spec-driven development та agentic AI в SDLC.
- І про зміни ринку, вигорання.
- Я покажу ЦЕ З ІНШОГО БОКУ — зі сторони того, хто наймає.
- "Вони розказали що ринок змінився. Я покажу ЯК саме — з боку hiring manager."
''',
          header: FlutterDeckHeaderConfiguration(title: 'Контекст сьогодні'),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return FlutterDeckSlide.split(
      leftBuilder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Сьогодні вже говорили:',
              style: FlutterDeckTheme.of(context).textTheme.subtitle,
            ),
            const SizedBox(height: 24),
            _bulletItem(context, 'Spec-driven development'),
            const SizedBox(height: 12),
            _bulletItem(context, 'Agentic AI в SDLC'),
            const SizedBox(height: 12),
            _bulletItem(context, 'Зміни ринку та вигорання'),
          ],
        ),
      ),
      rightBuilder: (context) => Center(
        child: Text(
          'А тепер — погляд\nз іншого боку.\n\n'
          'Зі сторони того,\nхто наймає.',
          style: FlutterDeckTheme.of(context).textTheme.title,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 4: The Problem
// =============================================================================
class _ProblemSlide extends FlutterDeckSlideWidget {
  const _ProblemSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/problem',
          title: 'Проблема',
          speakerNotes: '''
- Найм — це біль. Для всіх.
- Recruiter дає generic JD. EM витрачає дні на підготовку.
- Кандидат приходить і відповідає на запитання які не мають нічого спільного з реальною роботою.
- "Розкажіть про ваш найбільший недолік" — ОЦЕ точно не від мене.
''',
          header: FlutterDeckHeaderConfiguration(title: 'Проблема'),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.blank(
      builder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Найм у tech — це біль', style: textTheme.title),
            const SizedBox(height: 40),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Table(
                columnWidths: const {
                  0: IntrinsicColumnWidth(),
                  1: FlexColumnWidth(),
                },
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                children: [
                  TableRow(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Text(
                          'Recruiter',
                          style: textTheme.subtitle,
                          textAlign: TextAlign.right,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 24,
                          top: 12,
                          bottom: 12,
                        ),
                        child: Text(
                          'Generic job description: "5+ років Ruby, team player"',
                          style: textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Text(
                          'EM',
                          style: textTheme.subtitle,
                          textAlign: TextAlign.right,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 24,
                          top: 12,
                          bottom: 12,
                        ),
                        child: Text(
                          'Витрачає 2+ дні на підготовку питань для кожної ролі',
                          style: textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Text(
                          'Кандидат',
                          style: textTheme.subtitle,
                          textAlign: TextAlign.right,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 24,
                          top: 12,
                          bottom: 12,
                        ),
                        child: Text(
                          'Відповідає на питання які не мають нічого спільного з роботою',
                          style: textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '"Розкажіть про ваш найбільший недолік" — said no good EM ever',
                style: textTheme.bodyLarge.copyWith(
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 5: FotoFinder branding
// =============================================================================
const _ffBrandImage = 'assets/ff_brand_slide.jpg';

class _HubOverviewSlide extends FlutterDeckSlideWidget {
  const _HubOverviewSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/hub',
          title: 'FotoFinder',
          preloadImages: {_ffBrandImage},
          speakerNotes: '''
- FotoFinder — медичні девайси та SaaS для дерматологів.
- HUB — наш основний продукт. Rails monolith -> microservices, Flutter mobile, AWS EKS.
- Ієрархія: Clinic -> Patient -> Session -> Case -> Lesion -> Image.
- Інтеграції: Salesforce, Stripe, зовнішні ML-партнери.
- Multi-tenancy: кожна клініка бачить ТІЛЬКИ свої дані.
''',
          header: FlutterDeckHeaderConfiguration(showHeader: false),
          footer: FlutterDeckFooterConfiguration(showFooter: false),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return FlutterDeckSlide.image(
      imageBuilder: (context) => Image.asset(
        _ffBrandImage,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      ),
    );
  }
}

// =============================================================================
// Slide 6: What does an EM need?
// =============================================================================
class _WhatEmNeedsSlide extends FlutterDeckSlideWidget {
  const _WhatEmNeedsSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/what-em-needs',
          title: 'Що потрібно EM?',
          speakerNotes: '''
- Мені не потрібен "senior Ruby developer" — мені потрібна людина яка розуміє
  multi-tenancy, вміє працювати з Salesforce webhooks, і не зламає GDPR.
- Питання мають бути специфічні до НАШОГО проекту.
- Оцінка має бути структурованою — не "gut feeling".
''',
          header: FlutterDeckHeaderConfiguration(title: 'Що потрібно EM?'),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return FlutterDeckSlide.blank(
      builder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Що мені реально потрібно?',
              style: FlutterDeckTheme.of(context).textTheme.title,
            ),
            const SizedBox(height: 40),
            _contrastRow(
              context,
              cross: 'Generic "5+ years Ruby"',
              check: 'Розуміє нашу entity hierarchy',
            ),
            const SizedBox(height: 16),
            _contrastRow(
              context,
              cross: '"Team player"',
              check: 'Працював з multi-platform API (mobile + desktop)',
            ),
            const SizedBox(height: 16),
            _contrastRow(
              context,
              cross: '"Знає SQL"',
              check: 'Може оптимізувати query з multi-tenancy scoping',
            ),
            const SizedBox(height: 16),
            _contrastRow(
              context,
              cross: '"Good communication"',
              check: 'Розуміє GDPR та медичні дані (PII/PHI)',
            ),
            const SizedBox(height: 40),
            Text(
              'Потрібен профіль побудований на РЕАЛЬНОМУ коді проекту',
              style: FlutterDeckTheme.of(context).textTheme.subtitle,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 7: Enter the AI Agent
// =============================================================================
class _EnterAiSlide extends FlutterDeckSlideWidget {
  const _EnterAiSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/enter-ai',
          title: 'AI Agent',
          speakerNotes: '''
- Я попросив AI агента проаналізувати наш codebase.
- Не ChatGPT з промптом "напиши питання для Ruby розробника".
- Агент ЧИТАЄ КОД — бачить реальні моделі, контролери, інтеграції.
- І генерує питання специфічні саме до нашого проекту.
- Я — decision maker. AI — помічник.
''',
          footer: FlutterDeckFooterConfiguration(showFooter: false),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.blank(
      builder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '"Я попросив AI агента проаналізувати\n'
              'наш codebase і згенерувати профіль\n'
              'кандидата на основі реального коду"',
              style: textTheme.title.copyWith(
                fontSize: 48,
                fontStyle: FontStyle.italic,
                color: const Color(0xFF005BBB),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Text(
              '— Тарас, який все ще приймає рішення сам',
              style: textTheme.subtitle,
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 8: Before — Generic JD
// =============================================================================
class _BeforeSlide extends FlutterDeckSlideWidget {
  const _BeforeSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/before',
          title: 'До: Generic JD',
          speakerNotes: '''
- Ось типова вакансія яку ви бачите на DOU/LinkedIn.
- Нічого специфічного. Підходить для будь-якої компанії.
- Кандидат не розуміє що реально буде робити.
''',
          header: FlutterDeckHeaderConfiguration(title: 'ДО: типова вакансія'),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.blank(
      builder: (context) => Center(
        child: Container(
          padding: const EdgeInsets.all(32),
          constraints: const BoxConstraints(maxWidth: 800),
          decoration: BoxDecoration(
            color: Colors.red.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.close, color: Colors.red, size: 28),
                  const SizedBox(width: 8),
                  Text(
                    'Senior Ruby on Rails Developer',
                    style: textTheme.subtitle,
                  ),
                ],
              ),
              const Divider(height: 32),
              Text(
                'Requirements:',
                style: textTheme.bodyLarge.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ...[
                '• 5+ years of Ruby on Rails experience',
                '• Strong knowledge of SQL',
                '• Experience with REST APIs',
                '• Team player with good communication',
                '• Agile/Scrum methodology',
                '• English B2+',
              ].map(
                (line) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(line, style: textTheme.bodyLarge),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Це підходить для будь-якої компанії. Кандидат не знає що реально буде робити.',
                style: textTheme.bodyLarge.copyWith(
                  color: Colors.red,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 9: After — AI-generated (RoR)
// =============================================================================
class _AfterRorSlide extends FlutterDeckSlideWidget {
  const _AfterRorSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/after-ror',
          title: 'Після: AI профіль',
          speakerNotes: '''
- А ось що згенерував агент після аналізу нашого коду.
- Питання специфічні: entity hierarchy, multi-tenancy, Salesforce webhooks.
- Є "Good signals" та "Red Flags" для кожного питання.
- EM отримує готовий structured interview, а не порожній лист.
''',
          header: FlutterDeckHeaderConfiguration(
            title: 'ПІСЛЯ: AI-генерований профіль',
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.blank(
      builder: (context) => Center(
        child: Container(
          padding: const EdgeInsets.all(32),
          constraints: const BoxConstraints(maxWidth: 900),
          decoration: BoxDecoration(
            color: Colors.green.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.green, size: 28),
                  const SizedBox(width: 8),
                  Text('Ruby on Rails — AI Profile', style: textTheme.subtitle),
                ],
              ),
              const Divider(height: 32),
              Text(
                'Агент проаналізував codebase і згенерував:',
                style: textTheme.bodyLarge.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ...[
                '4 soft skill питання — специфічні до домену',
                '8 технічних питань — від API versioning до RBAC',
                'Для кожного: "Good signals" + "Red Flags"',
                'Comparison template для порівняння кандидатів',
              ].map(
                (line) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '  \u2713 ',
                        style: TextStyle(color: Colors.green, fontSize: 18),
                      ),
                      Expanded(child: Text(line, style: textTheme.bodyLarge)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Все побудовано на реальному коді, а не на уяві рекрутера.',
                style: textTheme.bodyLarge.copyWith(
                  color: Colors.green,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 10: Soft Skills deep dive
// =============================================================================
class _SoftSkillsSlide extends FlutterDeckSlideWidget {
  const _SoftSkillsSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/soft-skills',
          title: 'Soft Skills',
          steps: 4,
          speakerNotes: '''
- Покажу реальні приклади з генерованого документа.
- Domain Complexity: "Як ви підходите до вивчення складної бізнес-логіки?"
  Good: документація, діаграми, інкрементальне навчання.
  Red flag: "Просто починаю кодити."
- Collaboration: API documentation, contract-first design.
- Responsibility: PII/PHI, encryption, audit logs.
- Adaptability: "Good enough for now" + tech debt tracking.
''',
          header: FlutterDeckHeaderConfiguration(
            title: 'Soft Skills — реальні приклади',
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.split(
      leftBuilder: (context) => FlutterDeckSlideStepsBuilder(
        builder: (context, stepNumber) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (stepNumber >= 1)
                _titledItem(
                  textTheme,
                  title: 'Domain Complexity',
                  body:
                      '"Nested hierarchy Clinic->Image. Як вивчаєте складну бізнес-логіку?"',
                ),
              if (stepNumber >= 2) ...[
                const SizedBox(height: 20),
                _titledItem(
                  textTheme,
                  title: 'Collaboration',
                  body:
                      '"Backend serves Flutter + Desktop. Як забезпечуєте smooth collaboration?"',
                ),
              ],
              if (stepNumber >= 3) ...[
                const SizedBox(height: 20),
                _titledItem(
                  textTheme,
                  title: 'Responsibility',
                  body:
                      '"Медичні дані під GDPR. Чи можете поділитись досвідом виявлення data risk?"',
                ),
              ],
              if (stepNumber >= 4) ...[
                const SizedBox(height: 20),
                _titledItem(
                  textTheme,
                  title: 'Adaptability',
                  body: '"Clean code vs Fast delivery для клінічних потреб?"',
                ),
              ],
            ],
          ),
        ),
      ),
      rightBuilder: (context) => Center(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.orange.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Для кожного питання:', style: textTheme.subtitle),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.green, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Good:',
                      style: textTheme.bodyLarge.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 36, top: 4),
                child: Text(
                  'Документація, діаграми, інкрементальне навчання',
                  style: textTheme.bodyMedium,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(Icons.flag, color: Colors.red, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Red Flag:',
                      style: textTheme.bodyLarge.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 36, top: 4),
                child: Text(
                  '"Просто починаю кодити і розбираюсь"',
                  style: textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 11: Technical Questions
// =============================================================================
class _TechnicalQuestionsSlide extends FlutterDeckSlideWidget {
  const _TechnicalQuestionsSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/technical',
          title: 'Технічні питання',
          steps: 4,
          speakerNotes: '''
- Architecture: API Versioning (Mobile, Desktop, Salesforce). Service Objects.
- Database: Optimize query з multi-tenancy. Race conditions з maxDevices.
- Integrations: Salesforce webhooks — idempotency, Sidekiq, retry logic.
- Testing/Security: RSpec для Follow-up Management. RBAC з Pundit.
- ВСЕ ЦЕ зі специфіки НАШОГО проекту, не generic.
''',
          header: FlutterDeckHeaderConfiguration(
            title: 'Технічні питання — з реального коду',
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.split(
      leftBuilder: (context) => FlutterDeckSlideStepsBuilder(
        builder: (context, stepNumber) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (stepNumber >= 1)
                _titledItem(
                  textTheme,
                  title: 'Architecture',
                  body:
                      'API Versioning для Mobile, Desktop, Salesforce. Service Objects.',
                ),
              if (stepNumber >= 2) ...[
                const SizedBox(height: 20),
                _titledItem(
                  textTheme,
                  title: 'Database',
                  body:
                      'Optimize query Patient->Images з Clinic multi-tenancy scoping. Race conditions з maxDevices.',
                ),
              ],
              if (stepNumber >= 3) ...[
                const SizedBox(height: 20),
                _titledItem(
                  textTheme,
                  title: 'Integrations',
                  body:
                      'Salesforce webhooks — idempotency. Background jobs з Sidekiq.',
                ),
              ],
              if (stepNumber >= 4) ...[
                const SizedBox(height: 20),
                _titledItem(
                  textTheme,
                  title: 'Testing / Security',
                  body:
                      'RSpec для Follow-up Management. RBAC з Pundit/CanCanCan.',
                ),
              ],
            ],
          ),
        ),
      ),
      rightBuilder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Кожне питання взяте з реального коду проекту.',
              style: textTheme.title,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Text(
              'Кандидат одразу розуміє з чим буде працювати.',
              style: textTheme.subtitle,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 12: Comparison Template
// =============================================================================
class _ComparisonTemplateSlide extends FlutterDeckSlideWidget {
  const _ComparisonTemplateSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/comparison',
          title: 'Comparison Template',
          speakerNotes: '''
- Агент також генерує Comparison Template.
- Markdown таблиця -> copy/paste в Excel -> готово.
- Категорії: Soft Skills, Technical, Summary.
- Оцінка 1-5 + Hire/No Hire.
- Структурований підхід замість "gut feeling".
''',
          header: FlutterDeckHeaderConfiguration(title: 'Comparison Template'),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.blank(
      builder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Structured Evaluation Matrix', style: textTheme.title),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
              ),
              child: Table(
                border: TableBorder.all(
                  color: Colors.grey.withValues(alpha: 0.3),
                  width: 1,
                ),
                columnWidths: const {
                  0: FlexColumnWidth(2),
                  1: FlexColumnWidth(1.5),
                  2: FlexColumnWidth(1.5),
                  3: FlexColumnWidth(1.5),
                },
                children: [
                  _tableRow(context, [
                    'Категорія',
                    'Кандидат 1',
                    'Кандидат 2',
                    'Кандидат 3',
                  ], isHeader: true),
                  _tableRow(context, ['Soft Skills', '', '', '']),
                  _tableRow(context, ['Architecture & API', '', '', '']),
                  _tableRow(context, ['Database', '', '', '']),
                  _tableRow(context, ['Integrations', '', '', '']),
                  _tableRow(context, ['Testing/Security', '', '', '']),
                  _tableRow(context, ['Score (1-5)', '', '', '']),
                  _tableRow(context, ['Hire / No Hire', '', '', '']),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Markdown -> Copy/Paste в Excel -> Готово',
              style: textTheme.bodyLarge.copyWith(fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 13: Cloud Architect — intro
// =============================================================================
class _CloudArchitectIntroSlide extends FlutterDeckSlideWidget {
  const _CloudArchitectIntroSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/cloud-architect',
          title: 'Cloud Architect',
          speakerNotes: '''
- Той самий підхід працює для будь-якої ролі.
- Cloud Software Architect — зовсім інший профіль.
- Агент згенерував 17 оціночних категорій.
- Від EKS Architecture до Zero Trust & IAM.
''',
        ),
      );

  @override
  Widget build(BuildContext context) {
    return FlutterDeckSlide.bigFact(
      title: 'x2',
      subtitle:
          'Той самий підхід — інша роль\n'
          'Cloud Software Architect\n'
          '17 категорій оцінки за 15 хвилин',
      theme: FlutterDeckTheme.of(context).copyWith(
        bigFactSlideTheme: const FlutterDeckBigFactSlideThemeData(
          titleTextStyle: TextStyle(color: Color(0xFF005BBB)),
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 14: Cloud Architect details
// =============================================================================
class _CloudArchitectDetailsSlide extends FlutterDeckSlideWidget {
  const _CloudArchitectDetailsSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/cloud-details',
          title: 'Cloud Architect — деталі',
          steps: 6,
          speakerNotes: '''
- 6 категорій технічних питань.
- Кожна специфічна до нашого стеку: EKS, Rails->Microservices, PostgreSQL+MongoDB+S3.
- Observability: Elastic APM, Grafana, OpenTelemetry.
- Security: GDPR, DICOM/FHIR compliance.
''',
          header: FlutterDeckHeaderConfiguration(
            title: 'Cloud Architect — що згенерував агент',
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.split(
      leftBuilder: (context) => FlutterDeckSlideStepsBuilder(
        builder: (context, stepNumber) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (stepNumber >= 1)
                _titledItem(
                  textTheme,
                  title: 'Cloud & K8s',
                  body: 'EKS topology, container strategy',
                ),
              if (stepNumber >= 2) ...[
                const SizedBox(height: 16),
                _titledItem(
                  textTheme,
                  title: 'Architecture',
                  body: 'Monolith decomposition, API strategy, event-driven',
                ),
              ],
              if (stepNumber >= 3) ...[
                const SizedBox(height: 16),
                _titledItem(
                  textTheme,
                  title: 'Data',
                  body:
                      'Polyglot persistence (PG + Mongo + S3), multi-tenancy isolation',
                ),
              ],
              if (stepNumber >= 4) ...[
                const SizedBox(height: 16),
                _titledItem(
                  textTheme,
                  title: 'Reliability',
                  body: 'Observability stack, resilience patterns, SLAs',
                ),
              ],
              if (stepNumber >= 5) ...[
                const SizedBox(height: 16),
                _titledItem(
                  textTheme,
                  title: 'Security',
                  body: 'Data protection, Zero Trust, GDPR/DICOM compliance',
                ),
              ],
              if (stepNumber >= 6) ...[
                const SizedBox(height: 16),
                _titledItem(
                  textTheme,
                  title: 'DevOps',
                  body: 'GitOps, IaC, independent release cycles',
                ),
              ],
            ],
          ),
        ),
      ),
      rightBuilder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Все специфічне до нашого стеку.',
              style: textTheme.title,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ...[
              'AWS EKS',
              'Rails -> C# Services',
              'Elastic APM + Grafana',
              'Salesforce + Stripe',
            ].map(
              (t) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  t,
                  style: textTheme.subtitle,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 15: Design Exercise
// =============================================================================
class _DesignExerciseSlide extends FlutterDeckSlideWidget {
  const _DesignExerciseSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/design-exercise',
          title: 'Design Exercise',
          speakerNotes: '''
- Агент навіть згенерував architecture design exercise.
- Сценарій: AI analysis service для медичних зображень.
- Dual provider (in-house + external), async pipeline, real-time updates.
- Evaluation criteria: component design, failure handling, observability.
- Це 15-20 хвилинна вправа яку EM може використати одразу.
''',
          header: FlutterDeckHeaderConfiguration(
            title: 'Навіть Design Exercise',
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.blank(
      builder: (context) => Center(
        child: Container(
          padding: const EdgeInsets.all(32),
          constraints: const BoxConstraints(maxWidth: 900),
          decoration: BoxDecoration(
            color: const Color(0xFF005BBB).withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFF005BBB).withValues(alpha: 0.2),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Architecture Design Exercise (15-20 хв)',
                style: textTheme.subtitle,
              ),
              const SizedBox(height: 16),
              Text(
                '"Потрібно додати AI analysis service для медичних зображень.\n'
                'Async processing, два ML провайдери одночасно,\n'
                'real-time результати для лікаря."',
                style: textTheme.bodyLarge.copyWith(
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Агент оцінює:',
                style: textTheme.bodyLarge.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ...[
                'Component Design — async pipeline, not sync',
                'Dual Provider — strategy pattern, feature flags',
                'Data Flow — anonymized images only',
                'Failure Handling — DLQ, retry, timeout',
                'Real-time — WebSocket/SSE, not polling',
                'Observability — metrics per provider, tracing',
              ].map(
                (item) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Text('  \u2022 $item', style: textTheme.bodyLarge),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 16: Time comparison
// =============================================================================
class _TimeComparisonSlide extends FlutterDeckSlideWidget {
  const _TimeComparisonSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/time',
          title: 'Час',
          speakerNotes: '''
- Вручну: 2-3 дні на одну роль. З агентом: ~15 хвилин.
- І якість вища — бо агент бачить ВЕСЬ codebase, а не тільки те що EM пам'ятає.
- Масштабується: нова роль = новий запуск, не нові 2 дні.
''',
        ),
      );

  @override
  Widget build(BuildContext context) {
    return FlutterDeckSlide.split(
      leftBuilder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Вручну',
              style: FlutterDeckTheme.of(context).textTheme.subtitle,
            ),
            const SizedBox(height: 16),
            Text(
              '2-3\nдні',
              style: FlutterDeckTheme.of(
                context,
              ).textTheme.title.copyWith(fontSize: 72, color: Colors.red),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'на одну роль',
              style: FlutterDeckTheme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
      rightBuilder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'З AI агентом',
              style: FlutterDeckTheme.of(context).textTheme.subtitle,
            ),
            const SizedBox(height: 16),
            Text(
              '~15\nхв',
              style: FlutterDeckTheme.of(
                context,
              ).textTheme.title.copyWith(fontSize: 72, color: Colors.green),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'і вища якість',
              style: FlutterDeckTheme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 17: How it works
// =============================================================================
class _HowItWorksSlide extends FlutterDeckSlideWidget {
  const _HowItWorksSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/how',
          title: 'Як це працює',
          steps: 5,
          speakerNotes: '''
- Крок 1: Агент читає codebase (моделі, контролери, конфіг, тести).
- Крок 2: Витягує tech stack + domain-specific patterns.
- Крок 3: Маппить на скіли та знання потрібні для ролі.
- Крок 4: Генерує питання з evaluation criteria.
- Крок 5: Створює comparison template для структурованої оцінки.
- EM ревʼює, править, і використовує.
''',
          header: FlutterDeckHeaderConfiguration(title: 'Як це працює'),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.blank(
      builder: (context) => FlutterDeckSlideStepsBuilder(
        builder: (context, stepNumber) => Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 64),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (stepNumber >= 1)
                  _numberedItem(
                    textTheme,
                    1,
                    title: 'Агент ЧИТАЄ codebase',
                    detail: 'Моделі, контролери, конфіг, тести, інтеграції',
                  ),
                if (stepNumber >= 2) ...[
                  const SizedBox(height: 20),
                  _numberedItem(
                    textTheme,
                    2,
                    title: 'Витягує tech stack + domain patterns',
                    detail: 'Entity hierarchy, multi-tenancy, зовнішні API',
                  ),
                ],
                if (stepNumber >= 3) ...[
                  const SizedBox(height: 20),
                  _numberedItem(
                    textTheme,
                    3,
                    title: 'Маппить на скіли потрібні для ролі',
                    detail: '"Ця інтеграція потребує знання idempotency"',
                  ),
                ],
                if (stepNumber >= 4) ...[
                  const SizedBox(height: 20),
                  _numberedItem(
                    textTheme,
                    4,
                    title: 'Генерує питання + evaluation criteria',
                    detail: 'Good signals, Red Flags для кожного',
                  ),
                ],
                if (stepNumber >= 5) ...[
                  const SizedBox(height: 20),
                  _numberedItem(
                    textTheme,
                    5,
                    title: 'Створює comparison template',
                    detail: 'Markdown -> Excel -> structured evaluation',
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 18: What AI gets right
// =============================================================================
class _AgentStrengthsSlide extends FlutterDeckSlideWidget {
  const _AgentStrengthsSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/strengths',
          title: 'Що AI робить добре',
          speakerNotes: '''
- Domain-specific: питання з реального коду, не generic.
- Consistent: кожен кандидат оцінюється за однаковими критеріями.
- Structured: ready-to-use templates з scoring.
- Scalable: нова роль = новий запуск.
- Bias-aware: менше "gut feeling", більше data.
''',
          header: FlutterDeckHeaderConfiguration(title: 'Що AI робить добре'),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.blank(
      builder: (context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Table(
            columnWidths: const {
              0: IntrinsicColumnWidth(),
              1: FlexColumnWidth(),
            },
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: [
              for (final item in [
                ('Domain-specific', 'Питання з РЕАЛЬНОГО коду, не з Google'),
                ('Consistent', 'Однакові критерії для кожного кандидата'),
                ('Structured', 'Ready-to-use templates зі scoring'),
                ('Scalable', 'Нова роль = новий запуск, не нові 2 дні'),
                ('Bias-aware', 'Менше "gut feeling", більше data'),
              ])
                TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Text(
                        item.$1,
                        style: textTheme.subtitle.copyWith(color: Colors.green),
                        textAlign: TextAlign.right,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 24,
                        top: 12,
                        bottom: 12,
                      ),
                      child: Text(item.$2, style: textTheme.bodyLarge),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 19: What AI gets wrong
// =============================================================================
class _AgentWeaknessesSlide extends FlutterDeckSlideWidget {
  const _AgentWeaknessesSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/weaknesses',
          title: 'Що AI робить погано',
          speakerNotes: '''
- Чесний розділ — без цього нема довіри.
- Culture fit: AI не знає вашу команду.
- Over-testing: може згенерувати 50 питань. Треба різати.
- Context gaps: не бачить Slack, не знає хто вже звільнився.
- Human review: ОБОВ'ЯЗКОВИЙ. AI — draft, EM — final.
''',
          header: FlutterDeckHeaderConfiguration(
            title: 'Що AI робить погано (чесний розділ)',
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.blank(
      builder: (context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Table(
            columnWidths: const {
              0: IntrinsicColumnWidth(),
              1: FlexColumnWidth(),
            },
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: [
              for (final item in [
                ('Culture fit', 'AI не знає вашу команду та її динаміку'),
                ('Over-testing', 'Може згенерувати 50 питань — треба різати'),
                ('Context gaps', 'Не бачить Slack, не знає внутрішні процеси'),
                ('Nuance', 'Не розуміє "нам потрібен саме такий характер"'),
                (
                  'Human review',
                  'ОБОВ\'ЯЗКОВИЙ. AI — draft, EM — final decision',
                ),
              ])
                TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Text(
                        item.$1,
                        style: textTheme.subtitle.copyWith(color: Colors.red),
                        textAlign: TextAlign.right,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 24,
                        top: 12,
                        bottom: 12,
                      ),
                      child: Text(item.$2, style: textTheme.bodyLarge),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 20: Beyond Recruitment
// =============================================================================
class _BeyondRecruitmentSlide extends FlutterDeckSlideWidget {
  const _BeyondRecruitmentSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/beyond',
          title: 'Далі',
          speakerNotes: '''
- Це не тільки про рекрутинг.
- Onboarding docs: агент генерує "what you need to know" для нового розробника.
- Code reviews: AI розуміє контекст проекту і дає кращі ревʼю.
- Tech debt assessment: "ось 10 місць де ви маєте технічний борг".
- Knowledge base: автоматична документація з коду.
''',
          header: FlutterDeckHeaderConfiguration(
            title: 'Далі — не тільки рекрутинг',
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.blank(
      builder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Той самий підхід працює для:', style: textTheme.title),
            const SizedBox(height: 40),
            ...[
              ('Onboarding', '"Що потрібно знати" для нового розробника'),
              ('Code Reviews', 'AI з контекстом проекту = кращі ревʼю'),
              ('Tech Debt', '"Ось 10 місць з технічним боргом"'),
              ('Documentation', 'Автоматична документація з коду'),
              ('Architecture', 'ADR drafts на основі codebase analysis'),
            ].map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 180,
                      child: Text(
                        item.$1,
                        style: textTheme.subtitle.copyWith(
                          color: const Color(0xFF005BBB),
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),
                    const SizedBox(width: 24),
                    SizedBox(
                      width: 500,
                      child: Text(item.$2, style: textTheme.bodyLarge),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 21: Market Reality
// =============================================================================
class _MarketRealitySlide extends FlutterDeckSlideWidget {
  const _MarketRealitySlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/market',
          title: 'Реальність ринку',
          speakerNotes: '''
- Тут зв'язок з доповіддю про зміни ринку.
- Ринок змінився. EM-и починають використовувати AI.
- Це не загроза — це можливість.
- Кандидати які розуміють як AI використовується в процесі — мають перевагу.
''',
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.blank(
      builder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '"Вам розказали що ринок змінився.\n'
              'Я показав одну зі змін —\n'
              'з боку того, хто наймає.\n\n'
              'Це не загроза. Це інструмент."',
              style: textTheme.title.copyWith(
                fontSize: 48,
                fontStyle: FontStyle.italic,
                color: const Color(0xFF005BBB),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Text(
              '— зв\'язок з доповіддю про зміни ринку',
              style: textTheme.subtitle,
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 22: Candidates using AI
// =============================================================================
class _CandidatesUsingAiSlide extends FlutterDeckSlideWidget {
  const _CandidatesUsingAiSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/candidates-ai',
          title: 'А як щодо кандидатів?',
          speakerNotes: '''
- Кандидати теж використовують AI на інтерв'ю.
- Читають з екрану згенеровані відповіді (звучать як Wikipedia).
- Використовують софт щоб "фейкати" зоровий контакт (Nvidia Broadcast).
- АЛЕ: оскільки питання дуже специфічні до нашого домену, GPT дає загальні і часто неправильні відповіді.
- Висновок: EM з AI завжди переграє кандидата з AI.
''',
          header: FlutterDeckHeaderConfiguration(
            title: 'А як щодо кандидатів?',
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.split(
      leftBuilder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Що роблять кандидати:', style: textTheme.subtitle),
            const SizedBox(height: 32),
            _bulletItem(
              context,
              'Читають відповіді з екрану (звучать як Вікіпедія)',
            ),
            const SizedBox(height: 16),
            _bulletItem(
              context,
              'Використовують софт для "корекції зорового контакту" (Nvidia Broadcast, etc.)',
            ),
            const SizedBox(height: 16),
            _bulletItem(context, 'Вбивають питання в ChatGPT під час розмови'),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'І це дуже добре видно з іншої сторони екрану',
                style: textTheme.bodyLarge.copyWith(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
      rightBuilder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Чому це не працює?', style: textTheme.subtitle),
            const SizedBox(height: 32),
            Text(
              'Питання занадто специфічні до нашого домену.',
              style: textTheme.title.copyWith(fontSize: 32),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Text(
              'GPT генерує generic архітектуру замість рішення проблеми multi-tenancy в FotoFinder.',
              style: textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            Text(
              'EM з AI > Кандидат з AI',
              style: textTheme.title.copyWith(color: Colors.green),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 23: Tips for Candidates
// =============================================================================
class _TipsForCandidatesSlide extends FlutterDeckSlideWidget {
  const _TipsForCandidatesSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/tips-candidates',
          title: 'Поради кандидатам',
          steps: 5,
          speakerNotes: '''
- Практична цінність для аудиторії.
- Знайте проект: подивіться GitHub, документацію, tech stack.
- Domain knowledge: медичні дані, фінтех, e-commerce — вивчіть домен.
- Structured thinking: не просто "знаю Ruby" — покажіть як вирішуєте проблеми.
- AI-aware: розумійте що інтерв'юер може використовувати AI.
- Чесність > блеф: Red Flags в оцінці — це саме про блеф.
''',
          header: FlutterDeckHeaderConfiguration(title: 'Поради кандидатам'),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.blank(
      builder: (context) => FlutterDeckSlideStepsBuilder(
        builder: (context, stepNumber) => Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 64),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (stepNumber >= 1)
                  _titledItem(
                    textTheme,
                    title: 'Знайте проект',
                    body: 'Подивіться GitHub, docs, tech stack ДО інтерв\'ю',
                  ),
                if (stepNumber >= 2) ...[
                  const SizedBox(height: 20),
                  _titledItem(
                    textTheme,
                    title: 'Вивчіть домен',
                    body:
                        'Медичні дані? Фінтех? E-commerce? Покажіть що розумієте контекст',
                  ),
                ],
                if (stepNumber >= 3) ...[
                  const SizedBox(height: 20),
                  _titledItem(
                    textTheme,
                    title: 'Structured thinking',
                    body:
                        'Не "знаю Ruby" — а "ось як я вирішую проблему multi-tenancy"',
                  ),
                ],
                if (stepNumber >= 4) ...[
                  const SizedBox(height: 20),
                  _titledItem(
                    textTheme,
                    title: 'Будьте AI-aware',
                    body:
                        'Розумійте що питання можуть бути специфічні до коду проекту',
                  ),
                ],
                if (stepNumber >= 5) ...[
                  const SizedBox(height: 20),
                  _titledItem(
                    textTheme,
                    title: 'Чесність > блеф',
                    body: '"Red Flags" в оцінці — це саме про тих хто блефує',
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 23: Burnout tips
// =============================================================================
class _BurnoutTipsSlide extends FlutterDeckSlideWidget {
  const _BurnoutTipsSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/burnout',
          title: 'Проти вигорання',
          speakerNotes: '''
- Зв'язок з доповіддю про вигорання.
- Рекрутинг — одна з причин вигорання EM-ів.
- AI допомагає зменшити toil (рутинну роботу).
- Не замінює людей — звільняє час для ВАЖЛИВИХ рішень.
- Формула: AI робить draft -> EM робить decision -> менше вигорання.
''',
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.blank(
      builder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '"AI не замінює людей.\n'
              'AI зменшує рутину.\n\n'
              'Менше рутини = більше часу\n'
              'на важливі рішення =\n'
              'менше вигорання."',
              style: textTheme.title.copyWith(
                fontSize: 56,
                fontStyle: FontStyle.italic,
                color: const Color(0xFF005BBB),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// Slide 24: Hiring CTA + Feedback
// =============================================================================
class _HiringCtaSlide extends FlutterDeckSlideWidget {
  const _HiringCtaSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/cta',
          title: 'We\'re Hiring + Feedback',
          speakerNotes: '''
- Casual tone: "Ми шукаємо людей!"
- 3 позиції: RoR, Android, Flutter.
- Запросіть аудиторію залишити фідбек через Mentimeter.
''',
          footer: FlutterDeckFooterConfiguration(showFooter: false),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.blank(
      builder: (context) => Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Left: Hiring
            SizedBox(
              width: 500,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('FotoFinder шукає:', style: textTheme.title),
                  const SizedBox(height: 32),
                  _jobCard(
                    context,
                    'Ruby on Rails',
                    'HUB backend\nMonolith -> Microservices',
                  ),
                  const SizedBox(height: 16),
                  _jobCard(
                    context,
                    'Native Android',
                    'Provisioning, Kiosk, Knox\nenterprise MDM experience',
                  ),
                  const SizedBox(height: 16),
                  _jobCard(
                    context,
                    'Flutter Multiplatform',
                    'Mobile apps\ncross-platform development',
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Підходьте поговорити!',
                    style: textTheme.bodyLarge.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            // Right: Feedback
            Container(
              width: 400,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF005BBB), Color(0xFF16213E)],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'ФІДБЕК',
                    style: textTheme.title.copyWith(
                      color: Colors.white,
                      fontSize: 28,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Залишіть свій\nвідгук',
                    style: textTheme.title.copyWith(
                      color: Colors.white,
                      fontSize: 36,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        'assets/feedback_qr.png',
                        width: 200,
                        height: 200,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'mentimeter.com',
                    style: textTheme.bodyLarge.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Відскануйте QR-код, щоб оцінити доповідь та залишити коментар.',
                    style: textTheme.bodyLarge.copyWith(color: Colors.white),
                    textAlign: TextAlign.center,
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

// =============================================================================
// Slide 25: Q&A
// =============================================================================
class _QaSlide extends FlutterDeckSlideWidget {
  const _QaSlide()
    : super(
        configuration: const FlutterDeckSlideConfiguration(
          route: '/qa',
          title: 'Q&A',
          speakerNotes: '''
- Питання? Підходьте після доповіді.
- Можемо поговорити про AI в рекрутингу, FotoFinder, або кроликів.
''',
          footer: FlutterDeckFooterConfiguration(showFooter: false),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = FlutterDeckTheme.of(context).textTheme;
    return FlutterDeckSlide.blank(
      builder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Питання?', style: textTheme.display),
            const SizedBox(height: 16),
            Text(
              'Можемо поговорити про AI в рекрутингу,\n'
              'FotoFinder, або кроликів \u{1F430}',
              style: textTheme.subtitle,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// Helper widgets
// =============================================================================

Widget _linkButton(
  BuildContext context, {
  required String label,
  required String url,
}) {
  final textTheme = FlutterDeckTheme.of(context).textTheme;
  return MouseRegion(
    cursor: SystemMouseCursors.click,
    child: GestureDetector(
      onTap: () => launchUrl(Uri.parse(url)),
      child: Text(
        label,
        style: textTheme.bodyLarge.copyWith(
          color: const Color(0xFF005BBB),
          decoration: TextDecoration.underline,
          decorationColor: const Color(0xFF005BBB),
        ),
      ),
    ),
  );
}

Widget _bulletItem(BuildContext context, String text) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('\u2022 ', style: FlutterDeckTheme.of(context).textTheme.bodyLarge),
      Expanded(
        child: Text(
          text,
          style: FlutterDeckTheme.of(context).textTheme.bodyLarge,
        ),
      ),
    ],
  );
}

Widget _contrastRow(
  BuildContext context, {
  required String cross,
  required String check,
}) {
  final textTheme = FlutterDeckTheme.of(context).textTheme;
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      SizedBox(
        width: 350,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            const Icon(Icons.close, color: Colors.red, size: 20),
            const SizedBox(width: 8),
            Text(cross, style: textTheme.bodyLarge.copyWith(color: Colors.red)),
          ],
        ),
      ),
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Text('\u2192', style: TextStyle(fontSize: 24)),
      ),
      SizedBox(
        width: 400,
        child: Row(
          children: [
            const Icon(Icons.check, color: Colors.green, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                check,
                style: textTheme.bodyLarge.copyWith(color: Colors.green),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

TableRow _tableRow(
  BuildContext context,
  List<String> cells, {
  bool isHeader = false,
}) {
  return TableRow(
    decoration: isHeader
        ? BoxDecoration(color: const Color(0xFF005BBB).withValues(alpha: 0.1))
        : null,
    children: cells
        .map(
          (cell) => Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              cell,
              style: isHeader
                  ? FlutterDeckTheme.of(
                      context,
                    ).textTheme.bodyLarge.copyWith(fontWeight: FontWeight.bold)
                  : FlutterDeckTheme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ),
        )
        .toList(),
  );
}

Widget _jobCard(BuildContext context, String title, String description) {
  final textTheme = FlutterDeckTheme.of(context).textTheme;
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: const Color(0xFF005BBB).withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFF005BBB).withValues(alpha: 0.2)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: textTheme.subtitle),
        const SizedBox(height: 4),
        Text(description, style: textTheme.bodyLarge),
      ],
    ),
  );
}

Widget _titledItem(
  FlutterDeckTextTheme textTheme, {
  required String title,
  required String body,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        title,
        style: textTheme.bodyLarge.copyWith(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 4),
      Text(body, style: textTheme.bodyMedium),
    ],
  );
}

Widget _numberedItem(
  FlutterDeckTextTheme textTheme,
  int number, {
  required String title,
  required String detail,
}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        width: 36,
        height: 36,
        decoration: const BoxDecoration(
          color: Color(0xFF005BBB),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text(
            '$number',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
      const SizedBox(width: 16),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: textTheme.bodyLarge.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(detail, style: textTheme.bodyMedium),
          ],
        ),
      ),
    ],
  );
}
