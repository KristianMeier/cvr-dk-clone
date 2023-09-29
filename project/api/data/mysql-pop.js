const mysql = require('mysql')

const connection = mysql.createConnection({
  host: 'mydb-instance.czyfwg61zwur.eu-north-1.rds.amazonaws.com',
  user: 'admin',
  port: 3306,
  password: 'yourpassword',
  database: 'mydb-instance',
})

connection.connect()

connection.query('CREATE TABLE tableName (Title VARCHAR(512));', (error) => {
  if (error) throw error
  connection.query(
    "INSERT INTO tableName (Title) VALUES ('Cvr.dk');",
    (error) => {
      if (error) throw error
      connection.end()
    }
  )
})
