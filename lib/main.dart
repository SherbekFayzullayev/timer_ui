import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const TimerApp());
}

class TimerApp extends StatelessWidget {
  const TimerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TimerPage(),
    );
  }
}

class TimerPage extends StatefulWidget {
  const TimerPage({super.key});

  @override
  State<TimerPage> createState() => _TimerPageState();
}

class _TimerPageState extends State<TimerPage> {
  int minutes = 15;
  int seconds = 30;

  Timer? timer;
  int totalSeconds = 0;
  bool isRunning = false;

  void startTimer() {
    setState(() {
      isRunning = true;
      totalSeconds = minutes * 60 + seconds;
    });

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (totalSeconds == 0) {
        t.cancel();
        setState(() => isRunning = false);
      } else {
        setState(() {
          totalSeconds--;
        });
      }
    });
  }

  void pauseTimer() {
    timer?.cancel();
    setState(() => isRunning = false);
  }

  void updateTime(bool isMinute, bool isIncrement) {
    setState(() {
      if (!isRunning) {
        if (isMinute) {
          minutes = (minutes + (isIncrement ? 1 : -1)).clamp(0, 59);
        } else {
          seconds = (seconds + (isIncrement ? 1 : -1)).clamp(0, 59);
        }
      }
    });
  }

  String formatTime(int total) {
    int m = total ~/ 60;
    int s = total % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: isRunning
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      formatTime(totalSeconds),
                      style: TextStyle(
                        fontSize: size.width * 0.2,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    IconButton(
                      icon: const Icon(Icons.pause, size: 40),
                      onPressed: pauseTimer,
                    ),
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.arrow_drop_up, size: 40),
                              onPressed: () => updateTime(true, true),
                            ),
                            Text(
                              minutes.toString().padLeft(2, '0'),
                              style: TextStyle(
                                fontSize: size.width * 0.15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.arrow_drop_down, size: 40),
                              onPressed: () => updateTime(true, false),
                            ),
                          ],
                        ),
                        const SizedBox(width: 20),
                        Text(
                          ":",
                          style: TextStyle(
                            fontSize: size.width * 0.15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Column(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.arrow_drop_up, size: 40),
                              onPressed: () => updateTime(false, true),
                            ),
                            Text(
                              seconds.toString().padLeft(2, '0'),
                              style: TextStyle(
                                fontSize: size.width * 0.15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.arrow_drop_down, size: 40),
                              onPressed: () => updateTime(false, false),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    IconButton(
                      icon: const Icon(Icons.play_arrow, size: 50),
                      onPressed: startTimer,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
