const express = require('express')
const bodyParser = require('body-parser')
const { exec } = require('child_process')
const config = require('./config')

const app = express()

const { port, webHookSecret } = config

app.use(bodyParser.json())

app.post('/webhook', (req, res) => {
  if (req.query.webHookSecret !== webHookSecret) {
    return res.status(403).send('Forbidden')
  }

  if (req.headers['x-github-event'] === 'push') {
    console.log('Push event received')

    const updateScript = `
      cd /home/ec2-user/repo &&
      export GIT_TOKEN=$(aws ssm get-parameter --name "github_token" --query "Parameter.Value" --output text) &&
      git pull https://${GIT_TOKEN}@github.com/KristianMeier/cvr-dk-clone.git &&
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
  console.log(`Webhook listener running on PORT ${port}`)
})
