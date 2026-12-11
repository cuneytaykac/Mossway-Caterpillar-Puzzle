# -*- coding: utf-8 -*-
"""Tasarım tuvalindeki bariyer SVG'lerini Dart çizim koduna çevirir."""
import re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(Path(__file__).resolve().parent))
import bar

NAMES = {}
for m in re.finditer(r'static const (\w+) = Color\(0x([0-9A-Fa-f]{8})\);',
                     open(ROOT / 'lib/core/theme/mw_colors.dart', encoding='utf-8').read()):
    NAMES.setdefault('#' + m.group(2)[2:].upper(), m.group(1))

def color(hexv, opacity=None):
    h = hexv.upper()
    name = NAMES.get(h)
    base = f'MwColors.{name}' if name else f"const Color(0xFF{h[1:]})"
    if opacity is not None and float(opacity) < 1:
        return f'{base}.withValues(alpha: {float(opacity):g})'
    return base

ATTR = re.compile(r'([\w:-]+)\s*=\s*"([^"]*)"')
TAG = re.compile(r'<(/?)(g|path|rect|circle|ellipse)\b([^>]*?)(/?)>')
NUM = re.compile(r'-?\d*\.?\d+')

def attrs(s):
    return {k: v for k, v in ATTR.findall(s)}

def inherit(stack, a):
    out = {}
    for frame in stack:
        out.update(frame)
    out.update(a)
    return out

def paint_args(a, shape='path'):
    fill = a.get('fill', 'none')
    stroke = a.get('stroke', 'none')
    op = a.get('opacity')
    args = []
    if fill and fill != 'none':
        args.append(f'fill: {color(fill, op)}')
    if stroke and stroke != 'none':
        args.append(f'stroke: {color(stroke, op)}')
        args.append(f"w: {float(a.get('stroke-width', 1)):g}")
        if shape == 'path':
            if a.get('stroke-linecap') == 'round':
                args.append('cap: StrokeCap.round')
            if a.get('stroke-linejoin') == 'round':
                args.append('join: StrokeJoin.round')
    return ', '.join(args)

def transform_calls(t):
    out = []
    for kind, body in re.findall(r'(translate|rotate|scale)\(([^)]*)\)', t):
        v = [float(x) for x in NUM.findall(body)]
        if kind == 'translate':
            out.append(f'canvas.translate({v[0]:g}, {(v[1] if len(v) > 1 else 0):g});')
        elif kind == 'rotate':
            out.append(f'canvas.rotate({v[0]:g} * math.pi / 180);')
        else:
            sx = v[0]; sy = v[1] if len(v) > 1 else v[0]
            out.append(f'canvas.scale({sx:g}, {sy:g});')
    return out

def convert(svg):
    body = svg[svg.index('>') + 1: svg.rindex('</symbol>')]
    lines, stack = [], []
    pos = 0
    for m in TAG.finditer(body):
        closing, tag, raw, self_close = m.groups()
        a = attrs(raw)
        if tag == 'g':
            if closing:
                lines.append('canvas.restore();')
                stack.pop()
                continue
            lines.append('canvas.save();')
            lines.extend(transform_calls(a.get('transform', '')))
            stack.append({k: v for k, v in a.items() if k != 'transform'})
            continue
        if closing:
            continue
        f = inherit(stack, a)
        pa = paint_args(f, tag)
        if tag == 'path':
            lines.append(f"_path(canvas, '{f['d']}', {pa});")
        elif tag == 'rect':
            x, y = float(f['x']), float(f['y'])
            w, h = float(f['width']), float(f['height'])
            r = float(f.get('rx', 0))
            lines.append(f'_rrect(canvas, {x:g}, {y:g}, {w:g}, {h:g}, {r:g}, {pa});')
        elif tag == 'circle':
            lines.append(f"_oval(canvas, {float(f['cx']):g}, {float(f['cy']):g}, "
                         f"{float(f['r']):g}, {float(f['r']):g}, {pa});")
        elif tag == 'ellipse':
            lines.append(f"_oval(canvas, {float(f['cx']):g}, {float(f['cy']):g}, "
                         f"{float(f['rx']):g}, {float(f['ry']):g}, {pa});")
    return lines

