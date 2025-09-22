#!/bin/bash

# Railway deployment script for backend
echo "🚀 Starting Railway deployment..."

# Install dependencies
echo "📦 Installing dependencies..."
npm ci

# Generate Prisma client
echo "🔧 Generating Prisma client..."
npx prisma generate

# Run database migrations
echo "🗄️ Running database migrations..."
npx prisma migrate deploy

# Seed the database (optional)
echo "🌱 Seeding database..."
npx prisma db seed

# Build the application
echo "🏗️ Building application..."
npm run build

echo "✅ Deployment preparation complete!"