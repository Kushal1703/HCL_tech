# 🏗️ Architecture Documentation

## System Architecture

### High-Level Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                         CLIENT LAYER                             │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          │
│  │   Desktop    │  │    Tablet    │  │    Mobile    │          │
│  │   Browser    │  │   Browser    │  │   Browser    │          │
│  └──────┬───────┘  └──────┬───────┘  └──────┬───────┘          │
└─────────┼──────────────────┼──────────────────┼─────────────────┘
          │                  │                  │
          └──────────────────┴──────────────────┘
                             │
                    HTTP/HTTPS (REST API)
                             │
┌─────────────────────────────▼─────────────────────────────────┐
│                   APPLICATION LAYER                            │
│  ┌──────────────────────────────────────────────────────────┐ │
│  │              Flask Web Server (Gunicorn)                  │ │
│  │  ┌────────────┐  ┌────────────┐  ┌─────────────────┐   │ │
│  │  │   Routes   │  │   Models   │  │   Utilities     │   │ │
│  │  │            │  │            │  │                 │   │ │
│  │  │ • /api/    │  │ • Late Fee │  │ • Data Loader   │   │ │
│  │  │   late-    │  │   Calculator│ │ • Date Parser   │   │ │
│  │  │   payments │  │ • Risk     │  │ • CSV Handler   │   │ │
│  │  │ • /api/    │  │   Classifier│ │                 │   │ │
│  │  │   regional-│  │            │  │                 │   │ │
│  │  │   stats    │  │            │  │                 │   │ │
│  │  └────────────┘  └────────────┘  └─────────────────┘   │ │
│  └──────────────────────────────────────────────────────────┘ │
└───────────────────────────┬───────────────────────────────────┘
                            │
                            │ File I/O
                            ▼
┌─────────────────────────────────────────────────────────────────┐
│                        DATA LAYER                                │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐            │
│  │ US Central  │  │  US East    │  │  US South   │            │
│  │ CSV Files   │  │ CSV Files   │  │ CSV Files   │  ...       │
│  │ (day0-2)    │  │ (day0-2)    │  │ (day0-2)    │            │
│  └─────────────┘  └─────────────┘  └─────────────┘            │
└─────────────────────────────────────────────────────────────────┘
```

## Component Architecture

### Frontend Components

```
┌─────────────────────────────────────────────────────────────┐
│                      index.html                              │
│  ┌────────────────────────────────────────────────────────┐ │
│  │  Navigation Bar                                         │ │
│  │  • App Title   • Current Date                          │ │
│  └────────────────────────────────────────────────────────┘ │
│  ┌────────────────────────────────────────────────────────┐ │
│  │  Regional Overview Cards (Grid)                         │ │
│  │  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐ │ │
│  │  │ Central  │ │  East    │ │  South   │ │  West    │ │ │
│  │  │ 156 Late │ │ 142 Late │ │ 189 Late │ │ 123 Late │ │ │
│  │  │ $45.2K   │ │ $38.9K   │ │ $52.1K   │ │ $35.8K   │ │ │
│  │  └──────────┘ └──────────┘ └──────────┘ └──────────┘ │ │
│  └────────────────────────────────────────────────────────┘ │
│  ┌────────────────────────────────────────────────────────┐ │
│  │  Filter Panel                                           │ │
│  │  [Region ▼]  [Risk Level ▼]  [Limit ▼]  [Apply]       │ │
│  └────────────────────────────────────────────────────────┘ │
│  ┌────────────────────────────────────────────────────────┐ │
│  │  Late Payments Table                                    │ │
│  │  Customer│Name│Policy│Region│Premium│Days│Fee│Risk│⚙  │ │
│  │  ─────────────────────────────────────────────────────│ │ │
│  │  1354    │Aaron│Term │Cent. │$5000  │183 │$500│High│👁│ │
│  │  697     │Adam │Whole│Cent. │$60K   │549 │$6K │High│👁│ │
│  │  ...                                                    │ │
│  └────────────────────────────────────────────────────────┘ │
│  ┌────────────────────────────────────────────────────────┐ │
│  │  Floating Action Button                          [🧮]  │ │
│  └────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────┘

