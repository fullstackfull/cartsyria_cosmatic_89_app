import 'package:flutter/material.dart';
import 'package:syriapharmacy/theme/experience/experience.dart';
import 'package:syriapharmacy/theme/experience/experience_contract.dart';

/// What the fifteen colours of a theme look like in the garden at night.
///
/// The server writes the contract's own colour wherever a merchant chose none, so a colour that is
/// still the contract's is drawn as the garden has it, and a colour a merchant chose is drawn as
/// they chose it.
abstract final class GardenPalette {
  static const Map<String, String> _day = {
    'on_accent': '#192535',
    'background': '#E6EBF1',
    'surface': '#F5F7FC',
    'surface_alt': '#DCE5EE',
    'text': '#162435',
    'muted_text': '#4D5763',
    'border': '#D3DADF',
    'highlight': '#FAB991',
    'success': '#17654B',
    'warning': '#654D06',
    'error': '#941C3C',
    'glass_tint': '#F7F7FA',
  };

  static const Map<String, String> _night = {
    'primary': '#FBCAAC',
    'on_primary': '#192535',
    'on_accent': '#192535',
    'background': '#081018',
    'surface': '#172331',
    'surface_alt': '#22384F',
    'muted_text': '#A8AFB8',
    'border': '#243851',
    'highlight': '#FAB991',
    'success': '#5CDCBD',
    'warning': '#ECD283',
    'error': '#F4AEBF',
    'glass_tint': '#212F40',
  };

  /// Whether the merchant left [role] as the contract has it.
  static bool isUsual(
      ExperiencePalette asked, Brightness brightness, String role) {
    final usual = ExperienceContract.groups[brightness.name]![role]!;
    return asked.word(role) == usual.fallback;
  }

  static ExperiencePalette of(Experience experience, Brightness brightness) {
    final asked = experience.palette(brightness);
    final garden = brightness == Brightness.dark ? _night : _day;
    return asked.replacing({
      for (final MapEntry(key: role, value: colour) in garden.entries)
        if (isUsual(asked, brightness, role)) role: colour,
    });
  }
}

/// The light of the garden at night: everything a surface, a lamp or a figure is painted with that
/// a theme has no name for. What a merchant chose of the theme's own colours is carried into it.
@immutable
class GardenColors {
  const GardenColors._({
    required this.ground,
    required this.lightAbove,
    required this.lightBelow,
    required this.pane,
    required this.paneOver,
    required this.edgeLit,
    required this.edge,
    required this.line,
    required this.strongLine,
    required this.fill,
    required this.strongFill,
    required this.shade,
    required this.secondInk,
    required this.sand,
    required this.sandBright,
    required this.sandText,
    required this.before,
    required this.rest,
    required this.good,
    required this.goodBright,
    required this.goodFill,
    required this.leaf,
    required this.leafBright,
    required this.back,
    required this.backFill,
    required this.warningFill,
    required this.lamp,
    required this.lampInk,
    required this.lampGlow,
    required this.lampCard,
    required this.lampCardInk,
    required this.heat,
    required this.chart,
  });

  factory GardenColors.of(Experience experience, Brightness brightness) {
    final asked = experience.palette(brightness);
    final palette = GardenPalette.of(experience, brightness);
    bool isUsual(String role) => GardenPalette.isUsual(asked, brightness, role);
    final garden = brightness == Brightness.dark ? _night : _day;
    final isDark = brightness == Brightness.dark;

    final sand = isUsual('accent')
        ? null
        : _Readable(palette.accent, on: palette.surface, ink: palette.text);
    final lampCard = isUsual('accent')
        ? garden.lampCard
        : _lampOf(palette.accent, share: .5);

    return garden._with(
      ground: isUsual('background') ? null : _groundOf(palette.background),
      lightAbove: isUsual('accent')
          ? null
          : isDark
              ? palette.accent.withValues(alpha: .14)
              : Color.lerp(palette.accent, Colors.white, .55)!
                  .withValues(alpha: .7),
      lightBelow: isUsual('primary')
          ? null
          : isDark
              ? Color.lerp(palette.primary, Colors.black, .45)!
                  .withValues(alpha: .24)
              : Color.lerp(palette.primary, Colors.white, .65)!
                  .withValues(alpha: .6),
      leaf: isUsual('primary')
          ? null
          : isDark
              ? palette.primary
              : Color.lerp(palette.primary, Colors.white, .3),
      leafBright: isUsual('primary') ? null : palette.primary,
      pane: isUsual('surface')
          ? null
          : [
              for (final share in isDark ? [.62, .72, .8] : [.96, .88, .84])
                palette.surface.withValues(alpha: share),
            ],
      paneOver: isUsual('surface') ? null : palette.surface,
      sand: sand?.asMark,
      sandText: sand?.asText,
      sandBright: sand?.asText,
      lamp: isUsual('primary')
          ? isDark
              ? lampCard
              : null
          : _lampOf(palette.primary, share: .18),
      lampInk: palette.onPrimary,
      lampGlow: isUsual('primary') && isUsual('accent')
          ? null
          : (isDark ? palette.accent : palette.primary).withValues(alpha: .34),
      lampCard: lampCard,
      lampCardInk: palette.onAccent,
    );
  }

