# Railway Deployment Guide

## 🚀 Deployment Steps

### 1. Create Railway Account & Project
1. Go to [railway.app](https://railway.app)
2. Sign up/login with GitHub
3. Create a new project
4. Connect your GitHub repository: `https://github.com/YASIRZAHID/INVESTMENTOPPURTUNITY`

### 2. Add PostgreSQL Database
1. In your Railway project, click "New Service"
2. Select "Database" → "PostgreSQL"
3. Railway will automatically create a PostgreSQL instance
4. Note the connection details (will be available as environment variables)

### 3. Deploy Backend Service
1. Click "New Service" → "GitHub Repo"
2. Select your repository
3. Choose the **root directory**: `apps/backend`
4. Railway will automatically detect it's a Node.js app
5. Add environment variables:
   - `DATABASE_URL`: (auto-provided by PostgreSQL service)
   - `NODE_ENV`: `production`
   - `PORT`: `3001` (Railway will override this)

### 4. Deploy Frontend Service
1. Click "New Service" → "GitHub Repo"
2. Select your repository
3. Choose the **root directory**: `apps/frontend`
4. Add environment variables:
   - `NEXT_PUBLIC_API_URL`: `https://your-backend-url.railway.app`

### 5. Configure Service Dependencies
1. In the frontend service settings, add the backend service as a dependency
2. This ensures the backend starts before the frontend

## 🔧 Environment Variables

### Backend Service
```
DATABASE_URL=postgresql://user:password@host:port/database
NODE_ENV=production
PORT=3001
```

### Frontend Service
```
NEXT_PUBLIC_API_URL=https://your-backend-service.railway.app
NODE_ENV=production
```

## 📋 Health Check Endpoints

- **Backend**: `https://your-backend.railway.app/health`
- **Frontend**: `https://your-frontend.railway.app/`

## 🗄️ Database Migration

The backend will automatically run Prisma migrations on deployment:
- `npx prisma migrate deploy` (production migrations)
- `npx prisma generate` (generate Prisma client)
- `npx prisma db seed` (seed initial data)

## 🔍 Troubleshooting

### Common Issues:
1. **Database Connection**: Ensure PostgreSQL service is running before backend
2. **CORS Issues**: Backend CORS is configured for localhost, may need Railway URLs
3. **Environment Variables**: Double-check all required variables are set
4. **Build Failures**: Check Railway build logs for dependency issues

### Useful Commands:
```bash
# Check service logs
railway logs

# Connect to database
railway connect

# View environment variables
railway variables
```

## 🎯 Final URLs

After deployment, you'll have:
- **Frontend**: `https://your-frontend.railway.app`
- **Backend API**: `https://your-backend.railway.app`
- **Health Check**: `https://your-backend.railway.app/health`

## 📝 Notes

- Railway automatically handles SSL certificates
- Services are automatically restarted on failure
- Database backups are handled by Railway
- Custom domains can be added in Railway settings