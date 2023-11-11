const AWS = require('aws-sdk')
const config = require('./config.js')

const dynamoDb = new AWS.DynamoDB.DocumentClient()

const { region, accessKeyId, secretAccessKey, tableName } = config

AWS.config.update({
  region: region,
  accessKeyId: accessKeyId,
  secretAccessKey: secretAccessKey,
})

const items = require('./data.js')

for (let key in items) {
  const params = {
    TableName: tableName,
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
