# Backend API Development Checklist

## Overview
This document outlines all backend endpoints and database requirements that must be implemented to support the Nurse role in CareLink.

---

## Database Schema Requirements

### 1. visit_reports Table

**Purpose**: Store nurse visit documentation

```sql
CREATE TABLE visit_reports (
    id INT PRIMARY KEY AUTO_INCREMENT,
    provider_id INT NOT NULL,
    patient_id INT NOT NULL,
    patient_name VARCHAR(255) NOT NULL,
    service_type VARCHAR(100) NOT NULL,
    location VARCHAR(255) NOT NULL,
    scheduled_date DATE NOT NULL,
    duration_hours INT NOT NULL,
    visit_summary LONGTEXT NOT NULL,
    vital_signs LONGTEXT,
    medications LONGTEXT,
    observations LONGTEXT,
    recommendations LONGTEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (provider_id) REFERENCES users(id),
    FOREIGN KEY (patient_id) REFERENCES users(id)
);
```

**Indexes**:
- `INDEX idx_provider_id (provider_id)`
- `INDEX idx_patient_id (patient_id)`
- `INDEX idx_scheduled_date (scheduled_date)`

---

### 2. provider_profiles Table

**Purpose**: Store nurse professional information

```sql
CREATE TABLE provider_profiles (
    id INT PRIMARY KEY AUTO_INCREMENT,
    provider_id INT NOT NULL UNIQUE,
    bio LONGTEXT,
    specialization VARCHAR(100),
    experience_years INT,
    hourly_rate DECIMAL(10, 2),
    phone VARCHAR(20),
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (provider_id) REFERENCES users(id) ON DELETE CASCADE
);
```

**Indexes**:
- `INDEX idx_provider_id (provider_id)`
- `INDEX idx_is_available (is_available)`

---

### 3. certifications Table

**Purpose**: Store nurse certifications and credentials

```sql
CREATE TABLE certifications (
    id INT PRIMARY KEY AUTO_INCREMENT,
    provider_id INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    document_url VARCHAR(500),
    verified BOOLEAN DEFAULT FALSE,
    expiration_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (provider_id) REFERENCES users(id) ON DELETE CASCADE
);
```

**Indexes**:
- `INDEX idx_provider_id (provider_id)`
- `INDEX idx_verified (verified)`

---

### 4. payment_methods Table

**Purpose**: Store provider payment information

```sql
CREATE TABLE payment_methods (
    id INT PRIMARY KEY AUTO_INCREMENT,
    provider_id INT NOT NULL,
    type ENUM('bank_transfer', 'paypal', 'credit_card') NOT NULL,
    account_holder VARCHAR(255) NOT NULL,
    account_number VARCHAR(255), -- ENCRYPTED
    bank_name VARCHAR(100),
    is_primary BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (provider_id) REFERENCES users(id) ON DELETE CASCADE
);
```

**Indexes**:
- `INDEX idx_provider_id (provider_id)`
- `INDEX idx_is_primary (is_primary)`

---

### 5. payment_transactions Table

**Purpose**: Track payment history

```sql
CREATE TABLE payment_transactions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    provider_id INT NOT NULL,
    payment_method_id INT,
    amount DECIMAL(10, 2) NOT NULL,
    status ENUM('pending', 'completed', 'failed', 'cancelled') DEFAULT 'pending',
    date DATE NOT NULL,
    service_request_id INT,
    description VARCHAR(500),
    transaction_id VARCHAR(255), -- External transaction reference
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (provider_id) REFERENCES users(id),
    FOREIGN KEY (payment_method_id) REFERENCES payment_methods(id),
    FOREIGN KEY (service_request_id) REFERENCES service_requests(id)
);
```

**Indexes**:
- `INDEX idx_provider_id (provider_id)`
- `INDEX idx_status (status)`
- `INDEX idx_date (date)`

---

### 6. provider_availability Table

**Purpose**: Store nurse availability schedule

```sql
CREATE TABLE provider_availability (
    id INT PRIMARY KEY AUTO_INCREMENT,
    provider_id INT NOT NULL,
    day_of_week ENUM('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'),
    start_time TIME,
    end_time TIME,
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (provider_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_provider_day (provider_id, day_of_week)
);
```

**Indexes**:
- `INDEX idx_provider_id (provider_id)`
- `INDEX idx_day_of_week (day_of_week)`

---

## API Endpoints to Implement

### Authentication (5 endpoints)

#### 1. User Login
```
POST /api/auth/login
Content-Type: application/json

Request:
{
    "email": "nurse@example.com",
    "password": "password123"
}

Response: 200 OK
{
    "success": true,
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "user": {
        "id": 1,
        "email": "nurse@example.com",
        "fullName": "Jane Doe",
        "role": "nurse",
        "phone": "+1234567890"
    }
}

Error Responses:
- 401 Unauthorized: Invalid credentials
- 400 Bad Request: Missing required fields
```

