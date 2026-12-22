const { query } = require("../database/connection");

// "_id" alias keeps the response shape the frontend already expects
const COLS = 'id AS "_id", name, email, password, date';

const findByEmail = async (email) => {
  const { rows } = await query(`SELECT ${COLS} FROM users WHERE email = $1`, [
    email,
  ]);
  return rows[0];
};

const create = async ({ name, email, password }) => {
  const { rows } = await query(
    `INSERT INTO users (name, email, password) VALUES ($1, $2, $3) RETURNING ${COLS}`,
    [name, email, password]
  );
  return rows[0];
};

module.exports = { findByEmail, create };
