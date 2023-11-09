// Auth
export const AUTH_LOCAL_STORAGE_KEY = 'userNamePassword'
export const LOG_OUT_LOCAL_STORAGE_VALUE = 'logget out'

// Theme
export const THEME_LOCAL_STORAGE_KEY = 'theme'
export const LIGHT_THEME = 'light-theme'
export const DARK_THEME = 'dark-theme'

// API Endpoints
export const DEFAULT_API_ENDPOINT =
  process.env.REACT_APP_DEFAULT_API_ENDPOINT || 'http://localhost:4000'

// Lambda
export const AWS_LAMBDA_ENDPOINT = process.env.REACT_APP_LAMBDA_ENDPOINT
export const DEFAULT_LAMBDA_RESPONSE = {
  data: { title: 'Cvr.dk.' },
}
export const LAMBDA_ENDPOINT_DATA =
  AWS_LAMBDA_ENDPOINT || DEFAULT_LAMBDA_RESPONSE

// CloudFront
export const CLOUDFRONT_TERRAFORM_LOGO_URL_URL = `https://${process.env.REACT_APP_CLOUDFRONT_ENDPOINT}/terraform.png`
export const FALLBACK_TERRAFORM_LOGO_URL_URL =
  process.env.PUBLIC_URL + '/terraform.jpg'
export const TERRAFORM_LOGO_URL =
  CLOUDFRONT_TERRAFORM_LOGO_URL_URL || FALLBACK_TERRAFORM_LOGO_URL_URL

// Add Employees
export const EMPLOYEE_LOCAL_STORAGE_KEY = 'employees'
export const NO_EMPLOYEES_LOCAL_STORAGE_VALUE = '[]'
