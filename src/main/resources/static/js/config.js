/**
 * Configuration file for the Agastya Hospital frontend
 */

const config = {
  // API URL - will be overridden by environment variable in production
  apiUrl: window.API_URL || ''
};

// If no API URL is set, use relative paths (for development)
if (!config.apiUrl) {
  console.log('No API_URL environment variable found, using relative paths');
}

// Export the configuration
window.appConfig = config;