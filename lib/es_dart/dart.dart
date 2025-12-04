import 'package:_24_12_04_drigo_samuele/es_dart/exercise.dart';

List<Exercise> passedOnly(List<Exercise> exercises) {
return exercises.where((e) => e.isPAssed).toList();
}


double? averageScore(List<Exercise> exercises) {
if (exercises.isEmpty) return null;
final total = exercises.fold<int>(0, (sum, e) => sum + e.score);
return total / exercises.length;
}


String? bestStudent(List<Exercise> exercises) {
if (exercises.isEmpty) return null;
exercises.sort((a, b) => b.score.compareTo(a.score));
return exercises.first.name;
}