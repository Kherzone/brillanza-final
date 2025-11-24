const express = require('express');
const mysql = require('mysql2/promise');
const cors = require('cors');
require('dotenv').config();

const app = express();
app.use(cors());
app.use(express.json());

// Configuración de la Base de Datos (lee tu archivo .env)
const dbConfig = {
    host: process.env.DB_HOST,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME
};

// Ruta 1: Obtener todos los productos
app.get('/api/productos', async (req, res) => {
    try {
        const connection = await mysql.createConnection(dbConfig);
        const [rows] = await connection.execute('SELECT * FROM productos');
        await connection.end();
        res.json(rows);
    } catch (error) {
        console.error(error);
        res.status(500).send('Error en BD: ' + error.message);
    }
});

// Ruta 2: Obtener UN producto por ID (Para el detalle 3D)
app.get('/api/productos/:id', async (req, res) => {
    try {
        const connection = await mysql.createConnection(dbConfig);
        const [rows] = await connection.execute('SELECT * FROM productos WHERE id = ?', [req.params.id]);
        await connection.end();
        
        if (rows.length > 0) {
            res.json(rows[0]);
        } else {
            res.status(404).send('Producto no encontrado');
        }
    } catch (error) {
        res.status(500).send('Error del servidor');
    }
});

// Iniciar el servidor
const PORT = 3000;
app.listen(PORT, () => {
    console.log(`✅ Servidor corriendo en http://localhost:${PORT}`);
});