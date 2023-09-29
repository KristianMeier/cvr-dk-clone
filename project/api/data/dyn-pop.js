const AWS = require('aws-sdk')

AWS.config.update({
  region: 'eu-north-1', // For example: 'us-west-2'
  accessKeyId: process.env.AWS_ACCESS_KEY,
  secretAccessKey: process.env.AWS_SECRET_KEY,
})

const dynamoDb = new AWS.DynamoDB.DocumentClient()

const apiData = require('./apiData.js')

const items = apiData

for (let key in items) {
  const params = {
    TableName: 'cvr_table',
    Item: {
      id: key,
      data: items[key],
    },
  }

  dynamoDb.put(params, (err, data) => {
    if (err) {
      console.error('Unable to add item. Error:', JSON.stringify(err, null, 2))
    } else {
      console.log('Added item:', JSON.stringify(data, null, 2))
    }
  })
}
