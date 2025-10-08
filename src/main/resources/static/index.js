// This file is used by Vercel to detect that this is a static site
// It's not actually used in the application

console.log('Agastya Hospital Frontend');

// Load environment variables from Vercel
if (typeof window !== 'undefined') {
  window.API_URL = process.env.API_URL || '';
  console.log('API URL:', window.API_URL || 'Not set - using relative paths');
}