#### 2. User Logout
```
POST /api/auth/logout
Authorization: Bearer {token}

Response: 200 OK
{
    "success": true,
    "message": "Logged out successfully"
}
```

---

### Service Requests (8 endpoints)

#### 3. Get All Service Requests for Provider
```
GET /api/service-requests?provider_id=1&status=pending&page=1&limit=10
Authorization: Bearer {token}

Response: 200 OK
{
    "success": true,
    "requests": [
        {
            "id": 1,
            "patient_id": 5,
            "patient_name": "John Smith",
            "service_type": "Home Nursing Care",
            "location": "123 Main St, City",
            "date": "2024-01-20",
            "start_time": "10:00",
            "end_time": "12:00",
            "status": "pending",
            "description": "Regular checkup and vitals monitoring",
            "created_at": "2024-01-15T10:30:00Z"
        }
    ],
    "total": 25,
    "page": 1
}
```

#### 4. Get Single Service Request
```
GET /api/service-requests/1
Authorization: Bearer {token}

Response: 200 OK
{
    "success": true,
    "request": { ... same as above ... }
}
```

#### 5. Accept Service Request
```
POST /api/service-requests/1/accept
Authorization: Bearer {token}
Content-Type: application/json

Request:
{
    "provider_id": 1
}

Response: 200 OK
{
    "success": true,
    "message": "Service request accepted"
}
```

#### 6. Reject Service Request
```
POST /api/service-requests/1/reject
Authorization: Bearer {token}
Content-Type: application/json

Request:
{
    "provider_id": 1,
    "reason": "Not available at that time"
}

Response: 200 OK
{
    "success": true,
    "message": "Service request rejected"
}
```

#### 7. Update Service Request Status
```
PUT /api/service-requests/1/status
Authorization: Bearer {token}
Content-Type: application/json

Request:
{
    "status": "completed",
    "notes": "Service completed successfully"
}

Response: 200 OK
{
    "success": true,
    "message": "Status updated"
}
```

---

### Visit Reports (5 endpoints)

#### 8. Get All Visit Reports
```
GET /api/visit-reports?provider_id=1&page=1&limit=10
Authorization: Bearer {token}

Response: 200 OK
{
    "success": true,
    "reports": [
        {
            "id": 1,
            "provider_id": 1,
            "patient_id": 5,
            "patient_name": "John Smith",
            "service_type": "Home Nursing Care",
            "location": "123 Main St",
            "scheduled_date": "2024-01-15",
            "duration_hours": 2,
            "visit_summary": "Regular checkup...",
            "vital_signs": "BP: 120/80...",
            "medications": "Aspirin 100mg...",
            "observations": "Patient stable...",
            "recommendations": "Continue medication...",
            "created_at": "2024-01-15T14:30:00Z"
        }
    ],
    "total": 50,
    "page": 1
}
```

#### 9. Get Single Visit Report
```
GET /api/visit-reports/1
Authorization: Bearer {token}

Response: 200 OK
{
    "success": true,
    "report": { ... same as above ... }
}
```

#### 10. Create Visit Report
```
POST /api/visit-reports
Authorization: Bearer {token}
Content-Type: application/json

Request:
{
    "provider_id": 1,
    "patient_id": 5,
    "patient_name": "John Smith",
    "service_type": "Home Nursing Care",
    "location": "123 Main St",
    "scheduled_date": "2024-01-15",
    "duration_hours": 2,
    "visit_summary": "Regular checkup completed",
    "vital_signs": "BP: 120/80, HR: 72, Temp: 98.6F",
    "medications": "Aspirin 100mg administered",
    "observations": "Patient stable, no complications",
    "recommendations": "Continue current medication, follow-up in 1 week"
}

Response: 201 Created
{
    "success": true,
    "report_id": 1,
    "message": "Visit report created successfully"
}
```

#### 11. Update Visit Report
```
PUT /api/visit-reports/1
Authorization: Bearer {token}
Content-Type: application/json

Request:
{
    "visit_summary": "Updated summary...",
    "vital_signs": "Updated vitals...",
    "medications": "Updated medications...",
    "observations": "Updated observations...",
    "recommendations": "Updated recommendations..."
}

Response: 200 OK
{
    "success": true,
    "message": "Visit report updated successfully"
}
```

#### 12. Delete Visit Report
```
DELETE /api/visit-reports/1
Authorization: Bearer {token}

Response: 200 OK
{
    "success": true,
    "message": "Visit report deleted successfully"
}
```

---

### Provider Profile (3 endpoints)

