# 🚀 Deployment Guide

## Quick Deploy Options

### Option 1: Render (Recommended for Backend)

1. **Create Render Account**: https://render.com

2. **Deploy Backend**:
   ```bash
   # Push code to GitHub first
   git init
   git add .
   git commit -m "Initial commit"
   git remote add origin YOUR_GITHUB_REPO
   git push -u origin main
   ```

3. **On Render Dashboard**:
   - Click "New +" → "Web Service"
   - Connect your GitHub repository
   - Select branch: `main`
   - Root Directory: `backend`
   - Build Command: `pip install -r requirements.txt`
   - Start Command: `gunicorn app:app`
   - Choose Free plan
   - Click "Create Web Service"

4. **Note your API URL**: `https://your-service.onrender.com`

### Option 2: Vercel (For Frontend)

1. **Install Vercel CLI**:
   ```bash
   npm install -g vercel
   ```

2. **Deploy Frontend**:
   ```bash
   cd frontend
   vercel --prod
   ```

3. **Update API URL**:
   - Edit `frontend/js/api.js`
   - Change `API_BASE_URL` to your Render backend URL

### Option 3: Railway (Alternative)

1. **Install Railway CLI**:
   ```bash
   npm install -g @railway/cli
   ```

2. **Deploy**:
   ```bash
   railway login
   railway init
   railway up
   ```

## Local Testing

### Backend
```bash
cd backend
pip install -r requirements.txt
python app.py
# Visit: http://localhost:5000
```

### Frontend
```bash
cd frontend
python3 -m http.server 8000
# Visit: http://localhost:8000
```

## Environment Variables

For production, set these on your hosting platform:

```
FLASK_ENV=production
PORT=5000
DEBUG=False
```

## Troubleshooting

### CORS Errors
- Ensure `flask-cors` is installed
- Check API URL in `frontend/js/api.js`

### Data Not Loading
- Verify CSV files are in correct location
- Check file paths in `backend/utils/data_loader.py`

### Port Issues
- Backend default: 5000
- Frontend default: 8000
- Change ports using environment variables

## Post-Deployment Checklist

- [ ] API health check working: `/`
- [ ] Regional stats loading: `/api/regional-stats`
- [ ] Late payments displayed correctly
- [ ] Customer search functional
- [ ] Export CSV working
- [ ] Calculator modal working
- [ ] Responsive on mobile

## Update README

After deployment, update these sections in README.md:

```markdown
## 🔗 Deployment Links

- **Live Demo**: https://your-app.vercel.app
- **API Endpoint**: https://your-api.render.com
- **GitHub Repository**: https://github.com/your-team/hcl-insurance
```

---

**Need Help?** Check the logs on your hosting platform's dashboard.
