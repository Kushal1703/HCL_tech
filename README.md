# 🏥 Insurance Premium Late Payment Management System

## 🎯 Problem Statement

Insurance companies face challenges in tracking premium payments and calculating late fees across multiple regions. With thousands of policies across different states, manual tracking leads to:
- **Revenue Loss**: Delayed or missed late fee collection
- **Customer Dissatisfaction**: Inconsistent fee calculation
- **Operational Inefficiency**: Manual tracking across regions
- **Compliance Risks**: Inconsistent policy enforcement

## 💡 Solution Overview

An intelligent **Insurance Premium Late Payment Dashboard** that:
- ✅ Automatically calculates late fees based on policy type and delay duration
- ✅ Provides region-wise analytics (US Central, East, South, West)
- ✅ Identifies high-risk customers with payment delays
- ✅ Generates actionable reports for collection teams
- ✅ Real-time dashboard for management oversight

## 🏗️ Architecture

```
┌─────────────────┐
│   Frontend      │
│  (React/HTML)   │ ← User Interface
│   Dashboard     │
└────────┬────────┘
         │ REST API
         ▼
┌─────────────────┐
│   Backend       │
│  (Flask/FastAPI)│ ← Business Logic
│  Python API     │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│   Data Layer    │
│  CSV Files      │ ← Insurance Records
│  (4 Regions)    │
└─────────────────┘
```

### Component Details

1. **Frontend Dashboard**
   - Regional overview cards
   - Late payment list with filters
   - Customer search functionality
   - Late fee calculation summary
   - Export reports (CSV/PDF)

2. **Backend API**
   - `/api/late-payments` - Get all late payments
   - `/api/calculate-fee` - Calculate late fee for policy
   - `/api/regional-stats` - Regional analytics
   - `/api/customer/{id}` - Customer payment history
   - `/api/high-risk` - Identify high-risk customers

3. **Business Logic**
   - **Late Fee Formula** (Region-Specific): 
     - Central: 0.5% × months_late × premium
     - East: 0.625% × months_late × premium
     - West: 0.792% × months_late × premium
     - South: 0.25% × months_late × premium
     - No base fee, No cap - Simple progressive only
   - **Risk Classification**:
     - Low: 0-30 days delay
     - Medium: 31-90 days delay
     - High: 90+ days delay

## 🎨 UI Wireframes

### Main Dashboard
```
┌──────────────────────────────────────────────────────────┐
│  Insurance Late Payment Dashboard              [Logout]  │
├──────────────────────────────────────────────────────────┤
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐│
│  │ Central  │  │  East    │  │  South   │  │  West    ││
│  │ 156 Late │  │ 142 Late │  │ 189 Late │  │ 123 Late ││
│  │ $45.2K   │  │ $38.9K   │  │ $52.1K   │  │ $35.8K   ││
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘│
├──────────────────────────────────────────────────────────┤
│  Filters: [Region ▼] [Risk Level ▼] [Policy Type ▼]     │
├──────────────────────────────────────────────────────────┤
│  Customer ID │ Name     │ Region  │ Days Late │ Fee     ││
│  1354        │ Aaron D. │ Central │ 183       │ $500    ││
│  697         │ Adam S.  │ Central │ 549       │ $6,000  ││
│  674         │ Albert F.│ Central │ 459       │ $500    ││
│  ...         │ ...      │ ...     │ ...       │ ...     ││
└──────────────────────────────────────────────────────────┘
```

## 🛠️ Tech Stack

### Backend
- **Language**: Python 3.10+
- **Framework**: Flask (REST API)
- **Data Processing**: Pandas, NumPy
- **Date Handling**: datetime, dateutil

### Frontend
- **Framework**: HTML5 + Vanilla JavaScript (Fast MVP)
- **Styling**: Bootstrap 5 / Tailwind CSS
- **Charts**: Chart.js for analytics
- **Alternative**: React.js (if time permits)

### Deployment
- **Backend**: Render / Railway (Python)
- **Frontend**: Vercel / Netlify
- **Alternative**: Single deployment on Render

### Development Tools
- **Version Control**: Git + GitHub
- **API Testing**: Postman / Thunder Client
- **Code Quality**: Pylint, Black

## 📂 Project Structure

