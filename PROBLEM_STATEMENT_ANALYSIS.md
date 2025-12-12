# 📋 Problem Statement Analysis - HCL TechBee Hackathon

## ✅ CORRECTED SOLUTION - Based on Actual Requirements

### 🎯 Problem Statement Summary

From the Excel file `UseCase - Late_Fees_Calculation_Formula.xlsx` and problem images:

**Business Problem:**
Insurance companies need to calculate late payment fees for premium payments across 4 US regions (Central, East, West, South) with **region-specific** penalty rates.

### 📊 Late Fee Formula - ACTUAL REQUIREMENTS

**Formula: `Late_Fee = Premium_Amount × Rate_Per_Month × Months_Late`**

#### Regional Rates (Per Month):
```
Central:  0.5%   per month (0.005)
East:     0.625% per month (0.00625) 
West:     0.792% per month (0.00792)
South:    0.25%  per month (0.0025)
```

#### Key Characteristics:
- ✅ **NO base fee**
- ✅ **NO maximum cap**
- ✅ **Simple progressive** penalty based on months late
- ✅ **Region-specific** rates

### 📝 Example Calculations (from Excel)

#### Example 1: Aaron Dillon (US Central)
```
Premium Amount:    $60,000
Duration:          5 months late
Region:            Central (0.5% per month)

Calculation:
  Percentage = 0.005 × 5 = 0.025 (2.5%)
  Late Fee   = $60,000 × 0.025 = $1,500
  Total Due  = $60,000 + $1,500 = $61,500 ✅
```

#### Example 2: Adam G Sawyer (US Central)
```
Premium Amount:    $5,000
Duration:          6 months late
Region:            Central (0.5% per month)

Calculation:
  Percentage = 0.005 × 6 = 0.030 (3.0%)
  Late Fee   = $5,000 × 0.030 = $150
  Total Due  = $5,000 + $150 = $5,150 ✅
```

#### Example 3: Regional Comparison
```
Same scenario: $10,000 premium, 3 months (90 days) late

Central:  $10,000 × 0.005 × 3 = $150.00
East:     $10,000 × 0.00625 × 3 = $187.50
West:     $10,000 × 0.00792 × 3 = $237.60
South:    $10,000 × 0.0025 × 3 = $75.00
```

### 🔧 What Was Corrected

#### ❌ INITIAL (INCORRECT) Implementation:
```python
Base Fee:      2% of premium
Progressive:   +0.5% per month
Maximum Cap:   10% of premium
```

#### ✅ CORRECTED Implementation:
```python
Regional Rates:
  - Central: 0.5% per month
  - East:    0.625% per month
  - West:    0.792% per month
  - South:   0.25% per month

Formula:
  Late_Fee = Premium × Regional_Rate × Months_Late

No base fee, No cap!
```

### 📂 Data Structure

#### CSV Files Structure:
```
HCL_tech/
├── Insurance_details_US_Central_day/
│   ├── Insurance_details_US_Central_day0.csv
│   ├── Insurance_details_US_Central_day1.csv
│   └── Insurance_details_US_Central_day2.csv
├── Insurance_details_US_East_day/
├── Insurance_details_US_South_day/
└── Insurance_details_US_West_day/
```

#### Key Columns in CSV:
- Customer ID
- Customer Name
- Policy_Id
- Policy_Name
- Premium_Amt ← **Used for calculation**
- Policy_Term (Quarterly, Half Yearly, etc.)
- Next_Premium_Dt ← **Expected payment date**
- Actual_Premium_Paid_Dt ← **Actual payment date**
- Region ← **Determines rate**

### 🎯 Solution Requirements

#### Must-Have Features:
1. ✅ Calculate days late between expected and actual payment dates
2. ✅ Convert days to months (÷ 30)
3. ✅ Apply region-specific rate
4. ✅ Display late fee breakdown
5. ✅ Show regional analytics
6. ✅ Filter by region and risk level
7. ✅ Export reports

