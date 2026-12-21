import 'package:flutter/material.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({
    super.key,
    required this.title,
    required this.amount,
    required this.detail,
    required this.footerLabel,
    this.footerDetail,
    this.progress,
    this.progressLabel,
    this.action,
    this.warn = false,
  });

  static const foreground = Color(0xFFFFF3EB);
  static const _muted = Color(0xFFF0CBC5);
  static const _coral = Color(0xFFFFAD98);

  final String title;
  final String amount;
  final String detail;
  final String footerLabel;
  final String? footerDetail;
  final double? progress;
  final String? progressLabel;
  final Widget? action;
  final bool warn;

  @override
  Widget build(BuildContext context) {
    final heading = Text(
      title,
      style: const TextStyle(
        color: _muted,
        fontSize: 11,
        letterSpacing: 2,
        fontWeight: FontWeight.w700,
      ),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF382331), Color(0xFF653347)],
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
          ),
        ),
        child: Stack(
          children: [
            const Positioned(
              right: -35,
              top: -65,
              child: IgnorePointer(
                child: CustomPaint(size: Size(216, 216), painter: _TargetArt()),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (action case final control?)
                    Row(
                      children: [
                        Expanded(child: heading),
                        control,
                      ],
                    )
                  else
                    heading,
                  const SizedBox(height: 13),
                  Text(
                    amount,
                    style: TextStyle(
                      color: warn ? _coral : foreground,
                      fontSize: 36,
                      letterSpacing: -1.5,
                      height: 1.12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(detail, style: const TextStyle(color: _muted)),
                  if (progress case final value?) ...[
                    const SizedBox(height: 23),
                    LinearProgressIndicator(
                      value: value,
                      semanticsLabel: progressLabel,
                      minHeight: 7,
                      borderRadius: BorderRadius.circular(8),
                      color: _coral,
                      backgroundColor: const Color(0xFF805566),
                    ),
                    const SizedBox(height: 9),
                  ] else
                    const SizedBox(height: 16),
                  Wrap(
                    spacing: 16,
                    runSpacing: 4,
                    children: [
                      Text(
                        footerLabel,
                        style: const TextStyle(
                          color: foreground,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (footerDetail case final text?)
                        Text(text, style: const TextStyle(color: _muted)),
                    ],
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

class _TargetArt extends CustomPainter {
  const _TargetArt();

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final line = Paint()
      ..color = const Color(0x46FFB7A5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (final radius in [27.0, 48.0, 70.0, 92.0, 106.0]) {
      canvas.drawCircle(center, radius, line);
    }
    canvas.drawLine(center.translate(-106, 0), center.translate(106, 0), line);
    canvas.drawLine(center.translate(0, -106), center.translate(0, 106), line);
    final dot = Paint()..color = const Color(0xFFFFAD98);
    canvas.drawCircle(center, 4, dot);
    canvas.drawCircle(center.translate(-42, 56), 3, dot);
  }

  @override
  bool shouldRepaint(_TargetArt oldDelegate) => false;
}
