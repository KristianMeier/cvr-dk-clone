const express = require('express')
const bodyParser = require('body-parser')
const { exec } = require('child_process')

const app = express()
const port = 3000

app.use(bodyParser.json())

const secret = 'YOUR_SECRET_TOKEN' // Replace with your secret token

app.post('/webhook', (req, res) => {
  if (req.query.secret !== secret) {
    return res.status(403).send('Forbidden')
  }

  if (req.headers['x-github-event'] === 'push') {
    console.log('Push event received')

    // Inline script to pull the latest code and restart the application
    const updateScript = `
            cd /path/to/your/repository &&
            git pull &&
            ENV=prod docker-compose up --build
        `

    exec(updateScript, (err, stdout, stderr) => {
      if (err) {
        console.error(err)
        return res.status(500).send('Internal Server Error')
      }
      console.log(stdout)
      return res.status(200).send('OK')
    })
  } else {
    console.log('Not a push event')
    res.status(200).send('OK')
  }
})

app.listen(port, () => {
  console.log(`Webhook listener running on port ${port}`)
})
