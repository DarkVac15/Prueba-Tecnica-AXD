import { Router } from "express";
import { methods as hoteles } from "../controllers/hoteles.controller.js";

const router = Router();

router.get("/disponibilidad", hoteles.disponibilidadHotel);
router.get("/sedes", hoteles.obtenerSedes);


export default router;
