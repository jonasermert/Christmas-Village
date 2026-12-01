import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/christmas_date_utils.dart';

class ChristmasCountdown extends StatefulWidget {
  const ChristmasCountdown({super.key});

  @override
  State<ChristmasCountdown> createState() => _ChristmasCountdownState();
}

class _ChristmasCountdownState extends State<ChristmasCountdown> {
  late Timer _timer;

  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;

      setState(() {
        _now = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();

    super.dispose();
  }

  Widget _timeUnit(int value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value.toString().padLeft(2, '0'),

          style: const TextStyle(
            color: Color(0xFFE9C987),
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),

        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 10),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final target = ChristmasDateUtils.christmasEve(_now.year);

    final difference = target.difference(_now);

    if (difference.isNegative || difference == Duration.zero) {
      return const Padding(
        padding: EdgeInsets.all(12),
        child: Text(
          'Frohe Weihnachten!',
          style: TextStyle(
            color: Color(0xFFE9C987),
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    final days = difference.inDays;
    final hours = difference.inHours % 24;
    final minutes = difference.inMinutes % 60;
    final seconds = difference.inSeconds % 60;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),

      decoration: BoxDecoration(
        color: const Color(0xFF142338),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE9C987).withValues(alpha: 0.25),
        ),
      ),

      child: Column(
        children: [
          const Text(
            'BIS HEILIGABEND',
            style: TextStyle(
              color: Colors.white70,
              letterSpacing: 2,
              fontSize: 10,
            ),
          ),

          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

            children: [
              _timeUnit(days, 'Tage'),
              _timeUnit(hours, 'Stunden'),
              _timeUnit(minutes, 'Minuten'),
              _timeUnit(seconds, 'Sekunden'),
            ],
          ),
        ],
      ),
    );
  }
}