  /// The gradient a page stands on, from its top to its foot.
  final List<Color> ground;

  /// The two fields of light on it: the lamp above, the leaves below.
  final Color lightAbove;
  final Color lightBelow;

  /// A pane of the garden, from its top to its foot; and one that lies over others.
  final List<Color> pane;
  final Color paneOver;

  /// The upper edge of a pane under the ceiling's lamp, and of one further down.
  final Color edgeLit;
  final Color edge;
  final Color line;
  final Color strongLine;
  final Color fill;
  final Color strongFill;

  /// The shade a pane throws.
  final Color shade;

  /// Words between the ink and the quiet ones.
  final Color secondInk;

  final Color sand;
  final Color sandBright;
  final Color sandText;

  /// The period before and everything else, beside the one that is chosen.
  final Color before;
  final Color rest;

  final Color good;
  final Color goodBright;
  final Color goodFill;

  /// The living colour of the shop, in which its stages are lit and what grows on them is drawn. It says nothing: what arrived or was
  /// saved is [good].
  final Color leaf;
  final Color leafBright;

  /// What went back, failed or was called off, and nothing else: a rose and never an alarm.
  final Color back;
  final Color backFill;
  final Color warningFill;

  /// What is lit: the button that leads, the chosen place of the bar.
  final LinearGradient lamp;
  final Color lampInk;
  final Color lampGlow;

  /// The one card of a screen that is a lamp itself, the same by day and by night.
  final LinearGradient lampCard;
  final Color lampCardInk;

  /// From nothing to the most, in six steps.
  final List<Color> heat;

  /// Kinds side by side in a chart, always in this order.
  final List<Color> chart;

  static const Alignment _lampFrom = Alignment(-.5, -.87);
  static const Alignment _lampTo = Alignment(.5, .87);

  static const LinearGradient _sandLamp = LinearGradient(
    begin: _lampFrom,
    end: _lampTo,
    colors: [Color(0xFFFCE8D9), Color(0xFFFAB991), Color(0xFFF5955D)],
    stops: [0, .46, 1],
  );

  static const GardenColors _day = GardenColors._(
    ground: [Color(0xFFEEF2F7), Color(0xFFE5EAEF), Color(0xFFDCE3EE)],
    lightAbove: Color(0xE6FEE7DB),
    lightBelow: Color(0xB8BCC8D4),
    pane: [Color(0xF0FFFFFF), Color(0xD1F7F7FB), Color(0xC7F6F9FB)],
    paneOver: Color(0xFFF7F7FA),
    edgeLit: Color(0xFFFFFFFF),
    edge: Color(0xE6FFFFFF),
    line: Color(0x1C1E2F43),
    strongLine: Color(0x381E2F43),
    fill: Color(0x0E1E2F43),
    strongFill: Color(0x1A1E2F43),
    shade: Color(0x6B2B3F55),
    secondInk: Color(0xFF3A4553),
    sand: Color(0xFFCE5711),
    sandBright: Color(0xFFAC4A0F),
    sandText: Color(0xFF883807),
    before: Color(0xFFCD7038),
    rest: Color(0xFF7D858F),
    good: Color(0xFF227960),
    goodBright: Color(0xFF175B45),
    goodFill: Color(0xFFDDF0EA),
    leaf: Color(0xFF566D8A),
    leafBright: Color(0xFF3C526D),
    back: Color(0xFFBC3157),
    backFill: Color(0xFFFBE1E7),
    warningFill: Color(0xFFF5E8BC),
    lamp: LinearGradient(
      begin: _lampFrom,
      end: _lampTo,
      colors: [Color(0xFF4A617F), Color(0xFF344C67), Color(0xFF1D2F43)],
      stops: [0, .48, 1],
    ),
    lampInk: Color(0xFFF6F8FD),
    lampGlow: Color(0x573F5774),
    lampCard: _sandLamp,
    lampCardInk: Color(0xFF192535),
    heat: [
      Color(0x0D1E2F43), Color(0xFFDDE4EC), Color(0xFFBAC5D2), //
      Color(0xFF8A9CB4), Color(0xFF5A708C), Color(0xFF2C425B),
    ],
    chart: [
      Color(0xFF2661A9), Color(0xFFE96616), Color(0xFF008A6D), //
      Color(0xFF7356CE), Color(0xFF807900), Color(0xFFA64D88),
    ],
  );

