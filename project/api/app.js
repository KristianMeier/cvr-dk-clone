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

app.listen(PORT, () => {
  console.log(`listening...`)
})
