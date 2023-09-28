const express = require('express')
const cors = require('cors')
require('dotenv').config()

const app = express()

app.use(cors())

const PORT = process.env.PORT || 4000

app.get('/', (req, res) => {
  res.json({
    rowOne: [
      { className: 'placeholder-col-3', title: 'Get help to CVR' },
      { className: 'placeholder-col-3', title: 'Creating company?' },
      { className: 'placeholder-col-3', title: 'Other Databases' },
    ],
    rowTwo: [
      { className: 'placeholder-col-2', title: 'Get help to CVR' },
      { className: 'placeholder-col-2', title: 'Other Help?' },
    ],
    rowThree: [{ className: 'placeholder-col-1', title: 'Boardmember?' }],
  })
})

app.listen(PORT, () => {
  console.log(`listening...`)
})
