import '../../../core/assets.dart';

/// Satu gerakan latihan.
class Exercise {
  const Exercise(this.name, {this.seconds = 30, this.image});

  final String name;
  final int seconds;

  /// Foto gerakan dari Figma. Null = kotak abu-abu seperti di desain.
  final String? image;
}

/// Program latihan (mis. "Insane Six Pack").
class WorkoutProgram {
  const WorkoutProgram({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.section,
    required this.calories,
    required this.minutes,
    required this.groups,
    this.thumb = Assets.programThumb,
    this.hero = Assets.programHero,
  });

  final String id;
  final String name;
  final String description;

  /// 'strength' atau 'cardio'.
  final String category;

  /// Judul kelompok di daftar (Abs & Core, Lower Body, ...).
  final String section;
  final int calories;
  final int minutes;

  /// Kelompok gerakan; di antara kelompok ada "Rest: 30 s".
  final List<List<Exercise>> groups;
  final String thumb;
  final String hero;

  int caloriesWith({required bool warmup}) => warmup ? calories + 14 : calories;
  int minutesWith({required bool warmup}) => warmup ? minutes + 3 : minutes;

  /// Kelompok gerakan, ditambah pemanasan di depan bila [warmup] aktif.
  List<List<Exercise>> groupsWith({required bool warmup}) =>
      warmup ? [WorkoutCatalog.warmup, ...groups] : groups;
}

class WorkoutCatalog {
  WorkoutCatalog._();

  static const int restSeconds = 30;

  /// Gerakan pemanasan (FTR-04 / FTR-08, "Start with a warmup").
  static const List<Exercise> warmup = [
    Exercise('backward Arm Circles', seconds: 25, image: Assets.exArmCircles),
    Exercise('Sumo Squats', image: Assets.exSumoSquat),
    Exercise('Inchworm', image: Assets.exInchworm),
    Exercise('March & Clap'),
    Exercise('Side to Side Reach'),
  ];

  static const List<Exercise> _absA = [
    Exercise('Single Leg Circles'),
    Exercise('Teaser'),
    Exercise('Ab Rollups'),
    Exercise('Easy Side Plank Raises'),
  ];
  static const List<Exercise> _absB = [
    Exercise('Elevated Crunches'),
    Exercise('Heel Touches'),
    Exercise('Reaching Crunch'),
    Exercise('Side Plank'),
  ];
  static const List<Exercise> _absC = [
    Exercise('Single Leg Plank'),
    Exercise('Mason Twist'),
    Exercise('Plank'),
    Exercise('The Hundred'),
  ];
  static const List<Exercise> _legsA = [
    Exercise('Bodyweight Squats'),
    Exercise('Reverse Lunges'),
    Exercise('Glute Bridges'),
    Exercise('Wall Sit'),
  ];
  static const List<Exercise> _legsB = [
    Exercise('Jump Squats'),
    Exercise('Side Lunges'),
    Exercise('Donkey Kicks'),
    Exercise('Calf Raises'),
  ];
  static const List<Exercise> _upperA = [
    Exercise('Push Ups'),
    Exercise('Diamond Push Ups'),
    Exercise('Chair Dips'),
    Exercise('Pike Push Ups'),
  ];
  static const List<Exercise> _upperB = [
    Exercise('Arm Circles'),
    Exercise('Plank Shoulder Taps'),
    Exercise('Superman'),
    Exercise('Inchworm Push Ups'),
  ];
  static const List<Exercise> _cardioA = [
    Exercise('Jumping Jacks'),
    Exercise('High Knees'),
    Exercise('Butt Kicks'),
    Exercise('Mountain Climbers'),
  ];
  static const List<Exercise> _cardioB = [
    Exercise('Burpees'),
    Exercise('Skater Jumps'),
    Exercise('Squat Jacks'),
    Exercise('Fast Feet'),
  ];

  static const String _absDesc =
      'Ab workout that will get you a shredded six- pack in no time';

