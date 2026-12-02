import 'package:flutter/material.dart';

void main() {
  runApp(const ArqonApp());
}

// ---------------------------------------------------------------------------
// Палитра — снята напрямую с реального сайта (computed styles / sage accent).
// ---------------------------------------------------------------------------
class AppColors {
  static const bg = Color(0xFFF4F4F2);
  static const card = Color(0xFFFFFFFF);
  static const cardAlt = Color(0xFFF0F0EE);
  static const line = Color(0xFFE4E4E0);
  static const ink = Color(0xFF1C1E1C);
  static const ink2 = Color(0xFF6B6F6B);
  static const sage = Color(0xFFA6B4A5);
  static const accent = sage;
  static const accentSoft = Color(0xFFE7EBE6);
  static const dark = Color(0xFF1A1C1A);
  static const prioHigh = Color(0xFFB9C7B4);
  static const prioMed = Color(0xFFF0C488);
  static const prioLow = Color(0xFFE2E2DE);
  static const iconTasks = Color(0xFF86B49E);
  static const iconCalendar = Color(0xFF7FA6B8);
  static const iconHabits = Color(0xFFA78BDA);
  static const iconSport = Color(0xFF7DB38F);
  static const iconFinance = Color(0xFF6FB7A5);
}

class ArqonApp extends StatelessWidget {
  const ArqonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ARQON',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.bg,
        fontFamily: 'Segoe UI',
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.accent,
          brightness: Brightness.light,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

// ---------------------------------------------------------------------------
// Демо-данные волны «ПРИМЕР» — те же, что на реальном сайте в демо-режиме.
// Статичный образец, одинаковый для всех — пользовательские данные сюда не
// попадают.
// ---------------------------------------------------------------------------
class DemoTask {
  final String title;
  final String? subtitle;
  final String priority; // Высокий / Средний / Низкий
  final bool done;
  const DemoTask(this.title, this.priority, {this.subtitle, this.done = false});
}

const demoTasks = <DemoTask>[
  DemoTask('Прочитать 30 страниц книги', 'Высокий'),
  DemoTask('Тренировка: грудь и трицепс', 'Средний',
      subtitle: 'Средний приоритет', done: true),
  DemoTask('Вести бюджет проекта', 'Низкий'),
  DemoTask('Изучить 10 новых слов', 'Средний'),
  DemoTask('Медитация перед сном', 'Низкий'),
];

class DemoAgendaItem {
  final String time;
  final String title;
  final Color color;
  const DemoAgendaItem(this.time, this.title, this.color);
}

const demoAgenda = <DemoAgendaItem>[
  DemoAgendaItem('14:50 – 15:20', 'Созвон с командой', AppColors.iconCalendar),
  DemoAgendaItem('16:00 – 16:30', 'Подписать договор', AppColors.iconHabits),
];

class ProgressMetric {
  final String label;
  final int value;
  const ProgressMetric(this.label, this.value);
}

const progressBreakdown = <ProgressMetric>[
  ProgressMetric('Спорт', 92),
  ProgressMetric('Обучение', 76),
  ProgressMetric('Привычки', 85),
  ProgressMetric('Питание', 71),
  ProgressMetric('Финансы', 68),
];

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  bool exampleMode = true;
  bool liteMode = true;
  double fontScale = 1.0;
  List<bool> taskDone = demoTasks.map((t) => t.done).toList();

