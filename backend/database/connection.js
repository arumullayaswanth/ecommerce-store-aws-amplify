const { Pool } = require("pg");
require("dotenv/config");

// DB_CONNECTION example: postgresql://user:password@localhost:5432/ecommerce_shop
const pool = new Pool({ connectionString: process.env.DB_CONNECTION });

const query = (text, params) => pool.query(text, params);

const connect = () =>
    pool
        .query("SELECT 1")
        .then(() => console.log("connected to db"))
        .catch((err) => console.log("db connection error:", err.message));

module.exports = { pool, query, connect };