Modals:
┌──────────────────────┐  ┌──────────────────────┐
│ Customer Details     │  │ Fee Calculator       │
│ • Personal Info      │  │ • Premium Input      │
│ • Policy List        │  │ • Days Late Input    │
│ • Payment History    │  │ • Breakdown Result   │
└──────────────────────┘  └──────────────────────┘
```

### Backend API Structure

```
backend/
├── app.py (Main Flask Application)
│   ├── Routes:
│   │   ├── GET  /                      → API Info
│   │   ├── GET  /api/late-payments     → List late payments
│   │   ├── POST /api/calculate-fee     → Calculate fee
│   │   ├── GET  /api/regional-stats    → Regional analytics
│   │   ├── GET  /api/customer/<id>     → Customer details
│   │   └── GET  /api/high-risk         → High-risk list
│   │
│   └── Middleware:
│       ├── CORS (Cross-Origin)
│       ├── JSON Parser
│       └── Error Handler
│
├── models/
│   └── late_fee_calculator.py
│       ├── calculate_days_late()       → Date difference
│       ├── calculate_late_fee()        → Fee computation
│       ├── get_fee_breakdown()         → Detailed breakdown
│       └── get_risk_level()            → Risk classification
│
├── utils/
│   └── data_loader.py
│       ├── load_region_data()          → Load single region
│       ├── load_all_regions()          → Load all regions
│       ├── get_data_summary()          → Statistics
│       └── search_customer()           → Customer search
│
└── config.py
    └── Configuration settings
```

## Data Flow Diagrams

### Flow 1: Loading Late Payments

```
User                Frontend              Backend              Data Layer
 │                     │                     │                     │
 │   Open Dashboard    │                     │                     │
 │────────────────────>│                     │                     │
 │                     │  GET /api/          │                     │
 │                     │  late-payments      │                     │
 │                     │────────────────────>│                     │
 │                     │                     │  Load CSV Files     │
 │                     │                     │────────────────────>│
 │                     │                     │  Return DataFrames  │
 │                     │                     │<────────────────────│
 │                     │                     │                     │
 │                     │                     │ Calculate Days Late │
 │                     │                     │ Calculate Fees      │
 │                     │                     │ Classify Risk       │
 │                     │                     │                     │
 │                     │  JSON Response      │                     │
 │                     │<────────────────────│                     │
 │  Display Table      │                     │                     │
 │<────────────────────│                     │                     │
```

### Flow 2: Calculate Late Fee

```
User                Frontend              Backend
 │                     │                     │
 │ Enter Premium &     │                     │
 │ Days Late           │                     │
 │────────────────────>│                     │
 │                     │  POST /api/         │
 │                     │  calculate-fee      │
 │                     │  {premium, days}    │
 │                     │────────────────────>│
 │                     │                     │
 │                     │                     │ Apply Formula:
 │                     │                     │ • Base: 2%
 │                     │                     │ • Progressive: 0.5%/mo
 │                     │                     │ • Cap: 10%
 │                     │                     │
 │                     │  JSON Response      │
 │                     │  {fee, breakdown}   │
 │                     │<────────────────────│
 │ Display Result      │                     │
 │<────────────────────│                     │
```

### Flow 3: Regional Statistics

```
User                Frontend              Backend              Data Layer
 │                     │                     │                     │
 │ View Dashboard      │                     │                     │
 │────────────────────>│                     │                     │
 │                     │  GET /api/          │                     │
 │                     │  regional-stats     │                     │
 │                     │────────────────────>│                     │
 │                     │                     │  Load All Regions   │
 │                     │                     │────────────────────>│
 │                     │                     │<────────────────────│
 │                     │                     │                     │
 │                     │                     │ For Each Region:    │
 │                     │                     │ • Count Late        │
 │                     │                     │ • Sum Fees          │
 │                     │                     │ • Avg Delay         │
 │                     │                     │                     │
 │                     │  Stats by Region    │                     │
 │                     │<────────────────────│                     │
 │ Update Cards        │                     │                     │
 │<────────────────────│                     │                     │