  void _bumpFont(double delta) {
    setState(() {
      fontScale = (fontScale + delta).clamp(0.9, 1.15);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _Sidebar(),
          Expanded(
            child: MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(fontScale)),
              child: _MainContent(
                exampleMode: exampleMode,
                liteMode: liteMode,
                onToggleExample: (v) => setState(() => exampleMode = v),
                onToggleLite: (v) => setState(() => liteMode = v),
                onFontDown: () => _bumpFont(-0.05),
                onFontUp: () => _bumpFont(0.05),
                taskDone: taskDone,
                onTaskToggle: (i) => setState(() => taskDone[i] = !taskDone[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Левая боковая панель
// ---------------------------------------------------------------------------
class _Sidebar extends StatelessWidget {
  const _Sidebar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      decoration: const BoxDecoration(
        color: AppColors.card,
        border: Border(right: BorderSide(color: AppColors.line)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ARQON',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: 2,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 20),
            const _NavItem(icon: Icons.home_rounded, label: 'Главное', active: true),
            const _NavItem(icon: Icons.calendar_month_rounded, label: 'Моя волна'),
            const _NavItem(icon: Icons.account_balance_wallet_rounded, label: 'Экономика'),
            const SizedBox(height: 22),
            const Text('ВОЛНЫ',
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                    color: AppColors.ink2)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.dark,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.rocket_launch_rounded,
                            size: 16, color: Colors.white),
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text('ПРИМЕР',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 13)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text('День 10',
                      style: TextStyle(color: Colors.white70, fontSize: 12)),
                  const SizedBox(height: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text('ОБРАЗЕЦ',
                        style: TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                            fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Row(
              children: [
                const Icon(Icons.insights_rounded, size: 18, color: AppColors.ink2),
                const SizedBox(width: 8),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Прогресс',
                          style: TextStyle(fontSize: 11, color: AppColors.ink2)),
                      Text('0%',
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink)),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded,
                    size: 18, color: AppColors.ink2),
              ],
            ),
            const SizedBox(height: 14),
            const _SideLink(icon: Icons.brightness_6_rounded, label: 'Сменить тему'),
            const SizedBox(height: 10),
            const _SideLink(icon: Icons.palette_rounded, label: 'Сменить цвет'),
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Container(
                height: 110,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF3C4A3D), Color(0xFF17191B)],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: 10,
                      right: 10,
                      bottom: 10,
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text('Создай свою\nволну',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                    height: 1.2)),
                          ),
                          Container(
                            width: 28,
                            height: 28,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: const Icon(Icons.arrow_forward_rounded,
                                size: 16, color: AppColors.dark),
                          ),
                        ],
                      ),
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

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  const _NavItem({required this.icon, required this.label, this.active = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: active ? AppColors.cardAlt : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: active ? AppColors.ink : AppColors.ink2),
          const SizedBox(width: 10),
          Text(label,
              style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                  color: active ? AppColors.ink : AppColors.ink2)),
        ],
      ),
    );
  }
}

class _SideLink extends StatelessWidget {
  final IconData icon;
  final String label;
  const _SideLink({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.ink2),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontSize: 12.5, color: AppColors.ink2)),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Основной контент
// ---------------------------------------------------------------------------
class _MainContent extends StatelessWidget {
  final bool exampleMode;
  final bool liteMode;
  final ValueChanged<bool> onToggleExample;
  final ValueChanged<bool> onToggleLite;
  final VoidCallback onFontDown;
  final VoidCallback onFontUp;
  final List<bool> taskDone;
  final ValueChanged<int> onTaskToggle;

