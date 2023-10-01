// Auth
export const AUTH_LOCAL_STORAGE_KEY = 'userNamePassword'
export const LOG_OUT_LOCAL_STORAGE_VALUE = 'logget out'

// Theme
export const THEME_LOCAL_STORAGE_KEY = 'theme'
export const LIGHT_THEME = 'light-theme'
export const DARK_THEME = 'dark-theme'

// Paths
export const LANDING_PAGE_PATH = '/'
export const MY_ACCOUNT_PATH = '/myaccount'
export const VIRKOPEDIA_PATH = '/virkopedia'
export const SIGN_IN_PAGE_PATH = '/signinpage'
export const NO_ACCESS_PATH = '/noaccess'
export const NO_ROUTE_PATH = '/:routeParams'
export const COMPANY_PATH = '/company/:routeParams'
export const USER_HINT_PATH = '/userhint'

// API Endpoints
export const API_ENDPOINT =
  process.env.REACT_APP_API_ENDPOINT || 'http://localhost:4000'

// Add Employees
export const EMPLOYEE_LOCAL_STORAGE_KEY = 'employees'
export const NO_EMPLOYEES_LOCAL_STORAGE_VALUE = '[]'
