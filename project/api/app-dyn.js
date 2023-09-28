const express = require('express')
const cors = require('cors')
const AWS = require('aws-sdk')
require('dotenv').config()

const app = express()
app.use(cors())

const PORT = process.env.PORT || 4000

// Configure AWS SDK
AWS.config.update({
  region: 'eu-north-1', // E.g., 'us-west-2'
  accessKeyId: process.env.AWS_ACCESS_KEY,
  secretAccessKey: process.env.AWS_SECRET_KEY,
})

const dynamoDb = new AWS.DynamoDB.DocumentClient()

app.get('/', (req, res) => {
  const params = {
    TableName: 'cvr_table',
  }

  dynamoDb.scan(params, (err, data) => {
    if (err) {
      console.error(
        'Unable to fetch items. Error:',
        JSON.stringify(err, null, 2)
      )
      res.status(500).json({ error: 'Failed to retrieve data.' })
    } else {
      const responseData = data.Items.reduce((acc, item) => {
        acc[item.id] = item.data
        return acc
      }, {})
      res.json(responseData)
    }
  })
})

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}...`)
})