  static const List<WorkoutProgram> programs = [
    // ---------- Strength (FTR-02) ----------
    WorkoutProgram(
      id: 'full-body',
      name: 'Full Body',
      description: 'Train every major muscle group in one efficient session.',
      category: 'strength',
      section: '',
      calories: 120,
      minutes: 14,
      groups: [_upperA, _legsA, _absC],
      thumb: Assets.fullBodyThumb,
    ),
    WorkoutProgram(
      id: 'insane-six-pack',
      name: 'Insane Six Pack',
      description: _absDesc,
      category: 'strength',
      section: 'Abs & Core',
      calories: 95,
      minutes: 10,
      groups: [_absA, _absB, _absC],
    ),
    WorkoutProgram(
      id: 'complex-core',
      name: 'Complex Core',
      description: 'Build a strong, stable core with controlled movements.',
      category: 'strength',
      section: 'Abs & Core',
      calories: 90,
      minutes: 10,
      groups: [_absB, _absC, _absA],
    ),
    WorkoutProgram(
      id: 'strong-back',
      name: 'Strong Back',
      description: 'Strengthen your back and improve your posture.',
      category: 'strength',
      section: 'Abs & Core',
      calories: 85,
      minutes: 10,
      groups: [_upperB, _absC],
    ),
    WorkoutProgram(
      id: 'complex-lower-body',
      name: 'Complex Lower Body',
      description: 'Legs and glutes workout for power and endurance.',
      category: 'strength',
      section: 'Lower Body',
      calories: 110,
      minutes: 12,
      groups: [_legsA, _legsB],
    ),
    WorkoutProgram(
      id: 'explosive-power-jumps',
      name: 'Explosive Power Jumps',
      description: 'Plyometric moves to build explosive leg power.',
      category: 'strength',
      section: 'Lower Body',
      calories: 130,
      minutes: 12,
      groups: [_legsB, _cardioB],
    ),
    WorkoutProgram(
      id: 'amazing-butt',
      name: 'Amazing Butt',
      description: 'Shape and strengthen your glutes.',
      category: 'strength',
      section: 'Lower Body',
      calories: 95,
      minutes: 10,
      groups: [_legsA, _legsB],
    ),
    WorkoutProgram(
      id: 'complex-upper-body',
      name: 'Complex Upper Body',
      description: 'Chest, shoulders, back and arms in one routine.',
      category: 'strength',
      section: 'Upper Body',
      calories: 105,
      minutes: 12,
      groups: [_upperA, _upperB],
    ),
    WorkoutProgram(
      id: 'chest-arms',
      name: 'Chest & Arms',
      description: 'Push-up based routine for a stronger chest and arms.',
      category: 'strength',
      section: 'Upper Body',
      calories: 90,
      minutes: 10,
      groups: [_upperA, _upperB],
    ),
    WorkoutProgram(
      id: 'shoulders-upper-back',
      name: 'Shoulders & Upper Back',
      description: 'Sculpt your shoulders and upper back.',
      category: 'strength',
      section: 'Upper Body',
      calories: 85,
      minutes: 10,
      groups: [_upperB, _upperA],
    ),
    // ---------- Cardio (layout sama dengan Strength) ----------
    WorkoutProgram(
      id: 'cardio-blast',
      name: 'Cardio Blast',
      description: 'Raise your heart rate and burn calories fast.',
      category: 'cardio',
      section: '',
      calories: 140,
      minutes: 12,
      groups: [_cardioA, _cardioB],
      thumb: Assets.fullBodyThumb,
    ),
    WorkoutProgram(
      id: 'hiit-beginner',
      name: 'HIIT Beginner',
      description: 'Short intervals that are friendly for beginners.',
      category: 'cardio',
      section: 'HIIT',
      calories: 100,
      minutes: 10,
      groups: [_cardioA, _absA],
    ),
    WorkoutProgram(
      id: 'hiit-advanced',
      name: 'HIIT Advanced',
      description: 'High intensity intervals for experienced athletes.',
      category: 'cardio',
      section: 'HIIT',
      calories: 160,
      minutes: 14,
      groups: [_cardioB, _cardioA, _legsB],
    ),
    WorkoutProgram(
      id: 'fat-burner',
      name: 'Fat Burner',
      description: 'Steady full body cardio to burn fat.',
      category: 'cardio',
      section: 'Fat Burn',
      calories: 125,
      minutes: 12,
      groups: [_cardioA, _legsA],
    ),
    WorkoutProgram(
      id: 'low-impact-cardio',
      name: 'Low Impact Cardio',
      description: 'Joint-friendly cardio you can do at home.',
      category: 'cardio',
      section: 'Fat Burn',
      calories: 80,
      minutes: 10,
      groups: [_upperB, _absA],
    ),
  ];

