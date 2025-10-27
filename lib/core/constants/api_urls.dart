class ApiUrls {
  ApiUrls._();

  // Fallback URL
  static const baseApiUrl = "http://127.0.0.1:8000";

  // Auth
  static const register = "/auth/register";
  static const login = "/auth/login";
  static const refreshToken = "/auth/refresh";
  static const logout = "/auth/logout";

  // Course
  static const courseInformation = '/course-information';
  static const getVideoUrl = '/playground';
  static String setVideoWatchedStatus(int videoId) =>
      '/video/student-watch-video/$videoId';

  // Subjects
  static const allSubjectCategories = '/category/all-category';
  static const allSubjects = '/allCourses';
  static String subjectCourses(int subjectId) => '/course-teachers/$subjectId';

  // Profile
  static const userProfile = '/auth/profile';

  // Teachers
  static const allTeachers = '/allteachers';
  static String getTeacherCourses(int teacherId) =>
      '/get-teacher-courses/$teacherId';
}
