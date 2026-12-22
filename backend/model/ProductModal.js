const { query } = require("../database/connection");

const SELECT = `
  SELECT c.id AS "_id", c.id, c.title, c.route_name AS "routeName",
    COALESCE(
      json_agg(
        json_build_object(
          '_id', p.id, 'product_id', p.id, 'name', p.name,
          'imageUrl', p.image_url, 'price', p.price::text
        ) ORDER BY p.id
      ) FILTER (WHERE p.id IS NOT NULL),
      '[]'
    ) AS items
  FROM categories c
  LEFT JOIN products p ON p.category_id = c.id`;

const findAll = async () => (await query(`${SELECT} GROUP BY c.id ORDER BY c.id`)).rows;

const findByRouteName = async (routeName) =>
  (
    await query(`${SELECT} WHERE c.route_name = $1 GROUP BY c.id`, [routeName])
  ).rows;

module.exports = { findAll, findByRouteName };
