import 'package:flutter/material.dart';

void main() {
  runApp(const FirstMobileApp());
}

class FirstMobileApp extends StatelessWidget {
  const FirstMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'First Mobile App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0284C7),
          brightness: Brightness.light,
        ),
      ),
      home: const WaterTrackerPage(),
    );
  }
}

class WaterTrackerPage extends StatefulWidget {
  const WaterTrackerPage({super.key});

  @override
  State<WaterTrackerPage> createState() => _WaterTrackerPageState();
}

class _WaterTrackerPageState extends State<WaterTrackerPage> {
  static const int _mlPerGlass = 250;
  static const List<int> _goalOptions = [6, 8, 10, 12];

  int _dailyGoal = 8;
  final List<DateTime> _logs = [];

  int get _glasses => _logs.length;
  int get _totalMl => _glasses * _mlPerGlass;
  int get _goalMl => _dailyGoal * _mlPerGlass;
  double get _progress => (_glasses / _dailyGoal).clamp(0.0, 1.0);

  String get _statusMessage {
    if (_glasses == 0) {
      return 'Tap "1 Glass" to log your first glass today.';
    }
    if (_glasses < _dailyGoal / 2) {
      return 'Good start! Keep sipping steadily.';
    }
    if (_glasses == _dailyGoal / 2) {
      return 'Halfway there! Keep going.';
    }
    if (_glasses < _dailyGoal) {
      return 'More than halfway there!';
    }
    return 'Daily goal reached! Great job staying hydrated.';
  }

  void _addGlass() {
    setState(() {
      _logs.insert(0, DateTime.now());
    });
  }

  void _removeGlass() {
    if (_logs.isEmpty) return;
    setState(() {
      _logs.removeAt(0);
    });
  }

  Future<void> _confirmReset() async {
    if (_logs.isEmpty) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset today’s log?'),
        content: const Text('This will clear all glasses logged for today.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (!mounted) return;
    if (confirmed == true) {
      setState(() {
        _logs.clear();
      });
    }
  }

  String _formatTime(DateTime dt) {
    final hour = dt.hour.toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Water Tracker'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _logs.isEmpty ? null : _confirmReset,
            tooltip: 'Reset day',
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Progress Card
                  Card(
                    elevation: 0,
                    color: colorScheme.surfaceContainerLow,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(color: colorScheme.outlineVariant),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 28,
                        horizontal: 20,
                      ),
                      child: Column(
                        children: [
                          TweenAnimationBuilder<double>(
                            tween: Tween<double>(begin: 0, end: _progress),
                            duration: const Duration(milliseconds: 350),
                            curve: Curves.easeOutCubic,
                            builder: (context, value, _) {
                              return SizedBox(
                                width: 168,
                                height: 168,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    SizedBox(
                                      width: 168,
                                      height: 168,
                                      child: CircularProgressIndicator(
                                        value: value,
                                        strokeWidth: 12,
                                        strokeCap: StrokeCap.round,
                                        backgroundColor:
                                            colorScheme.surfaceContainerHighest,
                                      ),
                                    ),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.water_drop,
                                          size: 28,
                                          color: colorScheme.primary,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '$_glasses / $_dailyGoal',
                                          style: textTheme.headlineMedium
                                              ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          '$_totalMl / $_goalMl ml',
                                          style: textTheme.bodySmall?.copyWith(
                                            color:
                                                colorScheme.onSurfaceVariant,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 20),
                          Text(
                            _statusMessage,
                            textAlign: TextAlign.center,
                            style: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 22),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              OutlinedButton.icon(
                                onPressed:
                                    _logs.isEmpty ? null : _removeGlass,
                                icon: const Icon(Icons.remove),
                                label: const Text('1'),
                              ),
                              const SizedBox(width: 12),
                              FilledButton.icon(
                                onPressed: _addGlass,
                                icon: const Icon(Icons.add),
                                label: const Text('1 Glass ($_mlPerGlass ml)'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Daily Goal Selector
                  Text(
                    'Daily Goal (glasses)',
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: _goalOptions.map((goal) {
                      return ChoiceChip(
                        label: Text('$goal glasses'),
                        selected: _dailyGoal == goal,
                        onSelected: (selected) {
                          if (selected) {
                            setState(() {
                              _dailyGoal = goal;
                            });
                          }
                        },
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 24),

                  // Today's Log
                  Text(
                    'Today’s Log',
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (_logs.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: colorScheme.outlineVariant),
                      ),
                      child: Text(
                        'No glasses logged yet.',
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    )
                  else
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _logs.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final entryNumber = _logs.length - index;
                        final time = _formatTime(_logs[index]);
                        return ListTile(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(
                              color: colorScheme.outlineVariant,
                            ),
                          ),
                          leading: CircleAvatar(
                            backgroundColor: colorScheme.primaryContainer,
                            child: Icon(
                              Icons.local_drink_outlined,
                              color: colorScheme.onPrimaryContainer,
                              size: 20,
                            ),
                          ),
                          title: Text('Glass #$entryNumber ($_mlPerGlass ml)'),
                          trailing: Text(
                            time,
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