```

## Technology Stack Details

### Frontend Stack
```
┌─────────────────────────────────────┐
│           HTML5                      │
│  Semantic markup, accessibility     │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│      Bootstrap 5.3                   │
│  Grid system, components, utilities  │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│     Vanilla JavaScript               │
│  ES6+, async/await, fetch API        │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│      Bootstrap Icons                 │
│  Vector icons, scalable              │
└─────────────────────────────────────┘
```

### Backend Stack
```
┌─────────────────────────────────────┐
│         Python 3.11+                 │
│  Type hints, modern syntax           │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│          Flask 3.0                   │
│  Lightweight, RESTful, extensible    │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│         Pandas 2.1                   │
│  DataFrames, CSV handling, analytics │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│        Gunicorn 21.2                 │
│  Production WSGI server              │
└─────────────────────────────────────┘
```

## Late Fee Calculation Algorithm

```python
def calculate_late_fee(premium_amount, days_late):
    """
    Formula Visualization:
    
    Base Fee (2%)
    ├── Premium × 0.02 = Base
    │
    Progressive Penalty (0.5% per month)
    ├── Days Late ÷ 30 = Months
    ├── Months × 0.005 × Premium = Penalty
    │
    Total (Capped at 10%)
    ├── Base + Penalty = Total
    └── min(Total, Premium × 0.10) = Final Fee
    
    Example: $5,000 premium, 90 days late
    ├── Base: $5,000 × 0.02 = $100
    ├── Penalty: (90/30) × 0.005 × $5,000 = $75
    ├── Total: $100 + $75 = $175
    └── Cap: min($175, $500) = $175 ✓
    """
```

## Deployment Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                         INTERNET                             │
└─────────────────┬───────────────────┬───────────────────────┘
                  │                   │
       ┌──────────▼─────────┐  ┌─────▼─────────────┐
       │  Vercel CDN        │  │  Render           │
       │  (Frontend)        │  │  (Backend API)    │
       │  • Global Edge     │  │  • US Oregon      │
       │  • HTTPS           │  │  • HTTPS          │
       │  • Auto-scaling    │  │  • Auto-scaling   │
       └────────────────────┘  └───────────────────┘
                  │                   │
                  └─────── API ───────┘
                        Requests
```

## Security Considerations

```
┌─────────────────────────────────────────────────────────────┐
│  SECURITY LAYER (For Production)                            │
│  ┌──────────────────────────────────────────────────────┐  │
│  │  Authentication                                       │  │
│  │  • JWT tokens                                        │  │
│  │  • Role-based access control (RBAC)                 │  │
│  └──────────────────────────────────────────────────────┘  │
│  ┌──────────────────────────────────────────────────────┐  │
│  │  Data Protection                                      │  │
│  │  • HTTPS only                                        │  │
│  │  • Encrypted customer data                          │  │
│  │  • Input validation                                  │  │
│  └──────────────────────────────────────────────────────┘  │
│  ┌──────────────────────────────────────────────────────┐  │
│  │  API Security                                         │  │
│  │  • Rate limiting                                     │  │
│  │  • CORS configuration                                │  │
│  │  • Request validation                                │  │
│  └──────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
```

## Scalability Roadmap

```
Phase 1: MVP (Current)
├── CSV files
├── In-memory processing
└── Single server

Phase 2: Production
├── PostgreSQL database
├── Redis caching
└── Load balancer

Phase 3: Scale
├── Microservices
├── Message queue (RabbitMQ)
└── Kubernetes cluster

Phase 4: Enterprise
├── Multi-region deployment
├── ML-based risk prediction
└── Real-time streaming
```

---

**Architecture designed for rapid MVP development with clear path to production scale.**
