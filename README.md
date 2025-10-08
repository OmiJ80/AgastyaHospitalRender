# Agastya Hospital Appointment System - Spring Boot Backend

[![Deploy on Railway](https://railway.app/button.svg)](https://railway.app/template/ZhFTNS?referralCode=alphasec)

## 🏥 Overview

This is a complete Spring Boot backend application for the Agastya Hospital appointment management system. It provides REST APIs for appointment submission, management, and an admin dashboard for hospital staff.

## 🔐 **Authentication & Security**

### **Admin Dashboard Access**
The admin dashboard is now **protected with authentication**. You must log in to access appointment management features.

### **Authentication Configuration**
Admin credentials are now managed securely using environment variables:

**Environment Variables:**
- `ADMIN_USERNAME` - Username for primary admin (defaults to "admin" if not set)
- `ADMIN_PASSWORD` - Password for primary admin (defaults to a secure password if not set)
- `HOSPITAL_ADMIN_USERNAME` - Username for hospital admin (defaults to "hospital_admin" if not set)
- `HOSPITAL_ADMIN_PASSWORD` - Password for hospital admin (defaults to a secure password if not set)

**Important:** For production use, always set these environment variables with secure values.

### **Access URLs**
- **Login Page**: http://localhost:8080/login
- **Admin Dashboard**: http://localhost:8080/admin (requires login)
- **Main Website**: http://localhost:8080 (public access)

### **Security Features**
- ✅ **Form-based authentication** with custom login page
- ✅ **Session management** with 30-minute timeout
- ✅ **Protected admin routes** - requires ADMIN role
- ✅ **Public API endpoints** for appointment submission
- ✅ **Logout functionality** with session invalidation
- ✅ **CSRF protection** for forms
- ✅ **Password encryption** using BCrypt

## 🚀 Features

### **Deployment Ready**
- ✅ **Railway Deployment** - Ready to deploy on Railway with included Dockerfile and railway.json
- ✅ **Render Deployment** - Ready to deploy on Render with included Dockerfile and render.yaml
- ✅ **Vercel Frontend** - Static frontend files ready for Vercel deployment
- ✅ **Environment Variables** - Configured for easy deployment
- ✅ **CORS Configuration** - Properly set up for cross-domain deployment

### **Backend Features**
- ✅ **Spring Boot 3.2.0** with Java 17
- ✅ **REST API** endpoints for appointment management
- ✅ **JPA/Hibernate** for database operations
- ✅ **H2 Database** (in-memory for development)
- ✅ **Input Validation** with Bean Validation
- ✅ **CORS Support** for frontend integration
- ✅ **Admin Dashboard** with Thymeleaf templates

### **API Endpoints**
- `POST /api/appointments/submit` - Submit new appointment
- `GET /api/appointments` - Get all appointments
- `GET /api/appointments/{id}` - Get appointment by ID
- `GET /api/appointments/status/{status}` - Get appointments by status
- `PUT /api/appointments/{id}/status` - Update appointment status
- `PUT /api/appointments/{id}/confirm` - Confirm appointment
- `PUT /api/appointments/{id}/cancel` - Cancel appointment
- `GET /api/appointments/stats` - Get appointment statistics
- `GET /admin` - Admin dashboard

## 📋 Prerequisites

- **Java 17** or higher
- **Maven 3.6+** (or use the included Maven wrapper)
- **Web browser** for testing

## 🛠️ Installation & Setup

### **1. Navigate to Project Directory**
```bash
cd agastya-hospital-springboot
```

### **2. Build the Project**
```bash
./mvnw clean install
```
*Or if you have Maven installed:*
```bash
mvn clean install
```

### **3. Run the Application**
```bash
./mvnw spring-boot:run
```
*Or:*
```bash
mvn spring-boot:run
```

### **4. Access the Application**
- **Main Website**: http://localhost:8080
- **Admin Dashboard**: http://localhost:8080/admin
- **H2 Database Console**: http://localhost:8080/h2-console
- **API Documentation**: http://localhost:8080/api/appointments

## 🌐 Usage

### **For Patients (Main Website)**
1. Visit http://localhost:8080
2. Fill out the appointment form
3. Submit the form to receive an appointment ID
4. Form data is automatically saved to the database

### **For Hospital Staff (Admin Dashboard)**
1. Visit http://localhost:8080/admin
2. **You will be redirected to the login page**
3. **Enter your admin credentials**
4. **After successful login**, you'll be redirected to the admin dashboard
5. View real-time appointment statistics
6. Filter appointments by status (All, Pending, Confirmed, Cancelled)
7. Confirm or cancel appointment requests
8. Dashboard auto-refreshes every 30 seconds
9. **Click "Logout" to end your session**

### **Authentication Flow**
1. **Unauthenticated users** trying to access `/admin` are redirected to `/login`
2. **Login form** validates credentials against server-side authentication
3. **Successful login** creates a session and redirects to admin dashboard
4. **Session expires** after 30 minutes of inactivity
5. **Logout** invalidates the session and redirects to login page

## 📊 Database

### **H2 Database Console**
- **URL**: http://localhost:8080/h2-console
- **JDBC URL**: `jdbc:h2:mem:hospitaldb`
- **Username**: `sa`
- **Password**: `password`

### **Database Schema**
```sql
CREATE TABLE appointments (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    service VARCHAR(50) NOT NULL,
    message TEXT,
    status VARCHAR(20) DEFAULT 'PENDING',
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);
```

## 🔧 Configuration

### **Application Properties**
The application can be configured via `src/main/resources/application.properties`:

```properties
# Server Configuration
server.port=8080

# Database Configuration
spring.datasource.url=jdbc:h2:mem:hospitaldb
spring.datasource.username=sa
spring.datasource.password=password

# JPA Configuration
spring.jpa.hibernate.ddl-auto=create-drop
spring.jpa.show-sql=true
```

### **Production Database**
To use MySQL in production, update the properties:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/hospital_db
spring.datasource.username=your_username
spring.datasource.password=your_password
spring.jpa.hibernate.ddl-auto=update
```

## 📱 API Testing

### **Submit Appointment (POST)**
```bash
curl -X POST http://localhost:8080/api/appointments/submit \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "phone": "+91 9876543210",
    "service": "General Medicine",
    "message": "Need consultation"
  }'
```

### **Get All Appointments (GET)**
```bash
curl http://localhost:8080/api/appointments
```

### **Get Appointment Statistics (GET)**
```bash
curl http://localhost:8080/api/appointments/stats
```

### **Update Appointment Status (PUT)**
```bash
curl -X PUT http://localhost:8080/api/appointments/1/status \
  -H "Content-Type: application/json" \
  -d '{"status": "CONFIRMED"}'
```

## 🏗️ Project Structure

```
src/
├── main/
│   ├── java/com/agastya/hospital/
│   │   ├── HospitalApplication.java          # Main Spring Boot class
│   │   ├── controller/
│   │   │   ├── AppointmentController.java    # REST API endpoints
│   │   │   └── AdminController.java          # Admin dashboard
│   │   ├── entity/
│   │   │   ├── Appointment.java              # JPA entity
│   │   │   └── AppointmentStatus.java        # Status enum
│   │   ├── repository/
│   │   │   └── AppointmentRepository.java    # Data access layer
│   │   └── service/
│   │       └── AppointmentService.java       # Business logic
│   ├── resources/
│   │   ├── application.properties            # Configuration
│   │   ├── static/                          # Frontend files
│   │   │   ├── index.html
│   │   │   ├── css/style.css
│   │   │   ├── js/script.js
│   │   │   └── images/
│   │   └── templates/
│   │       └── admin-dashboard.html          # Admin dashboard
│   └── test/                                # Unit tests
└── pom.xml                                  # Maven dependencies
```

## 🔒 Security Features

- **Input Validation**: All appointment fields are validated
- **CORS Configuration**: Properly configured for frontend access
- **SQL Injection Prevention**: JPA/Hibernate protects against SQL injection
- **XSS Protection**: Input sanitization and validation

## 📈 Monitoring

The application includes Spring Boot Actuator endpoints:
- **Health Check**: http://localhost:8080/actuator/health
- **Application Info**: http://localhost:8080/actuator/info
- **Metrics**: http://localhost:8080/actuator/metrics

## 🚀 Deployment

### **Railway Deployment (Backend)**

1. **Using the Deploy Button**
   - Click the "Deploy on Railway" button at the top of this README
   - Follow the Railway setup instructions

2. **Manual Deployment**
   - Fork this repository to your GitHub account
   - Create a new project on Railway from your GitHub repository
   - Railway will automatically detect the Dockerfile and deploy
   - Set environment variables in the Railway dashboard

3. **Using the Deployment Script**
   - Run the included PowerShell script: `./deploy-railway.ps1`
   - Follow the prompts to deploy to Railway

### **Render Deployment (Backend)**

1. **Using Blueprint**
   - Fork this repository to your GitHub account
   - Create a new Blueprint on Render from your GitHub repository
   - Render will automatically detect the render.yaml file and configure your services
   - Set environment variables in the Render dashboard

2. **Manual Deployment**
   - Fork this repository to your GitHub account
   - Create a new Web Service on Render, selecting Docker runtime
   - Connect your GitHub repository
   - Set environment variables in the Render dashboard

3. **Using the Deployment Script**
   - Run the included PowerShell script: `./deploy-render.ps1`
   - Follow the instructions to prepare for Render deployment

### **Vercel Deployment (Frontend)**

1. **Extract Frontend Files**
   - Run the included PowerShell script: `./extract-frontend.ps1`
   - This will create a `../agastya-hospital-frontend` directory with all frontend files

2. **Deploy to Vercel**
   - Create a new project on Vercel
   - Import the extracted frontend directory
   - Set the `API_URL` environment variable to your backend URL (Railway or Render)

### **Render Deployment (Frontend)**

1. **Using Blueprint**
   - The render.yaml file already configures the frontend deployment
   - Render will automatically deploy the frontend as a static site

2. **Manual Deployment**
   - Create a new Static Site on Render
   - Connect your GitHub repository
   - Set the publish directory to `src/main/resources/static`
   - Set the `API_URL` environment variable to your backend URL

### **Local Deployment**

```bash
# Build the JAR
./mvnw clean package

# Run the application
java -jar target/hospital-appointment-system-1.0.0.jar
```

### **Docker Deployment**
```bash
# Build the Docker image
docker build -t agastya-hospital .

# Run the container
docker run -p 8080:8080 agastya-hospital
```

For detailed deployment instructions, see the [DEPLOYMENT.md](DEPLOYMENT.md) file.

## 🆘 Troubleshooting

### **Common Issues**

1. **Port 8080 already in use**
   - Change port in `application.properties`: `server.port=8081`
   - Or set the `PORT` environment variable

2. **Database connection issues**
   - Check H2 console at http://localhost:8080/h2-console
   - Verify JDBC URL: `jdbc:h2:mem:hospitaldb`
   - For production, configure MySQL using environment variables

3. **CORS errors**
   - Check `WebConfig.java` for CORS configuration
   - Ensure `CORS_ALLOWED_ORIGINS` environment variable is set correctly
   - For Render, make sure it includes your frontend URL

4. **Render deployment issues**
   - Verify the Dockerfile is correctly configured
   - Check that render.yaml has the correct service configurations
   - Ensure all required environment variables are set

5. **Frontend not connecting to backend**
   - Verify the `API_URL` environment variable is set correctly
   - For Render, ensure the backend service is running
   - Check browser console for CORS or connection errors
   - Check browser console for specific errors

4. **Railway deployment issues**
   - Ensure all required environment variables are set
   - Check the deployment logs for errors
   - Verify the Dockerfile is correctly configured

5. **Vercel frontend not connecting to backend**
   - Ensure the `API_URL` environment variable is set correctly in Vercel
   - Check that the Railway backend is running
   - Verify CORS is properly configured

## 📞 Support

For technical support or questions about the Spring Boot backend:
- Check the application logs for error details
- Use H2 console to inspect database state
- Test API endpoints with curl or Postman

---

**🏥 Your Agastya Hospital Spring Boot backend is ready for production use!**

