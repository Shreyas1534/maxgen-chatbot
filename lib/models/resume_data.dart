class ResumeData {
  String? fullName;
  String? mobile;
  String? email;
  String? dob;
  String? gender;
  String? address;
  String? city;
  String? state;
  String? pincode;
  String? linkedIn;
  String? youtube;
  String? jobTitle;
  String? aboutMe;
  String? languages;
  String? skills;
  String? education;
  String? workHistory;

  List<String> achievements = [];
  List<String> projects = [];
  List<String> experiences = [];
  List<String> certifications = [];

  bool isComplete() {
    return fullName != null && email != null && jobTitle != null;
  }
}