  const _MainContent({
    required this.exampleMode,
    required this.liteMode,
    required this.onToggleExample,
    required this.onToggleLite,
    required this.onFontDown,
    required this.onFontUp,
    required this.taskDone,
    required this.onTaskToggle,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(28, 18, 28, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Первая строка: заголовок + A-/A+ + Упрощённая + Создать
          Row(
            children: [
              const Text('Главная',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.3,
                      color: AppColors.ink)),
              const SizedBox(width: 10),
              _FontBtn(label: 'A−', onTap: onFontDown),
              const SizedBox(width: 6),
              _FontBtn(label: 'A+', onTap: onFontUp),
              const Spacer(),
              _LiteToggle(value: liteMode, onChanged: onToggleLite),
              const SizedBox(width: 10),
              _CreateButton(onTap: () {}),
            ],
          ),
          const SizedBox(height: 10),
          // Вторая строка: подзаголовок + Пример
          Row(
            children: [
              const Expanded(
                child: Text('Задачи, привычки и деньги',
                    style: TextStyle(
                        fontStyle: FontStyle.italic,
                        color: AppColors.ink2,
                        fontSize: 13.5)),
              ),
              Row(
                children: [
                  const Text('Пример',
                      style: TextStyle(
                          fontWeight: FontWeight.w600, color: AppColors.ink)),
                  const SizedBox(width: 8),
                  Switch(
                    value: exampleMode,
                    activeColor: Colors.white,
                    activeTrackColor: AppColors.sage,
                    onChanged: onToggleExample,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),
          LayoutBuilder(builder: (context, constraints) {
            final cards = const [
              _SummaryCardData('Задачи', '1 из 6', Icons.check_circle_rounded,
                  AppColors.iconTasks),
              _SummaryCardData('Календарь', '2 на сегодня',
                  Icons.calendar_month_rounded, AppColors.iconCalendar),
              _SummaryCardData('Привычки', '3 из 5', Icons.track_changes_rounded,
                  AppColors.iconHabits),
              _SummaryCardData('Спорт', 'подходы 5 из 10',
                  Icons.fitness_center_rounded, AppColors.iconSport),
              _SummaryCardData('Финансы', 'Экономика',
                  Icons.account_balance_wallet_rounded, AppColors.iconFinance),
            ];
            return Wrap(
              spacing: 14,
              runSpacing: 14,
              children: cards
                  .map((c) => SizedBox(width: 176, child: _SummaryCard(data: c)))
                  .toList(),
            );
          }),
          const SizedBox(height: 18),
          LayoutBuilder(builder: (context, constraints) {
            final narrow = constraints.maxWidth < 760;
            final today = _TodayCard(taskDone: taskDone, onTaskToggle: onTaskToggle);
            final calendar = const _CalendarCard();
            if (narrow) {
              return Column(children: [today, const SizedBox(height: 14), calendar]);
            }
            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(flex: 3, child: today),
                  const SizedBox(width: 14),
                  Expanded(flex: 2, child: calendar),
                ],
              ),
            );
          }),
          const SizedBox(height: 14),
          const _ProgressCard(),
        ],
      ),
    );
  }
}

class _FontBtn extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _FontBtn({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 36,
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.cardAlt,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.line, width: 1.2),
        ),
        child: Text(label,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5)),
      ),
    );
  }
}

class _LiteToggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const _LiteToggle({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: value ? AppColors.dark : AppColors.cardAlt,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Упрощённая',
                style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: value ? Colors.white : AppColors.ink2)),
          ],
        ),
      ),
    );
  }
}

class _CreateButton extends StatelessWidget {
  final VoidCallback onTap;
  const _CreateButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: AppColors.dark,
          borderRadius: BorderRadius.circular(999),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.add_rounded, size: 16, color: Colors.white),
            SizedBox(width: 6),
            Text('Создать',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 13)),
          ],
        ),
      ),
    );
  }
}

class _SummaryCardData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  const _SummaryCardData(this.title, this.subtitle, this.icon, this.iconColor);
}

class _SummaryCard extends StatelessWidget {
  final _SummaryCardData data;
  const _SummaryCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: data.iconColor.withValues(alpha: 0.16),
              shape: BoxShape.circle,
            ),
            child: Icon(data.icon, size: 19, color: data.iconColor),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.title,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 13.5)),
                Text(data.subtitle,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 11.5, color: AppColors.ink2)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Облачная погодная иконка — упрощённая копия SVG-облака с реального сайта.
class _CloudWeatherBanner extends StatelessWidget {
  const _CloudWeatherBanner();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topRight: Radius.circular(18),
        bottomRight: Radius.circular(18),
      ),
      child: Container(
        width: 120,
        height: 70,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF9FB4C8), Color(0xFFD7E0EA)],
          ),
        ),
        child: CustomPaint(painter: _CloudPainter()),
      ),
    );
  }
}