#### Dashboard Requirements:
1. ✅ Display 4 regional cards with statistics
2. ✅ List all late payments with calculated fees
3. ✅ Allow filtering by region and risk level
4. ✅ Show customer details on click
5. ✅ Provide late fee calculator with region selection
6. ✅ Enable CSV export

### 🧪 Test Cases

#### Test 1: Exact Match with Excel Examples
```
✅ Aaron Dillon:  $60,000 × 0.005 × 5 = $1,500
✅ Adam Sawyer:   $5,000 × 0.005 × 6 = $150
✅ Albert Frost:  $5,000 × 0.005 × 5 = $125
```

#### Test 2: Regional Differences
```
✅ Central (0.5%):  Lower fees
✅ East (0.625%):   Medium fees
✅ West (0.792%):   Highest fees
✅ South (0.25%):   Lowest fees
```

#### Test 3: Edge Cases
```
✅ 0 days late:     $0 fee
✅ 1 day late:      Fraction of month calculation
✅ 365 days late:   12.17 months calculation
```

### 📊 Updated Files

#### Backend Changes:
1. **`backend/models/late_fee_calculator.py`**
   - Removed base fee and cap logic
   - Added regional rate dictionary
   - Updated calculation to: `Premium × Rate × Months`
   - Added region parameter to all methods

2. **`backend/app.py`**
   - Updated all endpoints to pass region parameter
   - Modified `/api/calculate-fee` to accept region in request
   - Updated `/api/regional-stats` to use region-specific rates

3. **`backend/config.py`**
   - Replaced old constants with regional rates dictionary

#### Frontend Changes:
1. **`frontend/index.html`**
   - Added region selector in calculator modal
   - Updated result display to show regional rate info

2. **`frontend/js/api.js`**
   - Added region parameter to `calculateFee()` method

3. **`frontend/js/app.js`**
   - Updated calculator to send region with API call
   - Modified result display to show breakdown

### 🎯 Use Case: Late Fee Calculation System

#### Business Value:
- **Consistency**: Standardized fee calculation across all regions
- **Transparency**: Clear formula visible to customers
- **Regional Compliance**: Different rates for different markets
- **Automation**: Eliminates manual calculation errors
- **Analytics**: Regional performance tracking

#### User Workflow:
1. Collection manager opens dashboard
2. Views regional overview cards showing late payment counts
3. Filters by region (e.g., "Central") and risk level ("High")
4. Reviews list of late payments with calculated fees
5. Clicks customer to see full payment history
6. Uses calculator to estimate fees for specific scenarios
7. Exports data to CSV for further analysis

### 📈 Business Rules Implemented

#### Risk Classification:
- **Low Risk**:    0-30 days late (Green)
- **Medium Risk**: 31-90 days late (Yellow)
- **High Risk**:   90+ days late (Red)

#### Payment Terms:
- Quarterly: Every 3 months
- Half Yearly: Every 6 months
- Annual: Every 12 months

#### Regional Base Rates (from Excel):
- Central: 6% annually → 0.5% monthly
- East: 7.5% annually → 0.625% monthly
- West: 9.5% annually → 0.792% monthly
- South: 3% annually → 0.25% monthly

### ✅ Verification Checklist

- [x] Formula matches Excel calculations exactly
- [x] Regional rates correctly implemented
- [x] All 4 regions supported
- [x] Date parsing works for CSV format
- [x] Late fee calculator includes region selection
- [x] API endpoints updated with region parameter
- [x] Frontend displays region-specific information
- [x] Test cases pass with Excel examples
- [x] Documentation updated

### 🚀 Ready for Demo

The solution now correctly implements the **actual business requirements** from the problem statement:

1. ✅ Region-specific late fee rates
2. ✅ Simple progressive penalty (no base, no cap)
3. ✅ Accurate calculations matching Excel examples
4. ✅ Complete dashboard with all features
5. ✅ Tested and verified

---

**The corrected solution is production-ready and matches the actual hackathon requirements!** 🎉
