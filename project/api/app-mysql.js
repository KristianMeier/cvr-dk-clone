const express = require('express')
const cors = require('cors')
const mysql = require('mysql')
require('dotenv').config()

const app = express()
app.use(cors())

const PORT = process.env.PORT || 4000

const host = process.env.HOST
const user = process.env.USER
const password = process.env.PASSWORD
const database = process.env.DATABASE

const connection = mysql.createConnection({
  host: host,
  user: user,
  password: password,
  database: database,
})

app.get('/', (req, res) => {
  connection.query('SELECT * FROM tableName', (error, results) => {
    if (error) {
      res.status(500).json({ error: 'Failed to fetch data from database' })
    } else {
      res.json(results)
    }
  })
})

app.listen(PORT, () => {
  console.log(`listening on ${PORT}...`)
})
