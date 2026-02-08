# Anonymous Complaint Tracking System - Citizen Services Portal

A comprehensive web application for citizens to register complaints anonymously with real-time tracking, geo-tagging, and admin management.

## 🌟 Features

- **Anonymous Complaint Registration**: Citizens can report issues without revealing their identity
- **Geo-Tagging**: Location-based complaint submission with map integration
- **Real-time Tracking**: Track complaint status with unique tracking IDs
- **Admin Dashboard**: Comprehensive admin portal for complaint management
- **Black Box Architecture**: Secure and private citizen data handling
- **Mobile Responsive**: Works seamlessly on all devices
- **Category Management**: Organize complaints by categories
- **Status Updates**: Real-time complaint status notifications

## 📋 Complaint Categories

- Infrastructure Issues
- Public Safety
- Sanitation
- Traffic & Roads
- Public Services
- Utilities (Water, Electricity, Gas)
- Health Services
- Education
- Other

## 🏗️ Project Structure

```
complaint-portal/
├── backend/                 # Node.js/Express API
│   ├── src/
│   │   ├── models/         # Database schemas
│   │   ├── routes/         # API endpoints
│   │   ├── controllers/    # Business logic
│   │   ├── middleware/     # Authentication, validation
│   │   ├── utils/          # Helper functions
│   │   └── server.js       # Express app
│   ├── .env.example        # Environment variables template
│   └── package.json        # Dependencies
│
├── frontend/               # React application
│   ├── public/             # Static files
│   ├── src/
│   │   ├── components/     # Reusable components
│   │   ├── pages/          # Page components
│   │   ├── services/       # API calls
│   │   ├── styles/         # CSS files
│   │   ├── App.js          # Main app component
│   │   └── index.js        # Entry point
│   └── package.json        # Dependencies
│
├── docs/                   # Documentation
│   ├── API.md             # API documentation
│   ├── SETUP.md           # Setup instructions
│   └── DEPLOYMENT.md      # Deployment guide
│
└── README.md              # This file
```

## 🚀 Quick Start

### Prerequisites
- Node.js (v14+)
- npm or yarn
- MongoDB (local or Atlas)
- Git

### Backend Setup

```bash
cd backend
npm install
cp .env.example .env
# Edit .env with your configuration
npm start
```

### Frontend Setup

```bash
cd frontend
npm install
npm start
```

The application will be available at `http://localhost:3000`

## 📝 Environment Variables

Create a `.env` file in the backend directory:

```
PORT=5000
MONGODB_URI=mongodb://localhost:27017/complaint-portal
JWT_SECRET=your_secret_key_here
NODE_ENV=development
FRONTEND_URL=http://localhost:3000
```

## 🔐 Security Features

- Anonymous tracking with encrypted IDs
- No personal data collection (black box method)
- JWT token-based authentication for admins
- Input validation and sanitization
- Rate limiting on API endpoints
- CORS protection

## 📱 API Endpoints

### Public Routes
- `POST /api/complaints/register` - Register new complaint
- `GET /api/complaints/track/:trackingId` - Track complaint status
- `GET /api/categories` - Get complaint categories

### Admin Routes (Protected)
- `GET /api/admin/complaints` - Get all complaints
- `PATCH /api/admin/complaints/:id/status` - Update complaint status
- `GET /api/admin/dashboard` - Dashboard statistics
- `GET /api/admin/map` - Geo-tagged complaints map

## 🗺️ Geo-Tagging

The system uses:
- **Frontend**: Leaflet.js or Google Maps for location selection
- **Backend**: MongoDB geospatial queries
- **Privacy**: Stores location without user identification

## 📊 Complaint Lifecycle

1. **Submitted** - Complaint registered
2. **Acknowledged** - Received by authority
3. **Under Investigation** - Being processed
4. **In Progress** - Action initiated
5. **Resolved** - Issue fixed
6. **Closed** - Complaint closed

## 🧪 Testing

```bash
# Backend tests
cd backend
npm test

# Frontend tests
cd frontend
npm test
```

## 📦 Deployment

### Using Git

```bash
git clone <repository-url>
cd complaint-portal
git push heroku main  # For Heroku deployment
```

See [DEPLOYMENT.md](docs/DEPLOYMENT.md) for detailed instructions.

## 🤝 Contributing

1. Create a feature branch (`git checkout -b feature/amazing-feature`)
2. Commit your changes (`git commit -m 'Add amazing feature'`)
3. Push to the branch (`git push origin feature/amazing-feature`)
4. Open a Pull Request

## 📄 License

This project is licensed under the MIT License.

## 📞 Support

For support, contact: support@complaint-portal.local

## 🙏 Acknowledgments

- Built with Node.js, React, and MongoDB
- Geo-location features powered by Leaflet.js
- Designed for citizen engagement and transparent governance