  static const GardenColors _night = GardenColors._(
    ground: [Color(0xFF0F1B29), Color(0xFF070F19), Color(0xFF0F1A29)],
    lightAbove: Color(0x24F5955D),
    lightBelow: Color(0x38566E89),
    pane: [Color(0x5C3E5066), Color(0x751E2C3E), Color(0x8F111B2B)],
    paneOver: Color(0xFF1A2636),
    edgeLit: Color(0xB3FEDFCC),
    edge: Color(0x2BD3DDE7),
    line: Color(0x1FD1D9E1),
    strongLine: Color(0x3DD1D9E1),
    fill: Color(0x12D3DDE8),
    strongFill: Color(0x24D3DDE8),
    shade: Color(0xD9000000),
    secondInk: Color(0xFFD0D5DB),
    sand: Color(0xFFF9B387),
    sandBright: Color(0xFFFCE6DA),
    sandText: Color(0xFFFBCAAC),
    before: Color(0xFFBC7148),
    rest: Color(0xFF747E8A),
    good: Color(0xFF18C8A5),
    goodBright: Color(0xFFACEBDC),
    goodFill: Color(0xFF174134),
    leaf: Color(0xFF98B4D7),
    leafBright: Color(0xFFDCE4EE),
    back: Color(0xFFFE90AE),
    backFill: Color(0xFF5C1027),
    warningFill: Color(0xFF223850),
    lamp: _sandLamp,
    lampInk: Color(0xFF192535),
    lampGlow: Color(0x57FAB991),
    lampCard: _sandLamp,
    lampCardInk: Color(0xFF192535),
    heat: [
      Color(0x0ED3DDE8), Color(0xFF2A3C51), Color(0xFF415772), //
      Color(0xFF6F839E), Color(0xFFA3BDDC), Color(0xFFE1EAF8),
    ],
    chart: [
      Color(0xFF509AD6), Color(0xFFED6A1D), Color(0xFF38A890), //
      Color(0xFF8B7BE3), Color(0xFFA29940), Color(0xFFD460AF),
    ],
  );

  /// A merchant's own page with the same fall of light the garden has.
  static List<Color> _groundOf(Color background) => [
        Color.lerp(
            background, Colors.white, isDarkColor(background) ? .03 : .3)!,
        background,
        Color.lerp(
            background, Colors.black, isDarkColor(background) ? .16 : .035)!,
      ];

  static LinearGradient _lampOf(Color colour, {required double share}) =>
      LinearGradient(
        begin: _lampFrom,
        end: _lampTo,
        colors: [
          Color.lerp(colour, Colors.white, share)!,
          Color.lerp(colour, Colors.white, share * .4)!,
          colour,
        ],
        stops: const [0, .48, 1],
      );

  GardenColors _with({
    List<Color>? ground,
    Color? lightAbove,
    Color? lightBelow,
    Color? leaf,
    Color? leafBright,
    List<Color>? pane,
    Color? paneOver,
    Color? sand,
    Color? sandBright,
    Color? sandText,
    LinearGradient? lamp,
    Color? lampInk,
    Color? lampGlow,
    LinearGradient? lampCard,
    Color? lampCardInk,
  }) =>
      GardenColors._(
        ground: ground ?? this.ground,
        lightAbove: lightAbove ?? this.lightAbove,
        lightBelow: lightBelow ?? this.lightBelow,
        pane: pane ?? this.pane,
        paneOver: paneOver ?? this.paneOver,
        edgeLit: edgeLit,
        edge: edge,
        line: line,
        strongLine: strongLine,
        fill: fill,
        strongFill: strongFill,
        shade: shade,
        secondInk: secondInk,
        sand: sand ?? this.sand,
        sandBright: sandBright ?? this.sandBright,
        sandText: sandText ?? this.sandText,
        before: before,
        rest: rest,
        good: good,
        goodBright: goodBright,
        goodFill: goodFill,
        leaf: leaf ?? this.leaf,
        leafBright: leafBright ?? this.leafBright,
        back: back,
        backFill: backFill,
        warningFill: warningFill,
        lamp: lamp ?? this.lamp,
        lampInk: lampInk ?? this.lampInk,
        lampGlow: lampGlow ?? this.lampGlow,
        lampCard: lampCard ?? this.lampCard,
        lampCardInk: lampCardInk ?? this.lampCardInk,
        heat: heat,
        chart: chart,
      );
}

/// A merchant's colour brought towards the ink until it can be read on [on].
class _Readable {
  const _Readable(this.colour, {required this.on, required this.ink});

  final Color colour;
  final Color on;
  final Color ink;

  Color get asMark => _reaching(3);
  Color get asText => _reaching(4.5);

  Color _reaching(double contrast) => [
        for (double share = 0; share < 1; share += .1)
          Color.lerp(colour, ink, share)!,
      ].firstWhere((candidate) => contrastOf(candidate, on) >= contrast,
          orElse: () => ink);
}
