require('dotenv').config()

module.exports = {
  port: process.env.PORT,
  webhookSecret: process.env.WEBHOOK_SECRET,
}
