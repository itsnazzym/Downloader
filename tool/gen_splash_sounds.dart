// Synthesizes the start-up splash sounds (one intro and one landing per
// design) from the scores of the splash canvas, into assets/sounds/splash/.
//
//   dart run tool/gen_splash_sounds.dart
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

const _rate = 44100;

/// One sound event. Times and durations in milliseconds.
sealed class _Event {
  const _Event(this.at, this.dur, this.gain);
  final double at;
  final double dur;
  final double gain;
}

class _Tone extends _Event {
  const _Tone(
    super.at,
    this.f,
    this.f2,
    super.dur,
    super.gain, [
    this.wave = 'sine',
  ]);
  final double f;
  final double f2; // 0: no glide
  final String wave;
}

class _Noise extends _Event {
  const _Noise(super.at, super.dur, super.gain, this.f1, [this.f2 = 0]);
  final double f1;
  final double f2; // 0: fixed band
}

_Tone tone(num at, num f, num f2, num durS, num gain, [String wave = 'sine']) =>
    _Tone(
      at.toDouble(),
      f.toDouble(),
      f2.toDouble(),
      durS * 1000.0,
      gain.toDouble(),
      wave,
    );

_Noise noise(num at, num durS, num gain, num f1, [num f2 = 0]) => _Noise(
  at.toDouble(),
  durS * 1000.0,
  gain.toDouble(),
  f1.toDouble(),
  f2.toDouble(),
);

List<_Event> each(int n, _Event Function(int i) fn) => [
  for (var i = 0; i < n; i++) fn(i),
];

/// The intro plays from the first frame; F(part) is a share of the 1.6 s
/// intro. The landing plays when the exit starts (lead-ins are clamped).
double f(double part, [num ms = 0]) => 1600 * part + ms;

const penta = [523, 587, 698, 784, 1047];

final scores = <String, (List<_Event>, List<_Event>)>{
  'signal': (
    [
      tone(0, 520, 1040, 0.16, 0.1),
      noise(60, 0.6, 0.04, 400, 4000),
      ...each(
        7,
        (i) => tone(300 + 45 * i, 1800 + 60 * i, 0, 0.03, 0.03, 'triangle'),
      ),
      tone(900, 880, 440, 0.12, 0.05),
    ],
    [
      noise(0, 0.45, 0.05, 600, 5000),
      tone(0, 660, 0, 0.08, 0.08),
      tone(90, 990, 0, 0.25, 0.09),
    ],
  ),
  'porcelaine': (
    [
      tone(0, 523, 0, 0.5, 0.08),
      tone(90, 784, 0, 0.6, 0.05),
      ...each(
        6,
        (i) => tone(
          520 + 50 * i,
          [523, 587, 659, 784, 880, 1047][i],
          0,
          0.25,
          0.04,
          'triangle',
        ),
      ),
    ],
    [
      tone(0, 523, 0, 0.7, 0.06),
      tone(0, 659, 0, 0.7, 0.05),
      tone(0, 784, 0, 0.8, 0.05),
      noise(0, 0.5, 0.02, 2000, 6000),
    ],
  ),
  'pastille': (
    [
      ...each(6, (i) => tone(30 * i, 300 + 70 * i, 600 + 140 * i, 0.12, 0.09)),
      ...each(6, (i) => tone(560 + 70 * i, 500 + 60 * i, 250, 0.1, 0.05)),
    ],
    [
      ...each(6, (i) => tone(25 * i, 900 - 90 * i, 300, 0.14, 0.07)),
      tone(180, 110, 55, 0.3, 0.12),
    ],
  ),
  'studio': (
    [
      noise(0, 0.7, 0.05, 300, 3000),
      ...each(4, (i) => noise(300 + 60 * i, 0.08, 0.02, 5000)),
    ],
    [
      noise(0, 0.03, 0.05, 3000),
      tone(0, 1320, 0, 0.06, 0.05),
      tone(320, 440, 0, 0.3, 0.03),
    ],
  ),
  'terminal': (
    [
      tone(0, 110, 0, 0.2, 0.04, 'square'),
      ...each(7, (i) => noise(18 * i, 0.012, 0.08, 3500)),
      ...each(14, (i) => noise(170 + 18 * i, 0.012, 0.07, 3500)),
      ...each(20, (i) => noise(480 + 35 * i, 0.012, 0.06, 3500)),
      ...each(12, (i) => noise(f(0.36, 50 * i), 0.012, 0.06, 3500)),
      ...each(12, (i) => noise(f(0.6, 50 * i), 0.012, 0.06, 3500)),
      tone(f(0.9), 660, 0, 0.05, 0.04, 'square'),
    ],
    [tone(0, 880, 0, 0.09, 0.06, 'square')],
  ),
  'nocturne': (
    [
      ...each(5, (i) => tone(200 + 90 * i, penta[i], 0, 0.9, 0.05)),
      ...each(
        5,
        (i) => tone(f(0.2 * (i + 1)), penta[i] * 2, 0, 0.5, 0.03, 'triangle'),
      ),
    ],
    [
      ...each(5, (i) => tone(40 * i, penta[4 - i], 0, 0.6, 0.05)),
      tone(0, 131, 0, 1.0, 0.06),
    ],
  ),
  'oled': (
    [
      noise(0, 0.5, 0.03, 8000, 1000),
      ...each(6, (i) => tone(40 * i, 2200 + 200 * i, 0, 0.02, 0.03, 'square')),
      tone(300, 1760, 0, 0.3, 0.05),
    ],
    [tone(0, 1200, 60, 0.22, 0.08, 'sawtooth'), tone(180, 2093, 0, 0.25, 0.06)],
  ),
  'ios': (
    [
      tone(0, 1318, 0, 0.35, 0.07),
      tone(20, 1975, 0, 0.25, 0.04),
      noise(400, 1.0, 0.02, 800, 5000),
      tone(900, 1568, 0, 0.12, 0.03),
    ],
    [
      noise(0, 0.45, 0.04, 3000, 500),
      tone(60, 784, 0, 0.3, 0.06),
      tone(190, 1175, 0, 0.5, 0.07),
    ],
  ),
};

