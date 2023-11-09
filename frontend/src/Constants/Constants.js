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
export const LAMBDA_ENDPOINT_AWS = process.env.REACT_APP_LAMBDA_ENDPOINT
export const FALLBACK_DATA = {
  data: { title: 'Cvr.dk.' },
}
export const LAMBDA_DATA = LAMBDA_ENDPOINT_AWS || FALLBACK_DATA

// CloudFront
export const TERRAFORM_LOGO_CLOUDFRONT = `https://${process.env.REACT_APP_CLOUDFRONT_ENDPOINT}/terraform.png`
export const TERRAFORM_LOGO_FALLBACK = process.env.PUBLIC_URL + '/terraform.jpg'
export const TERRAFORM_LOGO =
  TERRAFORM_LOGO_CLOUDFRONT || TERRAFORM_LOGO_FALLBACK

// Add Employees
export const EMPLOYEE_LOCAL_STORAGE_KEY = 'employees'
export const NO_EMPLOYEES_LOCAL_STORAGE_VALUE = '[]'
