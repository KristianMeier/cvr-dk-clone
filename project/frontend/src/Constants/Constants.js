// Auth
export const AUTH_LOCAL_STORAGE_KEY = 'userNamePassword'
export const LOG_OUT_LOCAL_STORAGE_VALUE = 'logget out'

// Theme
export const THEME_LOCAL_STORAGE_KEY = 'theme'
export const LIGHT_THEME = 'light-theme'
export const DARK_THEME = 'dark-theme'

// API Endpoints
export const API_ENDPOINT =
  process.env.REACT_APP_API_ENDPOINT || 'http://localhost:4000'

export const LAMBDA_ENDPOINT = process.env.REACT_APP_LAMBDA_ENDPOINT || {
  data: { title: 'Cvr.dk :)' },
}

const CLOUDFRONT_ENDPOINT = process.env.REACT_APP_CLOUDFRONT_ENDPOINT
const LOGO_PATH_EXTERNAL = `${CLOUDFRONT_ENDPOINT}/terraform.png`
const LOGO_PATH_FAILOVER = '/terraform_failover.jpeg'

export const LOGO_PATH = CLOUDFRONT_ENDPOINT
  ? LOGO_PATH_EXTERNAL
  : LOGO_PATH_FAILOVER

// Add Employees
export const EMPLOYEE_LOCAL_STORAGE_KEY = 'employees'
export const NO_EMPLOYEES_LOCAL_STORAGE_VALUE = '[]'