/// Exponential ramp from [a] to [b] over 0..1 (WebAudio's ramp).
double _ramp(double a, double b, double u) => a * math.pow(b / a, u);

/// Gain envelope: up to [peak] at [rise] (share of [dur]), then down to silence.
double _envelope(double t, double dur, double peak, double rise) {
  const floor = 0.0001;
  if (t < rise) return _ramp(floor, peak, t / rise);
  return _ramp(peak, floor, ((t - rise) / (dur - rise)).clamp(0, 1));
}

Float64List render(List<_Event> events, math.Random random) {
  final end = events.map((e) => e.at + e.dur).reduce(math.max) + 40;
  final out = Float64List((end / 1000 * _rate).ceil());
  for (final e in events) {
    final start = (e.at / 1000 * _rate).round();
    final n = (e.dur / 1000 * _rate).round();
    final dur = e.dur / 1000;
    switch (e) {
      case _Tone():
        var phase = 0.0;
        for (var k = 0; k < n; k++) {
          final t = k / _rate;
          final hz = e.f2 > 0 ? _ramp(e.f, e.f2, t / dur) : e.f;
          phase = (phase + hz / _rate) % 1;
          final v = switch (e.wave) {
            'square' => phase < 0.5 ? 1.0 : -1.0,
            'triangle' => 1 - 4 * (phase - 0.5).abs(),
            'sawtooth' => 2 * phase - 1,
            _ => math.sin(2 * math.pi * phase),
          };
          out[start + k] += v * _envelope(t, dur, e.gain, 0.008);
        }
      case _Noise():
        // Band-pass biquad (RBJ, Q 1.2) with a gliding centre frequency.
        var x1 = 0.0, x2 = 0.0, y1 = 0.0, y2 = 0.0;
        for (var k = 0; k < n; k++) {
          final t = k / _rate;
          final hz = e.f2 > 0 ? _ramp(e.f1, e.f2, t / dur) : e.f1;
          final w0 = 2 * math.pi * hz / _rate;
          final alpha = math.sin(w0) / (2 * 1.2);
          final a0 = 1 + alpha;
          final x = random.nextDouble() * 2 - 1;
          final y =
              (alpha * x -
                  alpha * x2 +
                  2 * math.cos(w0) * y1 -
                  (1 - alpha) * y2) /
              a0;
          x2 = x1;
          x1 = x;
          y2 = y1;
          y1 = y;
          out[start + k] += y * _envelope(t, dur, e.gain, dur * 0.3);
        }
    }
  }
  return out;
}

/// Every file peaks at the same level (about -7 dBFS), quiet or busy score.
Float64List normalize(Float64List samples, [double peak = 0.45]) {
  final top = samples.fold<double>(0, (m, v) => math.max(m, v.abs()));
  if (top == 0) return samples;
  return Float64List.fromList([for (final v in samples) v * peak / top]);
}

Uint8List wav(Float64List samples) {
  final data = ByteData(44 + samples.length * 2);
  void ascii(int at, String s) {
    for (var i = 0; i < s.length; i++) {
      data.setUint8(at + i, s.codeUnitAt(i));
    }
  }

  ascii(0, 'RIFF');
  data.setUint32(4, 36 + samples.length * 2, Endian.little);
  ascii(8, 'WAVE');
  ascii(12, 'fmt ');
  data.setUint32(16, 16, Endian.little);
  data.setUint16(20, 1, Endian.little); // PCM
  data.setUint16(22, 1, Endian.little); // mono
  data.setUint32(24, _rate, Endian.little);
  data.setUint32(28, _rate * 2, Endian.little);
  data.setUint16(32, 2, Endian.little);
  data.setUint16(34, 16, Endian.little);
  ascii(36, 'data');
  data.setUint32(40, samples.length * 2, Endian.little);
  for (var i = 0; i < samples.length; i++) {
    final v = (samples[i].clamp(-1.0, 1.0) * 32767).round();
    data.setInt16(44 + i * 2, v, Endian.little);
  }
  return data.buffer.asUint8List();
}

void main() {
  final dir = Directory('assets/sounds/splash')..createSync(recursive: true);
  final random = math.Random(7); // same noise on every run
  for (final MapEntry(key: id, value: (intro, landing)) in scores.entries) {
    for (final (part, events) in [('in', intro), ('out', landing)]) {
      final file = File('${dir.path}/${id}_$part.wav');
      file.writeAsBytesSync(wav(normalize(render(events, random))));
      stdout.writeln('${file.path} ${file.lengthSync()} bytes');
    }
  }
}
