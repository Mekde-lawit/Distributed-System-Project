
import express from "express";
import pool from "../config/database.js";

const router = express.Router();

// GET all seats belonging to a trip
router.get("/trips/:tripId/seats", async (req, res) => {
  try {
    const { tripId } = req.params;

    // Validate UUID format
    const uuidRegex =
      /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

    if (!uuidRegex.test(tripId)) {
      return res.status(400).json({
        success: false,
        message: "Invalid trip ID format",
      });
    }

    // Check whether the trip exists
    const tripResult = await pool.query(
      `SELECT id, origin, destination, departure_time, arrival_time
       FROM trips
       WHERE id = $1`,
      [tripId]
    );

    if (tripResult.rows.length === 0) {
      return res.status(404).json({
        success: false,
        message: "Trip not found",
      });
    }

    const trip = tripResult.rows[0];

    // Retrieve seats belonging to this trip
    const seatsResult = await pool.query(
      `SELECT id, seat_number, status
       FROM seats
       WHERE trip_id = $1
       ORDER BY seat_number`,
      [tripId]
    );

    return res.status(200).json({
      success: true,
      trip: {
        id: trip.id,
        origin: trip.origin,
        destination: trip.destination,
        departureTime: trip.departure_time,
        arrivalTime: trip.arrival_time,
      },
      totalSeats: seatsResult.rows.length,
      seats: seatsResult.rows.map((seat) => ({
        id: seat.id,
        seatNumber: seat.seat_number,
        status: seat.status,
      })),
    });
  } catch (error) {
    console.error("Error retrieving seats:", error.message);

    return res.status(500).json({
      success: false,
      message: "Internal server error",
    });
  }
});

export default router;
