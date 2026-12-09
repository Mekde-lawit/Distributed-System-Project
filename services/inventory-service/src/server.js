import express from "express";
import pool from "./config/database.js";
import seatRoutes from "./routes/seatRoutes.js";

const app = express();
const PORT = 3001;

app.use(express.json());

app.use("/api", seatRoutes);

// Basic service health check
app.get("/health", (req, res) => {
  res.json({
    success: true,
    service: "inventory-service",
    status: "running",
    timestamp: new Date().toISOString(),
  });
});

// Database connection health check
app.get("/health/db", async (req, res) => {
  try {
    const result = await pool.query("SELECT NOW()");

    res.json({
      success: true,
      service: "inventory-service",
      database: "connected",
      databaseTime: result.rows[0].now,
    });
  } catch (error) {
    console.error("Database connection failed:", error.message);

    res.status(500).json({
      success: false,
      service: "inventory-service",
      database: "disconnected",
    });
  }
});

app.listen(PORT, () => {
  console.log(`Inventory Service is running on port ${PORT}`);
});
