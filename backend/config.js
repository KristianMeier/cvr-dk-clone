require('dotenv').config()

module.exports = {
  port: process.env.PORT,
  region: process.env.AWS_REGION,
  accessKeyId: process.env.AWS_ACCESS_KEY,
  secretAccessKey: process.env.AWS_SECRET_KEY,
  tableName: process.env.AWS_TABLE_NAME,
}
