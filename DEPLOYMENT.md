# Deployment Guide for Agastya Hospital System

This guide provides instructions for deploying the Agastya Hospital System with the backend on Railway or Render and the frontend on Vercel.

## Backend Deployment (Railway)

### Prerequisites

1. A Railway account (https://railway.app/)
2. Git installed on your local machine

### Steps

1. **Push your code to GitHub**
   - Create a new GitHub repository
   - Push your code to the repository

2. **Deploy to Railway**
   - Log in to Railway
   - Click "New Project" > "Deploy from GitHub repo"
   - Select your repository
   - Railway will automatically detect the Dockerfile and deploy your application

3. **Configure Environment Variables**
   - In Railway dashboard, go to your project
   - Click on "Variables"
   - Add the following variables:
     - `PORT`: 8080
     - `ADMIN_USERNAME`: your-admin-username
     - `ADMIN_PASSWORD`: your-secure-password
     - `HOSPITAL_ADMIN_USERNAME`: your-hospital-admin-username
     - `HOSPITAL_ADMIN_PASSWORD`: your-secure-password
     - For MySQL (optional):
       - `SPRING_DATASOURCE_URL`: jdbc:mysql://your-mysql-host:3306/hospital_db
       - `SPRING_DATASOURCE_USERNAME`: your_username
       - `SPRING_DATASOURCE_PASSWORD`: your_password
       - `SPRING_JPA_HIBERNATE_DDL_AUTO`: update
     - `CORS_ALLOWED_ORIGINS`: https://your-frontend-domain.vercel.app

4. **Get Your Backend URL**
   - Once deployed, Railway will provide you with a URL for your application
   - Note this URL as you'll need it for the frontend configuration

## Frontend Deployment (Vercel)

### Prerequisites

1. A Vercel account (https://vercel.com/)
2. The static frontend files (from `src/main/resources/static`)

### Steps

1. **Prepare Frontend Files**
   - Copy the entire `static` directory to a new location
   - This will be your frontend project

2. **Deploy to Vercel**
   - Log in to Vercel
   - Click "New Project"
   - Import your frontend repository or upload the files directly
   - In the build settings, ensure:
     - Framework Preset: Other
     - Build Command: (leave empty)
     - Output Directory: (leave empty)

3. **Configure Environment Variables**
   - In Vercel dashboard, go to your project
   - Click on "Settings" > "Environment Variables"
   - Add the following variable:
     - `API_URL`: https://your-railway-app-url.railway.app (the URL from step 4 of backend deployment)

4. **Deploy**
   - Click "Deploy"
   - Vercel will build and deploy your frontend

## Testing the Deployment

1. Visit your Vercel URL to access the frontend
2. Test the appointment booking functionality
3. Test the admin login and dashboard

## Troubleshooting

### CORS Issues

If you encounter CORS issues:

1. Ensure the `CORS_ALLOWED_ORIGINS` environment variable on Railway is set correctly to your Vercel domain
2. Verify that the `WebConfig.java` file is properly configured

### API Connection Issues

If the frontend cannot connect to the backend:

1. Check that the `API_URL` environment variable in Vercel is set correctly
2. Ensure the Railway app is running
3. Test the API endpoints directly using a tool like Postman

## Backend Deployment (Render)

### Prerequisites

1. A Render account (https://render.com/)
2. Git installed on your local machine

### Steps

1. **Push your code to GitHub**
   - Create a new GitHub repository
   - Push your code to the repository

2. **Deploy to Render**
   - Log in to Render
   - Click "New" > "Blueprint"
   - Connect your GitHub repository
   - Render will automatically detect the render.yaml file and configure your services
   - Alternatively, you can deploy individual services:
     - For backend: Select "Web Service" and choose "Docker"
     - For frontend: Select "Static Site"

3. **Configure Environment Variables**
   - In Render dashboard, go to your web service
   - Click on "Environment"
   - Add the following variables:
     - `PORT`: 8080
     - `ADMIN_USERNAME`: your-admin-username
     - `ADMIN_PASSWORD`: your-secure-password
     - `HOSPITAL_ADMIN_USERNAME`: your-hospital-admin-username
     - `HOSPITAL_ADMIN_PASSWORD`: your-secure-password
     - For MySQL (optional):
       - `SPRING_DATASOURCE_URL`: jdbc:mysql://your-mysql-host:3306/hospital_db
       - `SPRING_DATASOURCE_USERNAME`: your_username
       - `SPRING_DATASOURCE_PASSWORD`: your_password
       - `SPRING_JPA_HIBERNATE_DDL_AUTO`: update
     - `CORS_ALLOWED_ORIGINS`: https://your-frontend-domain.onrender.com

4. **Get Your Backend URL**
   - Once deployed, Render will provide you with a URL for your application
   - Note this URL as you'll need it for the frontend configuration

## Frontend Deployment (Render)

### Prerequisites

1. A Render account (https://render.com/)
2. The static frontend files (from `src/main/resources/static`)

### Steps

1. **Prepare Frontend Files**
   - The render.yaml file already configures the frontend deployment
   - Alternatively, you can manually deploy:
     - Log in to Render
     - Click "New" > "Static Site"
     - Connect your GitHub repository
     - Set the publish directory to `src/main/resources/static`

2. **Configure Environment Variables**
   - In Render dashboard, go to your static site
   - Click on "Environment"
   - Add the following variable:
     - `API_URL`: https://your-backend-url.onrender.com (the URL from step 4 of backend deployment)

3. **Deploy**
   - Click "Create Static Site"
   - Render will build and deploy your frontend

## Maintenance

- Both Railway/Render and Vercel provide easy ways to update your deployment
- Simply push changes to your GitHub repository, and the platforms can automatically redeploy