import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const ArqonApp());
}

// ---------------------------------------------------------------------------
// Палитра — приближение к текущей светлой теме tracker_2.html.
// ---------------------------------------------------------------------------
class AppColors {
  static const bg = Color(0xFFF4F4F2);
  static const card = Color(0xFFFFFFFF);
  static const cardAlt = Color(0xFFF0F0EE);
  static const line = Color(0xFFE4E4E0);
  static const ink = Color(0xFF1C1E1C);
  static const ink2 = Color(0xFF6B6F6B);
  static const accent = Color(0xFF4F6F52);
  static const accentSoft = Color(0xFFDCE6DC);
  static const dark = Color(0xFF1A1C1A);
  static const prioHigh = Color(0xFFB9C7B4);
  static const prioMed = Color(0xFFF0C488);
  static const prioLow = Color(0xFFE2E2DE);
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
// Демо-данные волны «ПРИМЕР» — те же, что показывает веб-версия в режиме
// предпросмотра. Это статичный образец, пользовательские данные сюда не
// попадают (см. правило: волна ПРИМЕР всегда одинаковая для всех).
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
  DemoAgendaItem('09:00 – 10:30', 'Тренировка', AppColors.accent),
  DemoAgendaItem('12:00 – 13:00', 'Английский язык', Color(0xFF8E9AC9)),
];

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  bool exampleMode = true;
  double fontScale = 1.0;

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
                onToggleExample: (v) => setState(() => exampleMode = v),
                onFontDown: () => _bumpFont(-0.05),
                onFontUp: () => _bumpFont(0.05),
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
                  const Text('День 11',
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
  final ValueChanged<bool> onToggleExample;
  final VoidCallback onFontDown;
  final VoidCallback onFontUp;

  const _MainContent({
    required this.exampleMode,
    required this.onToggleExample,
    required this.onFontDown,
    required this.onFontUp,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(28, 22, 28, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('Главное',
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink)),
              const SizedBox(width: 10),
              _FontBtn(label: 'A−', onTap: onFontDown),
              const SizedBox(width: 6),
              _FontBtn(label: 'A+', onTap: onFontUp),
              const Spacer(),
              Row(
                children: [
                  const Text('Пример',
                      style: TextStyle(
                          fontWeight: FontWeight.w600, color: AppColors.ink)),
                  const SizedBox(width: 8),
                  Switch(
                    value: exampleMode,
                    activeColor: Colors.white,
                    activeTrackColor: AppColors.accent,
                    onChanged: onToggleExample,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text('Задачи, привычки и деньги',
              style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: AppColors.ink2,
                  fontSize: 13.5)),
          const SizedBox(height: 18),
          LayoutBuilder(builder: (context, constraints) {
            final cards = const [
              _SummaryCardData('Задачи', '1 из 6', Icons.check_circle_rounded,
                  Color(0xFFDCE6DC)),
              _SummaryCardData('Календарь', '2 на сегодня',
                  Icons.calendar_month_rounded, Color(0xFFDCE2EC)),
              _SummaryCardData('Привычки', '3 из 5', Icons.track_changes_rounded,
                  Color(0xFFE6DCEC)),
              _SummaryCardData('Спорт', 'подходы', Icons.fitness_center_rounded,
                  Color(0xFFDCE6DC)),
              _SummaryCardData('Финансы', 'Экономика',
                  Icons.account_balance_wallet_rounded, Color(0xFFDCE6DC)),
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
            final today = _TodayCard(exampleMode: exampleMode);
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
      borderRadius: BorderRadius.circular(50),
      child: Container(
        width: 34,
        height: 34,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.card,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.line, width: 1.3),
        ),
        child: Text(label,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5)),
      ),
    );
  }
}

class _SummaryCardData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconBg;
  const _SummaryCardData(this.title, this.subtitle, this.icon, this.iconBg);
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
              color: data.iconBg,
              shape: BoxShape.circle,
            ),
            child: Icon(data.icon, size: 19, color: AppColors.ink),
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

class _TodayCard extends StatelessWidget {
  final bool exampleMode;
  const _TodayCard({required this.exampleMode});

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
          Row(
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
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: AppColors.ink)),
                    Text(weekdayLabel,
                        style: const TextStyle(color: AppColors.ink2, fontSize: 13)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.cardAlt,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.wb_sunny_rounded, size: 18, color: Colors.orange),
                    SizedBox(width: 6),
                    Text('0°C', style: TextStyle(fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(color: AppColors.line, height: 1),
          const SizedBox(height: 10),
          ...demoTasks.map((t) => _TaskRow(task: t)),
          const SizedBox(height: 6),
          Row(
            children: const [
              Text('Показать все задачи (6)',
                  style: TextStyle(
                      color: AppColors.accent,
                      fontWeight: FontWeight.w600,
                      fontSize: 13)),
              SizedBox(width: 4),
              Icon(Icons.chevron_right_rounded, size: 16, color: AppColors.accent),
            ],
          ),
        ],
      ),
    );
  }
}

class _TaskRow extends StatelessWidget {
  final DemoTask task;
  const _TaskRow({required this.task});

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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            task.done ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded,
            size: 20,
            color: task.done ? AppColors.accent : AppColors.ink2,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(task.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13.5,
                      decoration: task.done ? TextDecoration.none : TextDecoration.none,
                      color: AppColors.ink,
                    )),
                if (task.subtitle != null)
                  Text(task.subtitle!,
                      style: const TextStyle(fontSize: 11.5, color: AppColors.ink2)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _prioColor(task.priority),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(task.priority,
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

class _CalendarCard extends StatelessWidget {
  const _CalendarCard();

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final firstOfMonth = DateTime(now.year, now.month, 1);
    final daysInMonth = DateTime(now.year, now.month + 1, 0).day;
    // Понедельник = 0 ... Воскресенье = 6
    final leadingBlanks = (firstOfMonth.weekday - 1) % 7;

    const monthNames = [
      'Январь', 'Февраль', 'Март', 'Апрель', 'Май', 'Июнь',
      'Июль', 'Август', 'Сентябрь', 'Октябрь', 'Ноябрь', 'Декабрь'
    ];

    final cells = <Widget>[];
    for (var i = 0; i < leadingBlanks; i++) {
      cells.add(const SizedBox());
    }
    for (var d = 1; d <= daysInMonth; d++) {
      final isToday = d == now.day;
      cells.add(Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isToday ? AppColors.dark : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Text('$d',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
              color: isToday ? Colors.white : AppColors.ink,
            )),
      ));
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
              const Icon(Icons.chevron_left_rounded, size: 18, color: AppColors.ink2),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.ink2),
            ],
          ),
          const SizedBox(height: 10),
          Text('${monthNames[now.month - 1]} ${now.year}',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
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

class _ProgressCard extends StatelessWidget {
  const _ProgressCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 72,
            height: 72,
            child: Stack(
              alignment: Alignment.center,
              children: [
                const SizedBox(
                  width: 72,
                  height: 72,
                  child: CircularProgressIndicator(
                    value: 0.71,
                    strokeWidth: 7,
                    backgroundColor: AppColors.cardAlt,
                    valueColor: AlwaysStoppedAnimation(AppColors.accent),
                  ),
                ),
                const Text('71%',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Прогресс',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                SizedBox(height: 4),
                Text('Общий прогресс за неделю',
                    style: TextStyle(color: AppColors.ink2, fontSize: 12.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