class _CloudPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()..color = const Color(0xFF8D97A3).withValues(alpha: 0.7);
    final paint2 = Paint()..color = Colors.white.withValues(alpha: 0.92);
    _cloud(canvas, size.width * 0.55, size.height * 0.62, 30, paint1);
    _cloud(canvas, size.width * 0.72, size.height * 0.5, 26, paint2);
  }

  void _cloud(Canvas canvas, double cx, double cy, double r, Paint paint) {
    canvas.drawCircle(Offset(cx - r * 0.6, cy), r * 0.55, paint);
    canvas.drawCircle(Offset(cx, cy - r * 0.3), r * 0.65, paint);
    canvas.drawCircle(Offset(cx + r * 0.6, cy), r * 0.5, paint);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx, cy + r * 0.2), width: r * 1.6, height: r * 0.6),
        Radius.circular(r * 0.3),
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TodayCard extends StatefulWidget {
  final List<bool> taskDone;
  final ValueChanged<int> onTaskToggle;
  const _TodayCard({required this.taskDone, required this.onTaskToggle});

  @override
  State<_TodayCard> createState() => _TodayCardState();
}

class _TodayCardState extends State<_TodayCard> {
  int filter = 0; // 0 Все, 1 Осталось, 2 Готово

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    const months = [
      'января', 'февраля', 'марта', 'апреля', 'мая', 'июня',
      'июля', 'августа', 'сентября', 'октября', 'ноября', 'декабря'
    ];
    const weekdays = [
      'Понедельник', 'Вторник', 'Среда', 'Четверг', 'Пятница', 'Суббота', 'Воскресенье'
    ];
    final dateLabel = '${now.day} ${months[now.month - 1]}';
    final weekdayLabel = weekdays[now.weekday - 1];

    final visible = <int>[];
    for (var i = 0; i < demoTasks.length; i++) {
      final done = widget.taskDone[i];
      if (filter == 1 && done) continue;
      if (filter == 2 && !done) continue;
      visible.add(i);
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Сегодня',
                                style: TextStyle(color: AppColors.ink2, fontSize: 13)),
                            const SizedBox(height: 2),
                            Text(dateLabel,
                                style: const TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.ink)),
                            Text(weekdayLabel,
                                style: const TextStyle(color: AppColors.ink2, fontSize: 13)),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.cardAlt,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.cloud_rounded, size: 15, color: AppColors.ink2),
                                SizedBox(width: 5),
                                Text('+5°C', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Text('1 из 6',
                                  style: TextStyle(
                                      color: AppColors.sage,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12)),
                              const Icon(Icons.chevron_right_rounded,
                                  size: 14, color: AppColors.sage),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _SegButton(label: 'Все', active: filter == 0, onTap: () => setState(() => filter = 0)),
                    _SegButton(label: 'Осталось', active: filter == 1, onTap: () => setState(() => filter = 1)),
                    _SegButton(label: 'Готово', active: filter == 2, onTap: () => setState(() => filter = 2)),
                  ],
                ),
                const SizedBox(height: 4),
                const Divider(color: AppColors.line, height: 20),
                ...visible.map((i) => _TaskRow(
                      task: demoTasks[i],
                      done: widget.taskDone[i],
                      onTap: () => widget.onTaskToggle(i),
                    )),
                const SizedBox(height: 6),
                Row(
                  children: const [
                    Text('Показать все задачи (6)',
                        style: TextStyle(
                            color: AppColors.sage,
                            fontWeight: FontWeight.w600,
                            fontSize: 13)),
                    SizedBox(width: 4),
                    Icon(Icons.chevron_right_rounded, size: 16, color: AppColors.sage),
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

class _SegButton extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _SegButton({required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: active ? AppColors.dark : AppColors.cardAlt,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(label,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: active ? Colors.white : AppColors.ink2)),
        ),
      ),
    );
  }
}

