// API Configuration
const String baseUrl = 'http://localhost:3000/api'; // Change this to your actual backend URL
const String socketUrl = 'http://localhost:3000'; // Change this to your actual socket URL

// API Endpoints
class ApiEndpoints {
  // Authentication
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String refreshToken = '/auth/refresh';
  static const String logout = '/auth/logout';

  // User Management
  static const String profile = '/user/profile';
  static const String updateProfile = '/user/profile';
  static const String kycStatus = '/user/kyc-status';
  static const String uploadKyc = '/user/kyc-upload';

  // Jobs
  static const String jobs = '/jobs';
  static const String jobDetails = '/jobs'; // + /:id
  static const String applyJob = '/applications';

  // Instant Jobs
  static const String instantJobs = '/instant-jobs';
  static const String createInstantJob = '/instant-jobs/create';
  static const String acceptInstantJob = '/instant-jobs/accept';
  static const String instantJobDetails = '/instant-jobs'; // + /:id

  // Employer
  static const String employerJobs = '/employer/jobs';
  static const String employerApplications = '/employer/applications';

  // Admin
  static const String adminUsers = '/admin/users';
  static const String adminKycVerification = '/admin/kyc-verification';

  // Notifications
  static const String notifications = '/notifications';
  static const String markNotificationRead = '/notifications/read';
}

// Socket Events
class SocketEvents {
  // Connection
  static const String connect = 'connect';
  static const String disconnect = 'disconnect';
  static const String connectError = 'connect_error';

  // Authentication
  static const String authenticate = 'authenticate';
  static const String authenticated = 'authenticated';
  static const String unauthenticated = 'unauthenticated';

  // Instant Jobs
  static const String instantJobPing = 'instant-job-ping';
  static const String instantJobAccepted = 'instant-job-accepted';
  static const String instantJobConfirmed = 'instant-job-confirmed';
  static const String instantJobArrived = 'instant-job-arrived';
  static const String instantJobCompleted = 'instant-job-completed';
  static const String instantJobExpired = 'instant-job-expired';

  // Job Updates
  static const String jobAccepted = 'job:accepted';
  static const String jobConfirmed = 'job:confirmed';
  static const String jobArrived = 'job:arrived';
  static const String jobCompleted = 'job:completed';

  // Notifications
  static const String notificationNew = 'notification:new';
  static const String notificationRead = 'notification:read';
}

// User Roles
class UserRoles {
  static const String student = 'student';
  static const String individual = 'individual';
  static const String corporate = 'corporate';
  static const String local = 'local';
  static const String admin = 'admin';
}

// User Types (derived from roles)
class UserTypes {
  static const String student = 'student';
  static const String employer = 'employer';
  static const String admin = 'admin';
}

// Job Types
class JobTypes {
  static const String traditional = 'traditional';
  static const String instant = 'instant';
}

// Job Statuses
class JobStatuses {
  // Traditional Jobs
  static const String pending = 'pending';
  static const String approved = 'approved';
  static const String active = 'active';
  static const String closed = 'closed';
  static const String expired = 'expired';
  static const String rejected = 'rejected';

  // Instant Jobs
  static const String dispatching = 'dispatching';
  static const String locked = 'locked';
  static const String accepted = 'accepted';
  static const String inProgress = 'in_progress';
  static const String completed = 'completed';
  static const String cancelled = 'cancelled';
  static const String failed = 'failed';
}

// Application Statuses
class ApplicationStatuses {
  static const String applied = 'applied';
  static const String accepted = 'accepted';
  static const String rejected = 'rejected';
  static const String withdrawn = 'withdrawn';
}

// Instant Job Acceptance Timeout
const Duration instantJobAcceptanceTimeout = Duration(seconds: 60);

// Wave System Configuration
class WaveConfig {
  static const int totalWaves = 3;
  static const int studentsPerWave = 5;
  static const Duration waveDelay = Duration(seconds: 15);
  static const Duration jobExpiry = Duration(minutes: 30);
}

// Location Configuration
class LocationConfig {
  static const double defaultAccuracy = 10.0; // meters
  static const Duration locationUpdateInterval = Duration(seconds: 30);
  static const double instantJobRadius = 5000.0; // 5km radius for instant jobs
}

// Escrow Configuration
class EscrowConfig {
  static const double platformFee = 0.10; // 10%
  static const Duration autoCompleteTimeout = Duration(minutes: 10);
}

// Storage Keys
class StorageKeys {
  static const String token = 'auth_token';
  static const String refreshToken = 'refresh_token';
  static const String user = 'user_data';
  static const String role = 'user_role';
  static const String theme = 'app_theme';
  static const String locationEnabled = 'location_enabled';
  static const String notificationsEnabled = 'notifications_enabled';
}

// Notification Channels (for Android)
class NotificationChannels {
  static const String instantJobs = 'instant_jobs';
  static const String jobUpdates = 'job_updates';
  static const String general = 'general';
}

// Error Messages
class ErrorMessages {
  static const String networkError = 'Network connection error. Please check your internet connection.';
  static const String serverError = 'Server error. Please try again later.';
  static const String authenticationError = 'Authentication failed. Please login again.';
  static const String locationPermissionDenied = 'Location permission is required for instant jobs.';
  static const String locationServicesDisabled = 'Location services are disabled. Please enable them.';
  static const String instantJobExpired = 'This instant job has expired.';
  static const String instantJobAlreadyAccepted = 'This instant job has already been accepted by another student.';
}

// Success Messages
class SuccessMessages {
  static const String loginSuccess = 'Login successful!';
  static const String registrationSuccess = 'Registration successful!';
  static const String profileUpdated = 'Profile updated successfully!';
  static const String jobApplied = 'Job application submitted successfully!';
  static const String instantJobAccepted = 'Instant job accepted! Get ready to start working.';
  static const String jobCompleted = 'Job completed successfully!';
}

// Validation Messages
class ValidationMessages {
  static const String requiredField = 'This field is required';
  static const String invalidEmail = 'Please enter a valid email address';
  static const String invalidPhone = 'Please enter a valid phone number';
  static const String passwordTooShort = 'Password must be at least 6 characters';
  static const String passwordsDontMatch = 'Passwords do not match';
  static const String invalidLocation = 'Please select a valid location';
}
