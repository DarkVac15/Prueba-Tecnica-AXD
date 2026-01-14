import { getConnection } from "../databases/database.js";


const disponibilidadHotel = async (req, res) => {
  try {
 
    const { sede, tipo, fechaInicio, fechaFin } = req.query;

    if (!sede || !tipo || !fechaInicio || !fechaFin) {
      return res.status(400).json({ error: 'Faltan parámetros requeridos' });
    }

    const sedeId = Number(sede);
    const tipoId = Number(tipo);

    const pool = await getConnection();

    const result = await pool.query(
      `
      SELECT h.id_habitacion
      FROM habitacion h
      WHERE h.id_sede = ?
        AND h.id_tipo = ?
        AND NOT EXISTS (
          SELECT 1
          FROM reserva r
          WHERE r.id_habitacion = h.id_habitacion
            AND r.fecha_inicio < ?
            AND r.fecha_fin > ?
        )
      `,
      [sedeId, tipoId, fechaFin, fechaInicio]
    );

   
    const rows = Array.isArray(result[0]) ? result[0] : result;

    res.json({
      sede: sedeId,
      tipo: tipoId,
      total: rows.length,
      habitaciones: rows
    });

  } catch (error) {
    console.error('Error disponibilidadHotel:', error);
    res.status(500).json({ error: 'Error del servidor' });
  }
};

const obtenerSedes = async (req, res) => {
  try {
    const pool = await getConnection();

    const result = await pool.query(
      'SELECT id_sede, nombre, ciudad FROM sede'
    );

    // Asegurarse de tomar rows correctamente
    const sedes = Array.isArray(result[0]) ? result[0] : result;

    res.json({
      total: sedes.length,
      sedes
    });

  } catch (error) {
    console.error('Error obtenerSedes:', error);
    res.status(500).json({ error: 'Error del servidor' });
  }
};


export const methods = {
  disponibilidadHotel, obtenerSedes
};
