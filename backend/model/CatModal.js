const { query } = require("../database/connection");

const findAll = async () =>
  (await query('SELECT id AS "_id", id, route_name AS name FROM categories ORDER BY id')).rows;

module.exports = { findAll };