KINDS = [('thorn', 'thorn'), ('fence', 'fence'), ('log', 'log'), ('dew', 'dew'), ('vine', 'vine')]
blocks = []
for key, name in KINDS:
    b = bar.BARS[key]
    lines = convert(b['sym'])
    code = '\n'.join('    ' + l for l in lines)
    blocks.append(f"""  /// {b['label']} — {b['note']}.
  static void _{name}(Canvas canvas) {{
{code}
  }}""")

heights = ',\n'.join(f'        BarrierKind.{k} => {bar.BARS[k]["h"]},' for k, _ in KINDS)
switch = '\n'.join(f'      BarrierKind.{k} => _{n}(canvas),' for k, n in KINDS)

out = f'''import 'dart:math' as math;
import 'dart:ui';

import '../../../../core/painting/svg_path.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../domain/barrier_kind.dart';

/// Bariyer çizimleri. ÜRETİLMİŞ DOSYA: tasarım tuvalindeki (Mossway – Canlı
/// Tasarım, "Bölge bariyerleri" levhası) SVG'lerden `svg2dart.py` ile
/// çevrildi; elle düzenlemek yerine tasarımı değiştirip yeniden üretin.
///
/// Her bariyer 200 birim genişlikte bir *yarım* olarak çizilir; açılırken iki
/// yarım birbirinden ayrılır. Yükseklik bariyere göre değişir ([heightOf]).
abstract final class BarrierArt {{
  const BarrierArt._();

  /// Yarımın yerel çizim genişliği.
  static const unitWidth = 200.0;

  /// Yarımın yerel çizim yüksekliği.
  static double heightOf(BarrierKind kind) => switch (kind) {{
{heights}
      }};

  /// Bir yarımı 200 x [heightOf] birimlik yerel uzayda çizer.
  static void paintHalf(Canvas canvas, BarrierKind kind) => switch (kind) {{
{switch}
      }};

  static void _path(Canvas canvas, String d, {{Color? fill, Color? stroke, double w = 1,
      StrokeCap cap = StrokeCap.butt, StrokeJoin join = StrokeJoin.miter}}) {{
    final path = SvgPath.parse(d);
    if (fill != null) canvas.drawPath(path, Paint()..color = fill);
    if (stroke != null) {{
      canvas.drawPath(
        path,
        Paint()
          ..color = stroke
          ..style = PaintingStyle.stroke
          ..strokeWidth = w
          ..strokeCap = cap
          ..strokeJoin = join,
      );
    }}
  }}

  static void _rrect(Canvas canvas, double left, double top, double width, double height,
      double radius, {{Color? fill, Color? stroke, double w = 1}}) {{
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(left, top, width, height),
      Radius.circular(radius),
    );
    if (fill != null) canvas.drawRRect(rect, Paint()..color = fill);
    if (stroke != null) {{
      canvas.drawRRect(
        rect,
        Paint()
          ..color = stroke
          ..style = PaintingStyle.stroke
          ..strokeWidth = w,
      );
    }}
  }}

  static void _oval(Canvas canvas, double cx, double cy, double rx, double ry,
      {{Color? fill, Color? stroke, double w = 1}}) {{
    final rect = Rect.fromCenter(center: Offset(cx, cy), width: rx * 2, height: ry * 2);
    if (fill != null) canvas.drawOval(rect, Paint()..color = fill);
    if (stroke != null) {{
      canvas.drawOval(
        rect,
        Paint()
          ..color = stroke
          ..style = PaintingStyle.stroke
          ..strokeWidth = w,
      );
    }}
  }}

{chr(10).join(blocks)}
}}
'''
open(ROOT / 'lib/features/region/presentation/widgets/barrier_art.dart', 'w', encoding='utf-8').write(out)
print('barrier_art.dart satır:', out.count(chr(10)))
