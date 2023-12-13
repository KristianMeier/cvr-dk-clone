const express = require('express')
const cors = require('cors')
const AWS = require('aws-sdk')
const config = require('./config')
const apiData = require('./data')

const app = express()
app.use(cors())
app.use(express.json())

const { port, region, accessKeyId, secretAccessKey, tableName } = config

AWS.config.update({ region, accessKeyId, secretAccessKey })
const dynamoDb = new AWS.DynamoDB.DocumentClient()

app.get('/', async (req, res) => {
  res.json(apiData)
  // const params = { TableName: tableName }

  // try {
  //   const data = await dynamoDb.scan(params).promise() // Use async/await instead of callbacks
  //   const responseData = data.Items.reduce((acc, item) => {
  //     acc[item.id] = item.data
  //     return acc
  //   }, {})
  //   res.json(responseData)
  // } catch (err) {
  //   console.error('Unable to fetch items. Error:', JSON.stringify(err, null, 2))
  //   res.status(500).json({ error: 'Failed to retrieve data.' })
  // }
})

app.listen(port, () => {
  console.log(`Server running on port ${port}...`)
})