```
Hcl_Te/
├── README.md                    # This file
├── ARCHITECTURE.md              # Detailed architecture
├── backend/
│   ├── app.py                   # Flask application
│   ├── requirements.txt         # Python dependencies
│   ├── models/
│   │   └── late_fee_calculator.py
│   ├── routes/
│   │   ├── payments.py
│   │   └── analytics.py
│   ├── utils/
│   │   └── data_loader.py
│   └── config.py
├── frontend/
│   ├── index.html               # Main dashboard
│   ├── css/
│   │   └── style.css
│   ├── js/
│   │   ├── app.js
│   │   └── api.js
│   └── assets/
├── data/
│   └── HCL_tech/               # Insurance data (existing)
├── tests/
│   └── test_api.py
└── deployment/
    ├── render.yaml
    └── vercel.json
```

## 🚀 Quick Start

### Prerequisites
```bash
python3 --version  # 3.10+
node --version     # 16+ (optional)
```

### Backend Setup
```bash
cd backend
pip install -r requirements.txt
python app.py
# API runs on http://localhost:5000
```

### Frontend Setup
```bash
cd frontend
# Option 1: Simple HTTP server
python3 -m http.server 8000

# Option 2: Live server (if using VS Code)
# Install Live Server extension and click "Go Live"
```

### Run Tests
```bash
cd tests
pytest test_api.py -v
```

## 📊 Sample API Responses

### GET `/api/late-payments?region=Central&limit=5`
```json
{
  "total": 156,
  "data": [
    {
      "customer_id": 1354,
      "name": "Aaron Dillon",
      "policy_id": "19181_1354",
      "policy_type": "TermLife",
      "premium_amount": 5000,
      "next_premium_date": "2011-03-31",
      "actual_paid_date": "2011-09-25",
      "days_late": 183,
      "late_fee": 500,
      "risk_level": "high"
    }
  ]
}
```

### POST `/api/calculate-fee`
```json
Request:
{
  "premium_amount": 5000,
  "days_late": 150,
  "region": "Central"
}

Response:
{
  "success": true,
  "premium_amount": 5000,
  "days_late": 150,
  "region": "Central",
  "late_fee": 125,
  "breakdown": {
    "region": "Central",
    "months_late": 5.0,
    "rate_per_month": 0.005,
    "percentage": 0.025,
    "total_fee": 125
  },
  "risk_level": "medium"
}
```

## 🎯 MVP Features (4-Hour Implementation)

### Must Have ✅
- [x] Load data from 4 regional CSV files
- [x] Calculate late fees with formula
- [x] Display dashboard with regional cards
- [x] List late payments with filters
- [x] REST API with 3+ endpoints
- [x] Deploy backend to cloud

### Nice to Have ⭐
- [ ] Customer search functionality
- [ ] Export reports (CSV)
- [ ] Email notifications (simulated)
- [ ] Chart visualizations

### Future Enhancements 🚀
- [ ] Database integration (PostgreSQL)
- [ ] Authentication & Authorization
- [ ] Payment gateway integration
- [ ] Mobile app
- [ ] ML-based risk prediction

## 👥 Team Contributions

| Member | Role | Responsibilities |
|--------|------|-----------------|
| Member 1 | Backend Lead | API development, late fee logic, data processing |
| Member 2 | Frontend Lead | Dashboard UI, API integration, charts |
| Member 3 | Full Stack | Deployment, testing, documentation |

## 📈 Success Metrics

- ✅ **Working Demo**: Live URL accessible to judges
- ✅ **Core Functionality**: Late fee calculation working end-to-end
- ✅ **Regional Analytics**: Display data for all 4 regions
- ✅ **API Quality**: 3+ endpoints with proper error handling
- ✅ **UI/UX**: Clean, responsive dashboard
- ✅ **Documentation**: Clear README with setup instructions

## 🔗 Deployment Links

- **Live Demo**: `https://your-app.vercel.app` (TBD)
- **API Endpoint**: `https://your-api.render.com` (TBD)
- **GitHub Repository**: `https://github.com/your-team/hcl-insurance` (TBD)

## 📝 Design Decisions

### Why Flask over FastAPI?
- Simpler for MVP
- Less boilerplate code
- Easier deployment
- Team familiarity

### Why Vanilla JS over React?
- Faster initial setup
- No build process needed
- Direct deployment
- Can enhance later if time permits

### Why CSV over Database?
- Data already in CSV format
- No migration needed
- Simpler deployment
- Easy to demo with real data

## 🐛 Known Limitations

- In-memory data processing (no persistence)
- No authentication (demo mode)
- Limited to 4 regions (US only)
- No real-time updates

## 📞 Support & Contact

For questions during the hackathon:
- **Slack**: #team-insurance-payment
- **Email**: team@example.com

---

**Built with ❤️ for HCL TechBee Hackathon 2025**

*Last Updated: December 12, 2025*
