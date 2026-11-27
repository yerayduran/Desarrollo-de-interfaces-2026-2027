class JobOpportunityData {
  const JobOpportunityData({
    required this.title,
    required this.isRemote,
    required this.flutter,
    required this.android,
    required this.ios,
    required this.minSalary,
    required this.maxSalary,
  });

  final String title;
  final bool isRemote;
  final bool flutter;
  final bool android;
  final bool ios;
  final int minSalary;
  final int maxSalary;
}