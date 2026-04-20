# Nurse Role - Complete Implementation Guide

## Overview
The Nurse role in CareLink is a fully-featured healthcare provider interface that allows nurses to manage service requests, submit visit reports, track payments, and maintain their professional profile.

## Features Implemented

### 1. **Nurse Dashboard** (`lib/screens/nurse_dashboard.dart`)
The main navigation hub for nurses with four primary sections:

#### Dashboard Tab
- **Key Stats Display**:
  - Total requests
  - Completed requests
  - Pending payments
  - Average rating
  - Total earnings

- **Quick Actions**:
  - Accept new service requests
  - View urgent tasks
  - Check payment status

#### Service Requests Tab
- View all incoming service requests
- Filter by status (pending, accepted, completed)
- Accept or reject requests
- View request details (patient info, location, duration, payment)

#### Visit Reports Tab
- Create new visit reports after completing a service
- Edit existing reports
- View full report details
- Track all submitted reports

#### Payments Tab
- View payment methods
- Add new payment methods
- Track payment history
- Request payment for completed services

#### Settings Tab
- Manage notification preferences
- Configure privacy settings
- Access profile management
- View help documentation

### 2. **Nurse Profile** (`lib/screens/nurse_profile.dart`)
Professional profile management with backend integration:

#### Profile Information
- Full name (read-only from registration)
- Phone number
- Professional specialization
- Years of experience
- Hourly rate

#### Professional Background
- Bio/About section
- Certifications selection (multi-select)
- Document upload for certifications

#### Availability Management
- Set weekly schedule
- Mark available/unavailable days
- Define working hours for each day
- Save schedule to backend

#### Settings Integration
- Payment methods management
- Notification preferences
- Schedule conflict detection

### 3. **Visit Reports** (`lib/screens/nurse_visit_reports.dart`)
Complete visit documentation system:

#### New Report Creation
- Patient information (name, ID, location)
- Service type selection
- Visit date picker
- Duration tracking
- Visit summary
- Vital signs documentation
- Medications administered
- Clinical observations
- Follow-up recommendations

#### Report Management
- View all submitted reports
- View full report details
- Edit report information
- Track report status
- Timestamp tracking

### 4. **Payment Management** (`lib/screens/nurse_payments.dart`)
Comprehensive payment system:

#### Payment Methods
- Add multiple payment methods (bank transfer, PayPal, etc.)
- Set primary payment method
- Update payment method details
- Delete unused methods

#### Payment History
- View all transactions
- Filter by status (pending, completed, failed)
- View transaction details
- Track earnings over time

#### Payment Requests
- Request payment for completed services
- Batch payment requests
- Track payment request status

### 5. **Service Requests** (Inherited from existing system)
- View assigned service requests
- Accept or reject requests
- Track request status
- View patient details

## Data Models

### VisitReport (`lib/models/visit_report.dart`)
```dart
class VisitReport {
  final int id;
  final int providerId;
  final int patientId;
  final String patientName;
  final String serviceType;
  final String location;
  final DateTime scheduledDate;
  final int durationHours;
  final String visitSummary;
  final String vitalSigns;
  final String medications;
  final String observations;
  final String recommendations;
  final DateTime createdAt;
}
```

### ProviderProfile (`lib/models/provider_profile.dart`)
```dart
class ProviderProfile {
  final int providerId;
  final String bio;
  final String specialization;
  final int experienceYears;
  final double hourlyRate;
  final String phone;
  final bool isAvailable;
  final List<String> certifications;
  final Map<String, String> availabilitySchedule;
}
```

### PaymentMethod (`lib/models/payment_method.dart`)
```dart
class PaymentMethod {
  final int id;
  final int providerId;
  final String type; // bank_transfer, paypal, credit_card
  final String accountHolder;
  final String maskedAccount;
  final bool isPrimary;
  final DateTime createdAt;
}
```

### PaymentTransaction (`lib/models/payment_transaction.dart`)
```dart
class PaymentTransaction {
  final int id;
  final int providerId;
  final double amount;
  final String status; // completed, pending, failed
  final DateTime date;
  final int? serviceRequestId;
  final String description;
}
```

## Backend Services

### ReportService (`lib/services/report_service.dart`)
- `getReports(providerId)` - Fetch all visit reports
- `createReport(...)` - Submit a new visit report
- `updateReport(reportId, ...)` - Update existing report
- `deleteReport(reportId)` - Delete a report

### PaymentService (`lib/services/payment_service.dart`)
- `getPaymentMethods(providerId)` - Fetch payment methods
- `addPaymentMethod(...)` - Add new payment method
- `updatePaymentMethod(methodId, ...)` - Update payment method
- `deletePaymentMethod(methodId)` - Remove payment method
- `getPaymentHistory(providerId)` - Fetch payment transactions
- `requestPayment(...)` - Submit payment request

