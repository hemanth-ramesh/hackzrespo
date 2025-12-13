# SmartWaste Management System

A comprehensive waste management system for Tumkur City Corporation that connects citizens, drivers, and administrators through a real-time platform.

## 🚀 Features

### 🏠 Citizen Portal
- **User Registration & Login**: Secure authentication with role-based access
- **Waste Pickup Requests**: Schedule pickups with detailed categorization
- **Real-time Tracking**: Monitor driver location and estimated arrival times
- **Request History**: View all past and current requests
- **Emergency Reporting**: Quick emergency waste reporting
- **Multiple Waste Categories**: General, plastic, e-waste, medical, hazardous, etc.
- **Flexible Scheduling**: Choose preferred pickup times

### 🚚 Driver Portal
- **Available Requests**: View and accept pickup requests in real-time
- **Navigation System**: Integrated GPS navigation to pickup locations
- **Vehicle Management**: Monitor fuel levels, vehicle status, and maintenance
- **Earnings Tracking**: View daily earnings and payment history
- **Route Optimization**: Efficient route planning for multiple pickups
- **Status Updates**: Real-time status updates for assigned requests
- **Communication**: Direct contact with citizens and dispatch

### 🛡️ Admin Dashboard
- **Fleet Management**: Monitor all vehicles and drivers in real-time
- **Request Management**: Overview and assignment of all pickup requests
- **Driver Management**: Add, remove, and manage driver accounts
- **Analytics & Reports**: Comprehensive analytics and performance metrics
- **Revenue Tracking**: Monitor financial performance
- **System Configuration**: Configure system settings and parameters
- **Emergency Alerts**: Real-time emergency notifications

### 🔔 Real-time Notifications
- **WebSocket Integration**: Instant notifications for all users
- **Multi-channel Support**: In-app, SMS, and email notifications
- **Role-based Alerts**: Targeted notifications based on user roles
- **Emergency Broadcasting**: Critical alerts to all users

## 🏗️ Technical Architecture

### Frontend
- **Framework**: Next.js 15 with App Router
- **UI Components**: Shadcn/ui with Tailwind CSS
- **State Management**: Zustand for client state
- **TypeScript**: Full type safety throughout
- **Responsive Design**: Mobile-first approach

### Backend
- **API Routes**: Next.js API routes with RESTful design
- **Database**: SQLite with Prisma ORM
- **Authentication**: bcryptjs for password hashing
- **Real-time**: Socket.IO WebSocket service
- **File Upload**: Cloudinary integration for images

### Database Schema
- **Users**: Multi-role authentication (Citizen, Driver, Admin)
- **Waste Requests**: Detailed request tracking with status management
- **Vehicles**: Fleet management with maintenance logs
- **Assignments**: Driver-request assignment tracking
- **Notifications**: Real-time notification system

## 🚀 Getting Started

### Prerequisites
- Node.js 18+ 
- npm or yarn
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd smartwaste-management
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Setup database**
   ```bash
   npm run db:push
   npm run db:generate
   ```

4. **Start notification service**
   ```bash
   cd mini-services/notification-service
   npm install
   npm run dev
   ```

5. **Start the main application**
   ```bash
   npm run dev
   ```

6. **Access the application**
   - Main App: http://localhost:3000
   - Notification Service: http://localhost:3001 (HTTP), http://localhost:3002 (WebSocket)

## 📱 Usage Guide

### For Citizens
1. **Register**: Create an account with your details
2. **Login**: Access your dashboard
3. **Create Request**: Fill in pickup details (location, waste type, quantity)
4. **Track**: Monitor real-time driver location and status
5. **History**: View all your past requests

### For Drivers
1. **Login**: Access your driver dashboard
2. **View Requests**: See available pickup requests in your area
3. **Accept**: Accept requests that fit your schedule
4. **Navigate**: Use integrated navigation to reach locations
5. **Update Status**: Mark pickups as in-progress or completed
6. **Track Earnings**: Monitor your daily and total earnings

### For Administrators
1. **Login**: Access the admin dashboard
2. **Monitor**: View all system activities in real-time
3. **Manage**: Assign drivers, manage fleet, handle requests
4. **Analyze**: Review performance metrics and reports
5. **Configure**: Update system settings and parameters

## 🔧 Configuration

### Environment Variables
Create a `.env.local` file with:
```env
DATABASE_URL="file:./dev.db"
NEXTAUTH_SECRET="your-secret-key"
NEXTAUTH_URL="http://localhost:3000"
```

### Database Configuration
The system uses SQLite by default. To use a different database:
1. Update `prisma/schema.prisma`
2. Install the appropriate database driver
3. Update the `DATABASE_URL` environment variable