class _TaskRow extends StatelessWidget {
  final DemoTask task;
  final bool done;
  final VoidCallback onTap;
  const _TaskRow({required this.task, required this.done, required this.onTap});

  Color _prioColor(String p) {
    switch (p) {
      case 'Высокий':
        return AppColors.prioHigh;
      case 'Средний':
        return AppColors.prioMed;
      default:
        return AppColors.prioLow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(
              done ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded,
              size: 20,
              color: done ? AppColors.sage : AppColors.ink2,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13.5,
                        color: AppColors.ink,
                      )),
                  if (task.subtitle != null)
                    Text(task.subtitle!,
                        style: const TextStyle(fontSize: 11.5, color: AppColors.ink2)),
                ],
              ),
            ),
            if (!done)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _prioColor(task.priority),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(task.priority,
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
              )
            else
              const Icon(Icons.more_horiz_rounded, size: 18, color: AppColors.ink2),
          ],
        ),
      ),
    );
  }
}

class _CalendarCard extends StatefulWidget {
  const _CalendarCard();

  @override
  State<_CalendarCard> createState() => _CalendarCardState();
}

class _CalendarCardState extends State<_CalendarCard> {
  late DateTime shown = DateTime(DateTime.now().year, DateTime.now().month, 1);
  int segment = 0; // Месяц / Неделя / День

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final firstOfMonth = DateTime(shown.year, shown.month, 1);
    final daysInMonth = DateTime(shown.year, shown.month + 1, 0).day;
    final daysInPrevMonth = DateTime(shown.year, shown.month, 0).day;
    final leadingBlanks = (firstOfMonth.weekday - 1) % 7;

    const monthNames = [
      'Январь', 'Февраль', 'Март', 'Апрель', 'Май', 'Июнь',
      'Июль', 'Август', 'Сентябрь', 'Октябрь', 'Ноябрь', 'Декабрь'
    ];

    final totalCellsBeforeTrailing = leadingBlanks + daysInMonth;
    final trailingBlanks = (7 - (totalCellsBeforeTrailing % 7)) % 7;

    final cells = <Widget>[];
    for (var i = leadingBlanks; i > 0; i--) {
      cells.add(_DayCell(day: daysInPrevMonth - i + 1, muted: true));
    }
    for (var d = 1; d <= daysInMonth; d++) {
      final isToday = d == now.day && shown.month == now.month && shown.year == now.year;
      cells.add(_DayCell(day: d, muted: false, isToday: isToday));
    }
    for (var d = 1; d <= trailingBlanks; d++) {
      cells.add(_DayCell(day: d, muted: true));
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.calendar_month_rounded, size: 17, color: AppColors.ink2),
              const SizedBox(width: 6),
              const Text('Календарь',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
              const Spacer(),
              InkWell(
                onTap: () => setState(() => shown = DateTime(shown.year, shown.month - 1, 1)),
                child: const Icon(Icons.chevron_left_rounded, size: 18, color: AppColors.ink2),
              ),
              const SizedBox(width: 4),
              InkWell(
                onTap: () => setState(() => shown = DateTime(shown.year, shown.month + 1, 1)),
                child: const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.ink2),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text('${monthNames[shown.month - 1]} ${shown.year}',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _SegButton(label: 'Месяц', active: segment == 0, onTap: () => setState(() => segment = 0)),
              _SegButton(label: 'Неделя', active: segment == 1, onTap: () => setState(() => segment = 1)),
              _SegButton(label: 'День', active: segment == 2, onTap: () => setState(() => segment = 2)),
              InkWell(
                onTap: () => setState(() => shown = DateTime(now.year, now.month, 1)),
                borderRadius: BorderRadius.circular(999),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.line),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text('Сегодня',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const _WeekHeaderRow(),
          const SizedBox(height: 4),
          GridView.count(
            crossAxisCount: 7,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 4,
            crossAxisSpacing: 2,
            childAspectRatio: 1.2,
            children: cells,
          ),
          const SizedBox(height: 10),
          const Divider(color: AppColors.line, height: 1),
          const SizedBox(height: 8),
          Text('${now.day} ${monthNames[now.month - 1].toLowerCase()}',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5)),
          ...demoAgenda.map((a) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Container(
                      width: 3,
                      height: 28,
                      decoration: BoxDecoration(
                          color: a.color, borderRadius: BorderRadius.circular(2)),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(a.title,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 12.5)),
                          Text(a.time,
                              style: const TextStyle(
                                  fontSize: 11, color: AppColors.ink2)),
                        ],
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  final int day;
  final bool muted;
  final bool isToday;
  const _DayCell({required this.day, required this.muted, this.isToday = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isToday ? AppColors.dark : Colors.transparent,
        shape: BoxShape.circle,
      ),
      child: Text('$day',
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
            color: isToday
                ? Colors.white
                : (muted ? AppColors.ink2.withValues(alpha: 0.4) : AppColors.ink),
          )),
    );
  }
}

