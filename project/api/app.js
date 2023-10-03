const express = require('express')
const cors = require('cors')
const config = require('./config')

const apiData = require('./apiData.js')
const { PORT } = config

const app = express()

app.use(cors())

app.get('/', (req, res) => {
  res.json(apiData)
})

app.get('/title', async (req, res) => {
  try {
    const response = await axios.get(
      'https://a7gs6oafz5.execute-api.eu-north-1.amazonaws.com/test'
    )
    res.json(response.data)
  } catch (error) {
    res.status(500).json({ message: 'Failed to fetch data from external API' })
  }
})

// Middleware for handling 404 - Not Found
app.use((req, res, next) => {
  const err = new Error('Not Found')
  err.status = 404
  next(err)
})

// Error-handling middleware
app.use((err, req, res, next) => {
  // Set HTTP status code. If the error doesn't have a status, default to 500 - Internal Server Error.
  res.status(err.status || 500)
  res.json({
    error: {
      message: err.message,
    },
  })
})

app.listen(PORT, () => {
  console.log(`listening...`)
})
