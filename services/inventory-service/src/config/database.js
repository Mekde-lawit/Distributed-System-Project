
import dotenv from "dotenv";
import pg from "pg";

dotenv.config({ path: "../../.env" });

const { Pool } = pg;

const pool = new Pool({
  host: process.env.DB_HOST || "localhost",
  port: Number(process.env.DB_PORT || 5432),
  user: process.env.POSTGRES_USER,
  password: process.env.POSTGRES_PASSWORD,
  database: "inventory_db",
});

export default pool;