class _WeekHeaderRow extends StatelessWidget {
  const _WeekHeaderRow();

  @override
  Widget build(BuildContext context) {
    const days = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
    return Row(
      children: days
          .map((d) => Expanded(
                child: Center(
                  child: Text(d,
                      style: const TextStyle(
                          fontSize: 11, color: AppColors.ink2, fontWeight: FontWeight.w600)),
                ),
              ))
          .toList(),
    );
  }
}

class _ProgressCard extends StatefulWidget {
  const _ProgressCard();

  @override
  State<_ProgressCard> createState() => _ProgressCardState();
}

class _ProgressCardState extends State<_ProgressCard> {
  int period = 0; // Неделя / Месяц / Год

  @override
  Widget build(BuildContext context) {
    const periodLabel = ['за неделю', 'за месяц', 'за год'];
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Padding(
                padding: EdgeInsets.only(right: 10, bottom: 6),
                child: Text('Прогресс',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _SegButton(label: 'Неделя', active: period == 0, onTap: () => setState(() => period = 0)),
                    _SegButton(label: 'Месяц', active: period == 1, onTap: () => setState(() => period = 1)),
                    _SegButton(label: 'Год', active: period == 2, onTap: () => setState(() => period = 2)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 104,
                height: 104,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const SizedBox(
                      width: 104,
                      height: 104,
                      child: CircularProgressIndicator(
                        value: 0.71,
                        strokeWidth: 11,
                        backgroundColor: AppColors.line,
                        valueColor: AlwaysStoppedAnimation(AppColors.ink),
                      ),
                    ),
                    const Text('71%',
                        style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                  ],
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Общий прогресс\n${periodLabel[period]}',
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                    const SizedBox(height: 4),
                    const Row(
                      children: [
                        Icon(Icons.arrow_upward_rounded, size: 14, color: AppColors.sage),
                        SizedBox(width: 2),
                        Text('+6%',
                            style: TextStyle(
                                color: AppColors.sage,
                                fontWeight: FontWeight.w700,
                                fontSize: 13)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: AppColors.line, height: 1),
          const SizedBox(height: 12),
          LayoutBuilder(builder: (context, c) {
            final narrow = c.maxWidth < 560;
            final items = progressBreakdown
                .map((m) => _ProgressMetricTile(metric: m))
                .toList();
            if (narrow) {
              return Wrap(spacing: 18, runSpacing: 10, children: items);
            }
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: items,
            );
          }),
        ],
      ),
    );
  }
}

class _ProgressMetricTile extends StatelessWidget {
  final ProgressMetric metric;
  const _ProgressMetricTile({required this.metric});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('${metric.value}%',
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
        const SizedBox(height: 2),
        Text(metric.label,
            style: const TextStyle(fontSize: 11.5, color: AppColors.ink2)),
      ],
    );
  }
}
