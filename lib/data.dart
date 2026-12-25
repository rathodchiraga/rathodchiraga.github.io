import 'dart:convert';
import 'dart:io';

typedef Json = Map<String, dynamic>;

/// All site content, read from assets/json/ while the site is built.
class SiteData {
  SiteData._(this.profile, this.skills, this.projects, this.experience);

  final Json profile;
  final Json skills;
  final Json projects;
  final Json experience;

  static Json _read(String name) => jsonDecode(File('assets/json/$name.json').readAsStringSync()) as Json;

  static SiteData load() => SiteData._(_read('profile'), _read('skills'), _read('projects'), _read('experience'));
}

List<Json> items(Object? value) => (value as List).cast<Json>();

List<String> strings(Object? value) => (value as List).cast<String>();
