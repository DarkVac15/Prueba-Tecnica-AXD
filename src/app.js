import express from "express";
import morgan from "morgan";
// Routes
import hotelesRoutes from "./routes/hoteles.routes.js";

const app = express();

// Settings
app.set("port", 4000);

// Middlewares
app.use(morgan("dev"));
app.use(express.json());


// Routes
app.use("/api/hotel", hotelesRoutes);

export default app;