#### 13. Get Provider Profile
```
GET /api/providers/profile?provider_id=1
Authorization: Bearer {token}

Response: 200 OK
{
    "success": true,
    "profile": {
        "provider_id": 1,
        "bio": "Experienced nurse with 5+ years...",
        "specialization": "Home Nursing Care",
        "experience_years": 5,
        "hourly_rate": 50.00,
        "phone": "+1234567890",
        "is_available": true,
        "certifications": ["Registered Nurse (RN)", "Basic Life Support (BLS)"],
        "availability_schedule": {
            "Monday": "9:00 AM - 5:00 PM",
            "Tuesday": "9:00 AM - 5:00 PM",
            "Wednesday": "9:00 AM - 5:00 PM",
            "Thursday": "9:00 AM - 5:00 PM",
            "Friday": "9:00 AM - 5:00 PM",
            "Saturday": "Not Available",
            "Sunday": "Not Available"
        }
    }
}
```

#### 14. Update Provider Profile
```
PUT /api/providers/profile
Authorization: Bearer {token}
Content-Type: application/json

Request:
{
    "provider_id": 1,
    "bio": "Updated bio...",
    "specialization": "Home Nursing Care",
    "experience_years": 6,
    "hourly_rate": 55.00,
    "phone": "+1234567890",
    "is_available": true,
    "certifications": ["Registered Nurse (RN)", "Basic Life Support (BLS)"],
    "availability_schedule": {
        "Monday": "9:00 AM - 5:00 PM",
        ...
    }
}

Response: 200 OK
{
    "success": true,
    "message": "Provider profile updated successfully"
}
```

#### 15. Upload Certification Document
```
POST /api/providers/certifications/upload
Authorization: Bearer {token}
Content-Type: multipart/form-data

Request Parameters:
- provider_id: 1
- file: [binary file data]
- certification_name: "Registered Nurse (RN)"

Response: 200 OK
{
    "success": true,
    "certification_id": 1,
    "message": "Certification uploaded successfully",
    "file_url": "/uploads/certifications/cert_123.pdf"
}
```

---

### Payment Methods (5 endpoints)

#### 16. Get Payment Methods
```
GET /api/payments/methods?provider_id=1
Authorization: Bearer {token}

Response: 200 OK
{
    "success": true,
    "methods": [
        {
            "id": 1,
            "provider_id": 1,
            "type": "bank_transfer",
            "account_holder": "Jane Doe",
            "account_number": "****1234",
            "bank_name": "ABC Bank",
            "is_primary": true,
            "created_at": "2024-01-10T10:30:00Z"
        }
    ]
}
```

#### 17. Add Payment Method
```
POST /api/payments/methods
Authorization: Bearer {token}
Content-Type: application/json

Request:
{
    "provider_id": 1,
    "type": "bank_transfer",
    "account_holder": "Jane Doe",
    "account_number": "1234567890",
    "bank_name": "ABC Bank",
    "is_primary": false
}

Response: 201 Created
{
    "success": true,
    "method_id": 1,
    "message": "Payment method added successfully"
}
```

#### 18. Update Payment Method
```
PUT /api/payments/methods/1
Authorization: Bearer {token}
Content-Type: application/json

Request:
{
    "account_holder": "Jane Doe",
    "account_number": "0987654321",
    "is_primary": true
}

Response: 200 OK
{
    "success": true,
    "message": "Payment method updated successfully"
}
```

#### 19. Delete Payment Method
```
DELETE /api/payments/methods/1
Authorization: Bearer {token}

Response: 200 OK
{
    "success": true,
    "message": "Payment method deleted successfully"
}
```

---

### Payment Transactions (3 endpoints)

#### 20. Get Payment History
```
GET /api/payments/history?provider_id=1&page=1&limit=10&status=completed
Authorization: Bearer {token}

Response: 200 OK
{
    "success": true,
    "transactions": [
        {
            "id": 1,
            "provider_id": 1,
            "amount": 150.00,
            "status": "completed",
            "date": "2024-01-10",
            "service_request_id": 5,
            "description": "Payment for nursing service",
            "created_at": "2024-01-10T14:30:00Z"
        }
    ],
    "total": 50,
    "page": 1,
    "balance": 1500.00,
    "pending": 200.00
}
```

#### 21. Get Payment Transaction Details
```
GET /api/payments/transactions/1
Authorization: Bearer {token}

Response: 200 OK
{
    "success": true,
    "transaction": { ... same as above ... }
}
```

#### 22. Request Payment
```
POST /api/payments/request
Authorization: Bearer {token}
Content-Type: application/json

Request:
{
    "provider_id": 1,
    "service_request_ids": [1, 2, 3],
    "total_amount": 450.00,
    "payment_method_id": 1
}

Response: 200 OK
{
    "success": true,
    "payment_request_id": 1,
    "message": "Payment request submitted",
    "estimated_processing_time": "2-3 business days"
}
```