## 🧪 Testing

### Run Tests
```bash
npm run test
```

### Linting
```bash
npm run lint
```

### Build for Production
```bash
npm run build
npm start
```

## 📊 API Endpoints

### Authentication
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login

### Requests
- `GET /api/requests` - Get waste requests
- `POST /api/requests` - Create new request

### Assignments
- `POST /api/assignments` - Assign driver to request
- `PUT /api/assignments` - Update assignment status

### Notifications
- `GET /api/notifications` - Get user notifications
- `PUT /api/notifications` - Mark notifications as read

## 🌐 WebSocket Events

### Client to Server
- `join` - Join room with user role and ID
- `location_update` - Update driver location
- `new_request` - Notify about new request
- `assignment_update` - Update assignment status
- `emergency_alert` - Send emergency notification

### Server to Client
- `notification` - General notifications
- `driver_location` - Driver location updates
- `user_status` - User online/offline status
- `emergency` - Emergency broadcasts

## 🎨 UI Components

The system uses Shadcn/ui components for consistent design:
- Forms with validation
- Responsive tables
- Interactive charts
- Modal dialogs
- Notification toasts
- Progress indicators

## 🔒 Security Features

- **Password Hashing**: bcryptjs for secure password storage
- **Role-based Access**: Different access levels for different user types
- **Input Validation**: Comprehensive validation on all inputs
- **SQL Injection Protection**: Prisma ORM prevents SQL injection
- **XSS Protection**: Built-in Next.js XSS protection

## 📈 Performance Features

- **Real-time Updates**: WebSocket for instant notifications
- **Optimized Database**: Efficient queries with proper indexing
- **Lazy Loading**: Components load as needed
- **Caching**: Appropriate caching strategies
- **Responsive Images**: Optimized image delivery

## 🚀 Deployment

### Docker Deployment
```bash
docker build -t smartwaste .
docker run -p 3000:3000 smartwaste
```

### Vercel Deployment
```bash
npm run build
vercel --prod
```

### Traditional Hosting
```bash
npm run build
npm start
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

For support and questions:
- Email: support@smartwaste.com
- Phone: 1800-SMART-WASTE
- Documentation: [Link to documentation]

## 🗺️ Roadmap

### Phase 1 (Current)
- ✅ Basic user authentication
- ✅ Waste request system
- ✅ Driver assignment
- ✅ Real-time notifications
- ✅ Admin dashboard

### Phase 2 (Upcoming)
- 🔄 Mobile applications (iOS/Android)
- 🔄 Payment gateway integration
- 🔄 Advanced analytics
- 🔄 IoT sensor integration
- 🔄 AI-powered route optimization

### Phase 3 (Future)
- 📋 Multi-city support
- 📋 Recycling rewards program
- 📋 Waste classification AI
- 📋 Predictive analytics
- 📋 Citizen engagement features

## 📊 System Architecture Diagram

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Citizen App   │    │   Driver App    │    │   Admin Panel   │
└─────────┬───────┘    └─────────┬───────┘    └─────────┬───────┘
          │                      │                      │
          └──────────────────────┼──────────────────────┘
                                 │
                    ┌─────────────┴─────────────┐
                    │     Next.js Backend       │
                    │   (API Routes + Auth)    │
                    └─────────────┬─────────────┘
                                 │
                    ┌─────────────┴─────────────┐
                    │      Prisma ORM          │
                    │      Database Layer       │
                    └─────────────┬─────────────┘
                                 │
                    ┌─────────────┴─────────────┐
                    │       SQLite DB           │
                    └───────────────────────────┘

          ┌─────────────────┐
          │ Notification    │
          │ Service (WS)    │
          └─────────────────┘
```

## 📱 Mobile Responsiveness

The application is fully responsive and works on:
- 📱 Mobile phones (320px+)
- 📟 Tablets (768px+)
- 💻 Desktops (1024px+)

## 🌍 Multi-language Support

Currently supports:
- 🇮🇳 English (Primary)
- 🇮🇳 Kannada (Planned)
- 🇮🇳 Hindi (Planned)

## 🔄 Data Flow

1. **Citizen creates request** → Database → WebSocket notification to drivers
2. **Driver accepts request** → Database → WebSocket notification to citizen
3. **Driver updates location** → WebSocket broadcast to admins
4. **Admin assigns driver** → Database → WebSocket notifications
5. **Request completed** → Database → WebSocket notifications to all

---

**SmartWaste Management System** - Making Tumkur cleaner, one pickup at a time! 🌱♻️