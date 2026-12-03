import 'package:shared_preferences/shared_preferences.dart';

import '../models/daily_job.dart';

/// The job label picked, kept on this device. The server only has the level.
class JobStorage {
  const JobStorage(this.userId);

  final String userId;

  String get _key => 'daily_job_$userId';

  Future<DailyJob?> read() async {
    final preferences = await SharedPreferences.getInstance();
    return DailyJob.values.asNameMap()[preferences.getString(_key)];
  }

  Future<void> write(DailyJob job) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_key, job.name);
  }
}
