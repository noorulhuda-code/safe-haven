// db.js
const mysql = require("mysql2/promise");
require("dotenv").config();

// Create a MySQL connection pool
const pool = mysql.createPool({
  host: process.env.DB_HOST || "localhost",       // MySQL host
  user: process.env.DB_USER || "root",            // MySQL username
  password: process.env.DB_PASSWORD || "Safehaven",        // MySQL password
  database: process.env.DB_NAME || "safehaven",   // Database name
  waitForConnections: true,
  connectionLimit: 10,   // Maximum simultaneous connections
  queueLimit: 0           // Unlimited queue
});

// Optional: helper function for queries
pool.queryAsync = async (sql, params) => {
  const [results] = await pool.query(sql, params);
  return results;
};

module.exports = pool;
