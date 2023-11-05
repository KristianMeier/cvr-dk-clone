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

// Lambda
export const LAMBDA_ENDPOINT = process.env.REACT_APP_LAMBDA_ENDPOINT

// CloudFront
export const CLOUDFRONT_ENDPOINT = `${process.env.REACT_APP_CLOUDFRONT_ENDPOINT}/`
export const TERRAFORM_LOGO = `https://${CLOUDFRONT_ENDPOINT}/terraform.png`

// Add Employees
export const EMPLOYEE_LOCAL_STORAGE_KEY = 'employees'
export const NO_EMPLOYEES_LOCAL_STORAGE_VALUE = '[]'