  static WorkoutProgram byId(String id) =>
      programs.firstWhere((p) => p.id == id, orElse: () => programs[1]);

  static List<WorkoutProgram> byCategory(String category) =>
      programs.where((p) => p.category == category).toList();

  /// Folder animasi gerakan (GIF 2 frame dari free-exercise-db,
  /// lisensi Unlicense / domain publik). Lihat assets/LICENSE-exercise-gifs.md.
  static const String _gifDir = 'assets/images/exercises/';

  /// Nama gerakan (huruf kecil) → file GIF. Beberapa gerakan memakai
  /// contoh gerakan yang paling mirip karena tidak ada di dataset.
  static const Map<String, String> _exerciseGifs = {
    'ab rollups': 'sit_up.gif',
    'arm circles': 'arm_circles.gif',
    'backward arm circles': 'arm_circles.gif',
    'bodyweight squats': 'bodyweight_squat.gif',
    'butt kicks': 'single_leg_butt_kick.gif',
    'chair dips': 'bench_dips.gif',
    'diamond push ups': 'push_ups_close_triceps_position.gif',
    'donkey kicks': 'glute_kickback.gif',
    'easy side plank raises': 'side_bridge.gif',
    'elevated crunches': 'crunches.gif',
    'fast feet': 'fast_skipping.gif',
    'glute bridges': 'butt_lift_bridge.gif',
    'heel touches': 'alternate_heel_touchers.gif',
    'high knees': 'fast_skipping.gif',
    'inchworm': 'inchworm.gif',
    'inchworm push ups': 'inchworm.gif',
    'jump squats': 'freehand_jump_squat.gif',
    'mason twist': 'russian_twist.gif',
    'mountain climbers': 'mountain_climbers.gif',
    'plank': 'plank.gif',
    'plank shoulder taps': 'plank.gif',
    'push ups': 'pushups.gif',
    'reaching crunch': 'crunch_hands_overhead.gif',
    'reverse lunges': 'bodyweight_walking_lunge.gif',
    'side plank': 'side_bridge.gif',
    'side to side reach': 'standing_lateral_stretch.gif',
    'single leg plank': 'plank.gif',
    'skater jumps': 'lateral_bound.gif',
    'squat jacks': 'freehand_jump_squat.gif',
    'sumo squats': 'plie_dumbbell_squat.gif',
    'superman': 'superman.gif',
    'teaser': 'jackknife_sit_up.gif',
  };

  /// Gambar gerakan untuk player: GIF bila ada, lalu foto dari Figma.
  /// Null = belum ada gambar; player menampilkan placeholder.
  static String? playerImage(Exercise e) {
    final gif = _exerciseGifs[e.name.toLowerCase()];
    if (gif != null) return '$_gifDir$gif';
    return e.image;
  }

  /// Program di kartu "Today's Activity".
  static List<WorkoutProgram> get todaysActivity => [
        byId('insane-six-pack'),
        byId('complex-upper-body'),
        byId('complex-lower-body'),
      ];

  /// Daftar alat untuk Fitness Tools & Exercise Packs.
  static const List<String> equipment = [
    'Dumbbell',
    'Barbell',
    'Pull Up Bar',
    'Resistance Band',
    'Chair',
  ];
}
