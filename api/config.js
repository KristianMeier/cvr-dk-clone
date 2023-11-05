require('dotenv').config()

module.exports = {
  PORT: process.env.PORT || 4000,
  region: process.env.AWS_REGION || 'eu-north-1',
  accessKeyId: process.env.AWS_ACCESS_KEY,
  secretAccessKey: process.env.AWS_SECRET_KEY,
  tableName: process.env.AWS_TABLE_NAME || 'cvr_table',
}