---

### Availability/Schedule (2 endpoints)

#### 23. Get Provider Availability
```
GET /api/providers/availability?provider_id=1
Authorization: Bearer {token}

Response: 200 OK
{
    "success": true,
    "schedule": {
        "Monday": { "start": "09:00", "end": "17:00", "available": true },
        "Tuesday": { "start": "09:00", "end": "17:00", "available": true },
        "Wednesday": { "start": "09:00", "end": "17:00", "available": true },
        "Thursday": { "start": "09:00", "end": "17:00", "available": true },
        "Friday": { "start": "09:00", "end": "17:00", "available": true },
        "Saturday": { "available": false },
        "Sunday": { "available": false }
    }
}
```

#### 24. Update Provider Availability
```
PUT /api/providers/availability
Authorization: Bearer {token}
Content-Type: application/json

Request:
{
    "provider_id": 1,
    "schedule": {
        "Monday": { "start": "09:00", "end": "17:00", "available": true },
        ...
    }
}

Response: 200 OK
{
    "success": true,
    "message": "Availability updated successfully"
}
```

---

### Dashboard/Statistics (1 endpoint)

#### 25. Get Nurse Dashboard Statistics
```
GET /api/nurses/dashboard?provider_id=1
Authorization: Bearer {token}

Response: 200 OK
{
    "success": true,
    "stats": {
        "total_requests": 50,
        "completed_requests": 45,
        "pending_requests": 3,
        "rejected_requests": 2,
        "total_earnings": 2250.00,
        "pending_payments": 150.00,
        "completed_payments": 2100.00,
        "average_rating": 4.8,
        "total_patients": 25,
        "services_this_month": 12,
        "hours_worked": 24
    }
}
```

---

## Implementation Priority

### Phase 1 (Critical - Must Have)
- [ ] Database schema creation
- [ ] User authentication endpoints
- [ ] Service request endpoints (get, accept, reject, update status)
- [ ] Visit report endpoints (CRUD)
- [ ] Provider profile endpoints (get, update)

### Phase 2 (Important - Should Have)
- [ ] Payment method endpoints (CRUD)
- [ ] Payment transaction endpoints
- [ ] Availability/schedule endpoints
- [ ] Dashboard statistics endpoint
- [ ] Certification upload

### Phase 3 (Nice to Have - Could Have)
- [ ] Advanced filtering and search
- [ ] Report generation and export
- [ ] Notification system
- [ ] Analytics and insights
- [ ] Rating and review system

---

## Testing Checklist

- [ ] All endpoints return correct status codes
- [ ] All endpoints validate input data
- [ ] All endpoints check authentication/authorization
- [ ] All responses follow consistent JSON format
- [ ] All error messages are descriptive
- [ ] All database constraints are enforced
- [ ] All endpoints handle edge cases
- [ ] All endpoints are documented in Swagger/OpenAPI
- [ ] Performance is acceptable (< 2s response time)
- [ ] Security is verified (SQL injection, XSS, etc.)

---

## Security Considerations

1. **Authentication**: Implement JWT token validation on all endpoints
2. **Authorization**: Verify provider can only access their own data
3. **Data Encryption**: Encrypt sensitive data (account numbers, etc.)
4. **Input Validation**: Validate all incoming data
5. **Rate Limiting**: Implement rate limiting to prevent abuse
6. **CORS**: Configure CORS for security
7. **HTTPS**: Enforce HTTPS in production
8. **SQL Injection**: Use parameterized queries
9. **Logging**: Log all important operations
10. **Error Handling**: Never expose sensitive information in error messages

---

## Performance Optimization

1. **Database Indexes**: Add indexes on frequently queried columns
2. **Query Optimization**: Optimize JOIN queries
3. **Pagination**: Implement pagination for list endpoints
4. **Caching**: Consider caching for frequently accessed data
5. **API Response Size**: Return only necessary fields
6. **Compression**: Gzip response bodies
7. **Connection Pooling**: Use database connection pooling

---

## Deliverables

Upon completion of backend development:

1. ✅ All database tables created
2. ✅ All API endpoints implemented
3. ✅ API documentation (Swagger/OpenAPI)
4. ✅ Integration tests
5. ✅ Performance tests
6. ✅ Security audit report
7. ✅ Database backup strategy
8. ✅ Deployment guide

---

## Contact & Support

For questions about the frontend requirements:
- See `NURSE_ROLE_GUIDE.md` for complete feature documentation
- See `lib/services/api_endpoints.dart` for request/response formats
- Refer to individual service files for method signatures