### ProviderProfileService (`lib/services/provider_profile_service.dart`)
- `getProfile(providerId)` - Fetch nurse profile
- `updateProfile(profile)` - Update profile information
- `uploadCertification(providerId, filename)` - Upload certification document

### ServiceRequestService (Existing)
- `getServiceRequests(providerId, status)` - Fetch requests
- `acceptRequest(requestId)` - Accept a service request
- `updateServiceRequestStatus(requestId, status)` - Update status

## API Integration

### Base URL
```
http://127.0.0.1/carelink
```

### Key Endpoints

#### Visit Reports
- `GET /api/visit-reports` - Get all reports
- `POST /api/visit-reports` - Create new report
- `PUT /api/visit-reports/:id` - Update report
- `DELETE /api/visit-reports/:id` - Delete report

#### Provider Profile
- `GET /api/providers/profile` - Get profile
- `PUT /api/providers/profile` - Update profile
- `POST /api/providers/certifications/upload` - Upload certification

#### Payments
- `GET /api/payments/methods` - Get payment methods
- `POST /api/payments/methods` - Add payment method
- `PUT /api/payments/methods/:id` - Update payment method
- `DELETE /api/payments/methods/:id` - Delete payment method
- `GET /api/payments/history` - Get transaction history
- `POST /api/payments/request` - Request payment

#### Service Requests
- `GET /api/service-requests` - Get requests
- `POST /api/service-requests/:id/accept` - Accept request
- `PUT /api/service-requests/:id/status` - Update status

## Workflow Examples

### Accepting and Completing a Service Request
1. Nurse views Service Requests tab in dashboard
2. Selects a pending request and reviews details
3. Clicks "Accept Request" to commit to the service
4. On service completion date, submits a Visit Report
5. Report includes vital signs, medications, observations
6. System validates and stores report

### Managing Payments
1. Nurse navigates to Payments tab
2. Views payment history and pending amounts
3. Adds/updates payment method in Payment Methods section
4. Requests payment for completed services
5. System processes payment and updates balance

### Updating Professional Profile
1. Nurse opens Professional Profile screen
2. Updates bio, specialization, experience, hourly rate
3. Adds/removes certifications
4. Sets weekly availability schedule
5. Clicks "Save" to persist changes to backend
6. System validates and confirms update

## State Management

### Provider Pattern
Each screen manages its own state:
- `isLoading` - for loading indicators
- Local controllers for text fields
- `setState()` callbacks after API operations

### Error Handling
All services include try-catch blocks with user feedback:
- ScaffoldMessenger.showSnackBar() for user notifications
- Debug print statements for development logging

## UI/UX Features

### Color Scheme
- Primary: `#667eea` (Purple)
- Secondary: `#764ba2` (Dark Purple)
- Success: `#28a745` (Green)
- Warning: `#ffc107` (Yellow)
- Error: `#dc3545` (Red)
- Info: `#17a2b8` (Cyan)

### Navigation
- Bottom Navigation Bar for main sections
- Modal bottom sheets for forms
- Dialog boxes for confirmations
- Smooth transitions between states

### Responsive Design
- Optimized for mobile devices
- Scrollable content for long forms
- Adaptive layouts for different screen sizes

## Required Backend Implementation

The following PHP endpoints must be created on the backend:

### 1. Visit Reports Endpoint
```php
// POST /api/visit-reports
// Create a new visit report
```

### 2. Provider Profile Endpoint
```php
// GET /api/providers/profile
// PUT /api/providers/profile
// Manage provider information
```

### 3. Payment Methods Endpoint
```php
// GET /api/payments/methods
// POST /api/payments/methods
// PUT /api/payments/methods/:id
// DELETE /api/payments/methods/:id
```

### 4. Payment History Endpoint
```php
// GET /api/payments/history
// Retrieve payment transactions
```

### 5. Service Requests Endpoint
```php
// GET /api/service-requests
// POST /api/service-requests/:id/accept
// PUT /api/service-requests/:id/status
```

## Testing Checklist

- [ ] Create a new visit report
- [ ] Edit an existing report
- [ ] View full report details
- [ ] Add a payment method
- [ ] Request payment
- [ ] Update profile information
- [ ] Set availability schedule
- [ ] Accept a service request
- [ ] Track payment history
- [ ] View dashboard statistics

## Future Enhancements

1. **Advanced Reporting**
   - PDF export of reports
   - Report analytics
   - Monthly summaries

2. **Communication**
   - In-app messaging with patients
   - Real-time notifications
   - Video consultations

3. **Schedule Management**
   - Calendar view of appointments
   - Automatic conflict detection
   - Reminder notifications

4. **Performance Tracking**
   - Rating/review system
   - Performance metrics
   - Certification renewals

5. **Offline Support**
   - Offline report creation
   - Sync when online
   - Local caching

## Support

For issues or questions about the Nurse role implementation, refer to:
- `lib/services/api_endpoints.dart` - API documentation
- Individual service files for method documentation
- Model files for data structure definitions
