import { useState, useEffect } from 'react'
import axios from 'axios'
import { API_ENDPOINT } from '../Constants/Constants'

export const useFetchTwo = () => {
  const [apiData, setApiData] = useState(null)
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState(null)

  useEffect(() => {
    const fetchData = async () => {
      try {
        const response = await axios.get(API_ENDPOINT)
        setApiData(response.data)
        setError(null)
      } catch (err) {
        setError({
          ...err,
          message: err?.message
            ? err?.message
            : 'An unexpected error occurred!',
        })
      } finally {
        setLoading(false)
      }
    }

    fetchData()
  }, [])

  return { apiData, loading, error }
}
