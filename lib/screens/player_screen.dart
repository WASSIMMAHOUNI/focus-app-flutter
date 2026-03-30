import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:focusapp/data/categories_data.dart';
import 'package:focusapp/models/sound.dart';
import 'package:focusapp/providers/audio_provider.dart';
import 'package:focusapp/widgets/rain_painter.dart';

class PlayerScreen extends ConsumerStatefulWidget {
  final String soundId;
  const PlayerScreen({required this.soundId, super.key});

  @override
  ConsumerState<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends ConsumerState<PlayerScreen>
    with TickerProviderStateMixin {
  late AnimationController _rainController;
  String _selectedTimer = '∞ Forever';

  // Timer variables
  Timer? _countdownTimer;
  int _secondsRemaining = 0;
  bool _timerRunning = false;

  SoundModel? _findSound(String id) {
    for (final cat in categories) {
      for (final sound in cat.sounds) {
        if (sound.id == id) return sound;
      }
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    _rainController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final sound = _findSound(widget.soundId);
      if (sound != null) {
        ref.read(audioProvider.notifier).play(sound);
      }
    });
  }

  void _exitPlayer() {
    _countdownTimer?.cancel();
    ref.read(audioProvider.notifier).stop();
  }

  // Called when user taps a timer button
  void _onTimerSelected(String label) {
    // Cancel any existing timer first
    _countdownTimer?.cancel();

    setState(() {
      _selectedTimer = label;
      _timerRunning = false;
      _secondsRemaining = 0;
    });

    if (label == '30 min') {
      _startTimer(30 * 60);
    } else if (label == '1 hour') {
      _startTimer(60 * 60);
    }
    // '∞ Forever' just cancels the timer, audio keeps playing
  }

  void _startTimer(int seconds) {
    setState(() {
      _secondsRemaining = seconds;
      _timerRunning = true;
    });

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        _secondsRemaining--;
      });

      if (_secondsRemaining <= 0) {
        timer.cancel();
        _onTimerFinished();
      }
    });
  }

  void _onTimerFinished() {
    ref.read(audioProvider.notifier).stop();
    setState(() {
      _timerRunning = false;
      _selectedTimer = '∞ Forever';
    });
    // Show a small snackbar so user knows it stopped
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Sleep timer ended — good rest 🌙'),
          backgroundColor: Colors.black87,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      // Navigate home after a short delay
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) context.go('/');
      });
    }
  }

  // Format seconds into mm:ss for display
  String _formatTime(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  void dispose() {
    _rainController.dispose();
    _countdownTimer?.cancel();
    ref.read(audioProvider.notifier).stop(); // ← add this line
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sound = _findSound(widget.soundId);
    if (sound == null) {
      return const Scaffold(body: Center(child: Text('Sound not found')));
    }

    final isRain = sound.environment == EnvironmentType.rain;

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (!didPop) {
          _exitPlayer();
          context.pop();
        }
      },
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            // Background
            Image.asset(sound.imagePath, fit: BoxFit.cover),

            // Gradient overlay
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.1),
                    Colors.black.withOpacity(0.75),
                  ],
                ),
              ),
            ),

            // Rain animation
            if (isRain)
              AnimatedBuilder(
                animation: _rainController,
                builder: (_, __) => CustomPaint(
                  painter: RainPainter(_rainController.value),
                  size: Size.infinite,
                ),
              ),

            // UI
            SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back button
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: GestureDetector(
                      onTap: () {
                        _exitPlayer();
                        context.pop();
                      },

                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.2),
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),

                  const Spacer(),

                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'NOW PLAYING',
                          style: TextStyle(
                            fontSize: 10,
                            letterSpacing: 2,
                            color: Colors.white.withOpacity(0.55),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          sound.name,
                          style: GoogleFonts.cormorantGaramond(
                            fontSize: 40,
                            fontWeight: FontWeight.w300,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          sound.description,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white.withOpacity(0.5),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Countdown display (only shows when timer is running)
                        if (_timerRunning)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.timer_outlined,
                                  color: Colors.white70,
                                  size: 16,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'Stops in ${_formatTime(_secondsRemaining)}',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.white.withOpacity(0.7),
                                    letterSpacing: 0.3,
                                  ),
                                ),
                              ],
                            ),
                          ),

                        // Timer buttons
                        Row(
                          children: ['∞ Forever', '30 min', '1 hour'].map((t) {
                            final isActive = _selectedTimer == t;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: GestureDetector(
                                onTap: () => _onTimerSelected(t),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 7,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isActive
                                        ? Colors.white.withOpacity(0.9)
                                        : Colors.white.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: isActive
                                          ? Colors.transparent
                                          : Colors.white.withOpacity(0.25),
                                    ),
                                  ),
                                  child: Text(
                                    t,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: isActive
                                          ? const Color(0xFF2A2520)
                                          : Colors.white.withOpacity(0.8),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 20),

                        // Action buttons
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  _exitPlayer();
                                  context.pop();
                                },
                                child: Container(
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.92),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  alignment: Alignment.center,
                                  child: const Text(
                                    'Change Sound',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF2A2520),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  _exitPlayer();
                                  context.go('/');
                                },
                                child: Container(
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.12),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.2),
                                    ),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    'Home',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white.withOpacity(0.85),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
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
}
