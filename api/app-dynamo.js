const express = require('express')
const cors = require('cors')
const AWS = require('aws-sdk')
const config = require('./config')

const app = express()
app.use(cors())

const { PORT, region, accessKeyId, secretAccessKey, tableName } = config

AWS.config.update({
  region,
  accessKeyId,
  secretAccessKey,
})

const dynamoDb = new AWS.DynamoDB.DocumentClient()

app.get('/', (req, res) => {
  const params = {
    TableName: tableName,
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
