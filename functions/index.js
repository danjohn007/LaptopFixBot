// =========================================================
// 📱 LaptopFixBot – Chatbot de WhatsApp con Firebase Functions
// Flujo 1: Registro de equipo para reparación
// =========================================================

import { onRequest } from "firebase-functions/v2/https";
import * as logger from "firebase-functions/logger";
import { defineSecret } from "firebase-functions/params";
import axios from "axios";
import mysql from "mysql2/promise";
// (firebase-admin no requerido — sesiones en MySQL)

// =========================================================
// 🔐 SECRETS
// =========================================================
const VERIFY_TOKEN             = defineSecret("VERIFY_TOKEN_LAPTOPFIXBOT");
const WHATSAPP_TOKEN           = defineSecret("WHATSAPP_TOKEN_LAPTOPFIXBOT");
const WHATSAPP_PHONE_NUMBER_ID = defineSecret("WHATSAPP_PHONE_NUMBER_ID_LAPTOPFIXBOT");
const DB_HOST                  = defineSecret("DB_HOST_LAPTOPFIXBOT");
const DB_USER                  = defineSecret("DB_USER_LAPTOPFIXBOT");
const DB_PASSWORD              = defineSecret("DB_PASSWORD_LAPTOPFIXBOT");
const DB_NAME                  = defineSecret("DB_NAME_LAPTOPFIXBOT");

const SUPPORT_PHONE_DISPLAY = "+52 1 442 123 2732";
const SUPPORT_CONTACT_NAME = "Elías Raso";
const RECEPCION_HORARIO = "9:30am a 4:00pm, de lunes a viernes";
const SUPPORT_BLOCK =
  `📞 *${SUPPORT_PHONE_DISPLAY}*\n` +
  `👤 *${SUPPORT_CONTACT_NAME}*\n` +
  `🕘 *Horario de recepción de equipos:* ${RECEPCION_HORARIO}`;

// =========================================================
// 🗄️ CONEXIÓN A MYSQL (Pool Lazy)
// =========================================================
let pool = null;
function getPool(cfg) {
  if (!pool) {
    pool = mysql.createPool({
      host:               cfg.DB_HOST,
      user:               cfg.DB_USER,
      password:           cfg.DB_PASSWORD,
      database:           cfg.DB_NAME,
      waitForConnections: true,
      connectionLimit:    5,
      queueLimit:         0,
      timezone:           "Z",
    });
    getPool._instance = pool;

    pool.execute(`
      CREATE TABLE IF NOT EXISTS bot_sessions (
        phone      VARCHAR(20)  NOT NULL PRIMARY KEY,
        data       JSON         NOT NULL,
        updated_at TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
                                ON UPDATE CURRENT_TIMESTAMP
      ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
    `).catch(() => {});
  }
  return pool;
}

// =========================================================
// 💾 SESIONES EN MYSQL
// =========================================================
async function getSession(phone) {
  const db = getPool._instance;
  const [rows] = await db.execute(
    "SELECT data FROM bot_sessions WHERE phone = ? LIMIT 1",
    [phone]
  );
  if (!rows.length) return null;
  const raw = rows[0].data;
  if (raw !== null && typeof raw === "object") return raw;
  try { return JSON.parse(raw); } catch { return null; }
}

async function saveSession(phone, data) {
  const db = getPool._instance;
  const current = await getSession(phone) || {};
  const merged  = { ...current, ...data };
  await db.execute(
    `INSERT INTO bot_sessions (phone, data) VALUES (?, ?)
     ON DUPLICATE KEY UPDATE data = VALUES(data)`,
    [phone, JSON.stringify(merged)]
  );
}

async function clearSession(phone) {
  const db = getPool._instance;
  await db.execute("DELETE FROM bot_sessions WHERE phone = ?", [phone]);
}

// =========================================================
// 💬 FUNCIONES PARA ENVIAR MENSAJES DE WHATSAPP
// =========================================================
const WA_API = (phoneNumberId) =>
  `https://graph.facebook.com/v20.0/${phoneNumberId}/messages`;

const waHeaders = (token) => ({
  Authorization:  `Bearer ${token}`,
  "Content-Type": "application/json",
});

async function sendText({ to, text, token, phoneNumberId }) {
  await axios.post(
    WA_API(phoneNumberId),
    { messaging_product: "whatsapp", to, type: "text", text: { body: text } },
    { headers: waHeaders(token), timeout: 15000 }
  );
}

async function sendButtons({ to, body, buttons, token, phoneNumberId }) {
  await axios.post(
    WA_API(phoneNumberId),
    {
      messaging_product: "whatsapp",
      to,
      type: "interactive",
      interactive: {
        type: "button",
        body: { text: body },
        action: {
          buttons: buttons.map((b) => ({
            type:  "reply",
            reply: { id: b.id, title: b.title },
          })),
        },
      },
    },
    { headers: waHeaders(token), timeout: 15000 }
  );
}

async function sendList({ to, body, buttonLabel, sections, token, phoneNumberId }) {
  await axios.post(
    WA_API(phoneNumberId),
    {
      messaging_product: "whatsapp",
      to,
      type: "interactive",
      interactive: {
        type:   "list",
        body:   { text: body },
        action: { button: buttonLabel, sections },
      },
    },
    { headers: waHeaders(token), timeout: 15000 }
  );
}

// =========================================================
// 🛠️ HELPERS DE BASE DE DATOS
// =========================================================

async function findClientByPhone(db, rawPhone) {
  const phone10 = rawPhone.slice(-10);
  const [rows] = await db.execute(
    `SELECT id_usuario, nombre_usuario, ap_paterno, correo
     FROM usuarios
     WHERE RIGHT(telefono, 10) = ? AND id_perfil = 8 AND estatus = 1
     LIMIT 1`,
    [phone10]
  );
  return rows[0] || null;
}

async function createClient(db, { nombre, apellido, correo, telefono }) {
  const phone10 = telefono.slice(-10);
  const [result] = await db.execute(
    `INSERT INTO usuarios (nombre_usuario, ap_paterno, correo, telefono, id_perfil, estatus)
     VALUES (?, ?, ?, ?, 8, 1)`,
    [nombre, apellido, correo, phone10]
  );
  return result.insertId;
}

async function getCategoriasCatalogo(db) {
  const [rows] = await db.execute(
    `SELECT cat.id_categoria, cat.nombre_categoria
     FROM categorias_servicios cat
     WHERE cat.estatus = 1
       AND cat.id_categoria IN (
         SELECT DISTINCT cs.id_categoria
         FROM catalogo_servicios cs
         WHERE cs.estatus = 1 AND cs.id_categoria IS NOT NULL
       )
     ORDER BY cat.nombre_categoria`
  );
  return rows;
}

async function getServiciosPorCategoria(db, idCategoria) {
  const [rows] = await db.execute(
    `SELECT cs.nombre_servicio, cs.descripcion_servicio, cs.precio, cat.nombre_categoria
     FROM catalogo_servicios cs
     INNER JOIN categorias_servicios cat ON cs.id_categoria = cat.id_categoria
     WHERE cs.estatus = 1
       AND cat.estatus = 1
       AND cs.id_categoria = ?
     ORDER BY cs.nombre_servicio`,
    [idCategoria]
  );
  return rows;
}

async function getTiposEquipo(db) {
  const [rows] = await db.execute(
    `SELECT id_equipo, tipo_equipo FROM tipo_equipo WHERE estatus = 1 ORDER BY id_equipo`
  );
  return rows;
}

async function getSucursales(db) {
  const [rows] = await db.execute(
    `SELECT s.id_sucursal, s.nombre_sucursal, s.telefono,
            d.calle, d.num_ext, d.num_int, d.colonia, d.cp,
            d.descripcion, d.latitud, d.longitud
     FROM sucursales s
     LEFT JOIN direcciones d ON s.id_direccion = d.id_direccion
     WHERE s.estatus = 1
     ORDER BY s.id_sucursal`
  );
  return rows;
}

async function crearDireccionDesdeTexto(db, { idUsuario, direccionTexto }) {
  const [result] = await db.execute(
    `INSERT INTO direcciones (descripcion, estatus, id_usuario)
     VALUES (?, 1, ?)`,
    [direccionTexto, idUsuario]
  );
  return result.insertId;
}

// =========================================================
// ✅ FIX #2 — Default id_sucursal = 1 (Matriz)
// =========================================================
async function crearOrden(db, {
  idCliente, idSucursal, idDireccion = null, descripcion, categoriaProblema = null, tipoEquipo,
  marca, modelo, serie, contrasena, accesorios, fechaCita = null
}) {
  // Garantizar sucursal válida; si no viene en sesión usa Matriz (id = 1)
  const sucursal = idSucursal || 1;

  const conn = await db.getConnection();
  try {
    await conn.beginTransaction();

    const tipoPedido = fechaCita ? 2 : 1;
    const idEstatus  = fechaCita ? 20 : 1;

    const [ordenResult] = await conn.execute(
      `INSERT INTO ordenes
         (id_cliente, id_direccion, id_sucursal, descripcion, indicaciones, id_tipo_orden, id_estatus_seguimiento, tipo_pedido, fecha_cita, estatus)
       VALUES (?, ?, ?, ?, ?, 3, ?, ?, ?, 1)`,
      [idCliente, idDireccion, sucursal, descripcion, categoriaProblema, idEstatus, tipoPedido, fechaCita]
    );
    const idOrden = ordenResult.insertId;

    const [equipoResult] = await conn.execute(
      `INSERT INTO datos_equipo (id_orden, tipo_equipo, marca, modelo, serie, contrasena_equipo)
       VALUES (?, ?, ?, ?, ?, ?)`,
      [
        idOrden,
        tipoEquipo,
        marca       || "No especificada",
        modelo      || "No especificado",
        serie       || "No especificado",
        contrasena  || "Sin contraseña",
      ]
    );
    const idEquipo = equipoResult.insertId;

    const { bateria, cargador, memoria, disco_duro, otros } = accesorios;
    await conn.execute(
      `INSERT INTO componentes_equipo
         (id_equipo, bateria, cargador, memoria, disco_duro, otros)
       VALUES (?, ?, ?, ?, ?, ?)`,
      [
        idEquipo,
        bateria    ? 1 : 0,
        cargador   ? 1 : 0,
        memoria    ? 1 : 0,
        disco_duro ? 1 : 0,
        otros || null,
      ]
    );

    await conn.commit();
    conn.release();
    return idOrden;
  } catch (err) {
    await conn.rollback();
    conn.release();
    throw err;
  }
}

// ✅ FIX #1 — Guardar datosFiscales + UPDATE ordenes.factura
// CORRECCIÓN: Validar que id_cfdi existe en tabla uso_cfdi antes de insertar
async function guardarDatosFiscales(db, {
  idUsuario, idOrden, rfc, razonSocial, correo,
  direccionTexto, usoCfdi
}) {
  const conn = await db.getConnection();
  try {
    await conn.beginTransaction();

    // 1. Crear dirección fiscal
    const [dirResult] = await conn.execute(
      `INSERT INTO direcciones (descripcion, estatus, id_usuario)
       VALUES (?, 1, ?)`,
      [direccionTexto || "Sin dirección fiscal", idUsuario]
    );
    const idDireccion = dirResult.insertId;

    // 2. Extraer el código limpio del CFDI (e.g. "G03" de "G03 - Gastos en general")
    const codigoCfdi = usoCfdi.split(/[\s-]/)[0].trim();

    // 3. NUEVO: Validar que el código CFDI existe en la tabla uso_cfdi
    const [cfdiRows] = await conn.execute(
      `SELECT id_cfdi FROM uso_cfdi WHERE id_cfdi = ? LIMIT 1`,
      [codigoCfdi]
    );

    if (!cfdiRows.length) {
      throw new Error(
        `Código CFDI "${codigoCfdi}" no encontrado en catálogo. ` +
        `Códigos válidos: G01, G02, G03, I01, I02, I03, I04, I05, I06, I07, I08, S01, CP01, CN01, D01-D10`
      );
    }

    // 4. INSERT en datosFiscales (ahora con id_cfdi validado)
    await conn.execute(
      `INSERT INTO datosFiscales
         (id_usuario, id_direccion, id_regimen, rSocial, RFC, correo, estatus, orden, id_cfdi)
       VALUES (?, ?, NULL, ?, ?, ?, 1, 0, ?)`,
      [idUsuario, idDireccion, razonSocial, rfc, correo, codigoCfdi]
    );

    // 5. Marcar la orden como facturada
    if (idOrden) {
      await conn.execute(
        `UPDATE ordenes SET factura = 1 WHERE id_orden = ?`,
        [idOrden]
      );
    }

    await conn.commit();
    conn.release();
  } catch (err) {
    await conn.rollback();
    conn.release();
    throw err;
  }
}

// =========================================================
// ✅ FIX #3 (opcional) — Registrar lead de cotización empresarial
// =========================================================
async function registrarSolicitudCotizacion(db, { idOrden = null } = {}) {
  // id_servicio = 17 ("Servicio") — el más genérico del catálogo
  // cotizacion = 1 indica que es una cotización (no un cargo real)
  await db.execute(
    `INSERT INTO cotizaciones (id_orden, id_servicio, costo, cantidad, pagada, cotizacion)
     VALUES (?, 17, NULL, 1, 0, 1)`,
    [idOrden]
  );
}

// =========================================================
// 📋 MENÚ PRINCIPAL
// =========================================================
async function enviarMenuPrincipal({ to, nombre, token, phoneNumberId, esNuevo = false }) {
  const saludo = nombre ? `¡Hola, ${nombre}! 👋\n\n` : "¡Hola! 👋\n\n";

  const rows = [
    {
      id:          "menu_registrar",
      title:       "📋 Registrar equipo",
      description: "Deja tu equipo para reparación",
    },
  ];

  if (!esNuevo) {
    rows.push({
      id:          "menu_seguimiento",
      title:       "🔍 Ver mis reparaciones",
      description: "Consulta el estado de tu orden",
    });
  }

  rows.push({
    id:          "menu_catalogo",
    title:       "📖 Ver catálogo",
    description: "Servicios y precios disponibles",
  });

  rows.push({
    id:          "menu_asesor",
    title:       "💬 Hablar con asesor",
    description: "Contactar a un agente humano",
  });

  await sendList({
    to,
    body:
      `${saludo}Bienvenido a *LaptopFix* 🔧\n` +
      `¿En qué podemos ayudarte hoy?`,
    buttonLabel: "Ver opciones",
    sections: [{ title: "¿Qué necesitas?", rows }],
    token,
    phoneNumberId,
  });
}

// =========================================================
// 🔄 PASOS DEL FLUJO DE REGISTRO
// =========================================================
async function pedirNombre({ to, token, phoneNumberId }) {
  await sendText({
    to, token, phoneNumberId,
    text:
      "Para registrar tu equipo, primero necesito algunos datos.\n\n" +
      "¿Cuál es tu *nombre y apellido*?\n" +
      "_Ejemplo: Juan Pérez_",
  });
}

async function pedirCorreo({ to, nombre, token, phoneNumberId }) {
  await sendText({
    to, token, phoneNumberId,
    text: `Perfecto, ${nombre} 👍\n\n¿Cuál es tu *correo electrónico*?`,
  });
}

async function pedirTipoEquipo({ to, tipos, token, phoneNumberId }) {
  const rows = tipos.map((t) => ({
    id:    `equipo_${t.id_equipo}`,
    title: t.tipo_equipo,
  }));
  await sendList({
    to, token, phoneNumberId,
    body:        "¿Qué tipo de equipo nos traes? 💻",
    buttonLabel: "Seleccionar",
    sections:    [{ title: "Tipo de equipo", rows }],
  });
}

async function pedirMarcaModelo({ to, tipoEquipo, token, phoneNumberId }) {
  await sendText({
    to, token, phoneNumberId,
    text:
      `¿Cuál es la *marca y modelo* de tu ${tipoEquipo}? 🏷️\n\n` +
      "Escríbelos juntos en una línea:\n" +
      "_Ejemplos: HP Pavilion 15 / Dell XPS 13 / Samsung Galaxy S23_",
  });
}

async function pedirSerie({ to, token, phoneNumberId }) {
  await sendText({
    to, token, phoneNumberId,
    text:
      "¿Cuál es el *número de serie* del equipo? 🔢\n\n" +
      "_(Generalmente está en la etiqueta inferior del equipo)_\n" +
      "Si no lo tienes a la mano, escribe *No sé*",
  });
}

async function pedirContrasena({ to, token, phoneNumberId }) {
  await sendText({
    to, token, phoneNumberId,
    text:
      "¿El equipo tiene *contraseña de acceso*? 🔐\n\n" +
      "Si sí, escríbela para que nuestros técnicos puedan trabajar.\n" +
      "Si no tiene, escribe *No tiene*",
  });
}

async function pedirProblema({ to, token, phoneNumberId }) {
  await sendText({
    to, token, phoneNumberId,
    text:
      "Cuéntanos qué le pasa a tu equipo. 🔍\n\n" +
      "Describe el problema con tus palabras:\n" +
      "_Ejemplo: Se apaga solo, la pantalla está rota, está muy lenta..._",
  });
}

async function pedirAccesorios({ to, token, phoneNumberId }) {
  await sendText({
    to, token, phoneNumberId,
    text:
      "¿Qué accesorios traes junto con el equipo?\n\n" +
      "Escribe los números separados por coma:\n\n" +
      "1️⃣ Batería\n" +
      "2️⃣ Cargador\n" +
      "3️⃣ Memoria RAM\n" +
      "4️⃣ Disco duro\n" +
      "5️⃣ Otros (especifica al final)\n" +
      "0️⃣ Ninguno\n\n" +
      "_Ejemplo: 1,2  ó  1,2,5 mochila negra_",
  });
}

async function pedirSucursal({ to, sucursales, token, phoneNumberId }) {
  const rows = sucursales.map((s) => ({
    id:    `suc_${s.id_sucursal}`,
    title: s.nombre_sucursal,
  }));
  await sendList({
    to, token, phoneNumberId,
    body:        "¿A qué sucursal llevarás tu equipo? 📍",
    buttonLabel: "Elegir sucursal",
    sections:    [{ title: "Sucursales", rows }],
  });
}

async function pedirConfirmacion({ to, session, token, phoneNumberId }) {
  const accs = [];
  if (session.accesorios?.bateria)    accs.push("Batería");
  if (session.accesorios?.cargador)   accs.push("Cargador");
  if (session.accesorios?.memoria)    accs.push("Memoria RAM");
  if (session.accesorios?.disco_duro) accs.push("Disco duro");
  if (session.accesorios?.otros)      accs.push(`Otros: ${session.accesorios.otros}`);
  const accsText = accs.length ? accs.join(", ") : "Ninguno";

  const contrasenaText =
    !session.contrasena || session.contrasena.toLowerCase() === "no tiene"
      ? "Sin contraseña"
      : "Sí (registrada)";

  await sendButtons({
    to, token, phoneNumberId,
    body:
      "📋 *Resumen de tu solicitud:*\n\n" +
      `👤 *Cliente:* ${session.nombre} ${session.apellido}\n` +
      `💻 *Equipo:* ${session.tipoEquipo}\n` +
      `🏷️ *Marca/Modelo:* ${session.marca} ${session.modelo}\n` +
      `🔢 *Serie:* ${session.serie || "No especificado"}\n` +
      `🔐 *Contraseña:* ${contrasenaText}\n` +
      `🔧 *Problema:* ${session.problema}\n` +
      `📦 *Accesorios:* ${accsText}\n` +
      `🏪 *Sucursal:* ${session.sucursalNombre}\n\n` +
      "¿Confirmas el registro?",
    buttons: [
      { id: "confirmar_si", title: "✅ Sí, confirmar" },
      { id: "confirmar_no", title: "❌ Cancelar" },
    ],
  });
}

// =========================================================
// 🧠 PARSEAR ACCESORIOS
// =========================================================
function parsearAccesorios(texto) {
  const numRegex = /\b([0-5])\b/g;
  const nums = [...texto.matchAll(numRegex)].map((m) => parseInt(m[1]));

  let otros = null;
  if (nums.includes(5)) {
    const match = texto.match(/5[^\d]*(.+)/);
    if (match && match[1].trim()) otros = match[1].trim();
  }

  return {
    bateria:    nums.includes(1),
    cargador:   nums.includes(2),
    memoria:    nums.includes(3),
    disco_duro: nums.includes(4),
    otros,
  };
}

// =========================================================
// 📅 CALCULAR SIGUIENTE CITA DISPONIBLE
// =========================================================
function getMexicoNow() {
  return new Date(new Date().toLocaleString("en-US", { timeZone: "America/Mexico_City" }));
}

function siguienteDiaHabil(fechaBase) {
  const fecha = new Date(fechaBase);
  fecha.setHours(0, 0, 0, 0);
  do {
    fecha.setDate(fecha.getDate() + 1);
  } while (fecha.getDay() === 0 || fecha.getDay() === 6);
  return fecha;
}

function formatearFechaCita(fecha) {
  const dias  = ["domingo","lunes","martes","miércoles","jueves","viernes","sábado"];
  const meses = ["enero","febrero","marzo","abril","mayo","junio","julio",
                 "agosto","septiembre","octubre","noviembre","diciembre"];
  return `${dias[fecha.getDay()]} ${fecha.getDate()} de ${meses[fecha.getMonth()]}`;
}

async function siguienteDisponible(db) {
  // Slots de recepción en horas enteras. Si 10:00 está ocupado, pasa a 11:00, etc.
  const SLOTS = [10, 11, 12, 13, 14];

  let fecha = siguienteDiaHabil(getMexicoNow());

  for (let intento = 0; intento < 14; intento++) {
    const inicioDia = new Date(fecha.getFullYear(), fecha.getMonth(), fecha.getDate(), 0, 0, 0);
    const finDia    = new Date(fecha.getFullYear(), fecha.getMonth(), fecha.getDate(), 23, 59, 59);
    const inicioSql = inicioDia.toISOString().slice(0, 19).replace("T", " ");
    const finSql    = finDia.toISOString().slice(0, 19).replace("T", " ");

    const [rows] = await db.execute(
      `SELECT HOUR(fecha_cita) AS hora
       FROM ordenes
       WHERE estatus = 1
         AND fecha_cita IS NOT NULL
         AND fecha_cita BETWEEN ? AND ?`,
      [inicioSql, finSql]
    );

    const horasOcupadas = new Set(rows.map((r) => Number(r.hora)).filter((h) => Number.isFinite(h)));
    const horaLibre = SLOTS.find((h) => !horasOcupadas.has(h));

    if (horaLibre !== undefined) {
      return {
        fechaStr: formatearFechaCita(fecha),
        hora: `${String(horaLibre).padStart(2, "0")}:00`,
      };
    }

    fecha = siguienteDiaHabil(fecha);
  }

  // Fallback defensivo: siguiente día hábil a primera hora.
  return {
    fechaStr: formatearFechaCita(fecha),
    hora: "10:00",
  };
}

// =========================================================
// 🗺️ MAPA DE PROBLEMAS
// =========================================================
const PROBLEMAS = {
  prob_lento:      "Equipo lento (no funciona como antes)",
  prob_virus:      "Aparecen ventanas / posible virus",
  prob_programas:  "Instalar programas/antivirus",
  prob_formatear:  "Formatear laptop/computadora",
  prob_recuperar:  "Recuperar información de disco duro",
  prob_pantalla:   "Pantalla rota (cambio de display)",
  prob_teclado:    "Teclado no funciona / cayó líquido",
  prob_ruido:      "Hace un ruido extraño",
  prob_actualizar: "Está lenta, quiero actualizarla",
  prob_negra:      "Prende pero tiene pantalla negra",
  prob_caida:      "Se cayó y ya no prende",
  prob_ram:        "Instalar memoria RAM",
};

// =========================================================
// 🔍 CONSULTAR STATUS DE ORDEN
// =========================================================
async function getOrdenStatus(db, query) {
  const normalizedQuery = (query || "").trim().replace(/\s+/g, " ");
  const idNum = parseInt(normalizedQuery, 10);
  const likeQuery = `%${normalizedQuery}%`;

  const [rows] = await db.execute(
    `SELECT o.id_orden,
          o.id_cliente,
            COALESCE(e.nombre_estatus, 'Pendiente') AS nombre_estatus,
            o.fecha_cita, o.fecha_inicio,
            CONCAT(u.nombre_usuario,
              IF(u.ap_paterno IS NOT NULL AND u.ap_paterno <> '', CONCAT(' ', u.ap_paterno), ''),
              IF(u.ap_materno IS NOT NULL AND u.ap_materno <> '', CONCAT(' ', u.ap_materno), '')) AS cliente
     FROM ordenes o
     JOIN usuarios u ON o.id_cliente = u.id_usuario
     LEFT JOIN estatus e ON o.id_estatus_seguimiento = e.id_estatus
     WHERE o.estatus = 1
       AND (
         o.id_orden = ?
         OR u.nombre_usuario LIKE ?
         OR u.ap_paterno LIKE ?
         OR u.ap_materno LIKE ?
         OR CONCAT_WS(' ', u.nombre_usuario, u.ap_paterno, u.ap_materno) LIKE ?
       )
     ORDER BY o.fecha_inicio DESC
     LIMIT 5`,
    [
      isNaN(idNum) ? -1 : idNum,
      likeQuery,
      likeQuery,
      likeQuery,
      likeQuery,
    ]
  );
  return rows;
}

// =========================================================
// 🚀 WEBHOOK PRINCIPAL
// =========================================================
export const whatsappWebhookLaptopFixBot = onRequest(
  {
    cors:    true,
    region:  "us-central1",
    secrets: [
      VERIFY_TOKEN, WHATSAPP_TOKEN, WHATSAPP_PHONE_NUMBER_ID,
      DB_HOST, DB_USER, DB_PASSWORD, DB_NAME,
    ],
  },
  async (req, res) => {
    const cfg = {
      VERIFY_TOKEN:             VERIFY_TOKEN.value(),
      WHATSAPP_TOKEN:           WHATSAPP_TOKEN.value(),
      WHATSAPP_PHONE_NUMBER_ID: WHATSAPP_PHONE_NUMBER_ID.value(),
      DB_HOST:                  DB_HOST.value(),
      DB_USER:                  DB_USER.value(),
      DB_PASSWORD:              DB_PASSWORD.value(),
      DB_NAME:                  DB_NAME.value(),
    };

    // ── Verificación GET de Meta ──────────────────────────
    if (req.method === "GET") {
      const mode      = req.query["hub.mode"];
      const token     = req.query["hub.verify_token"];
      const challenge = req.query["hub.challenge"];
      return mode === "subscribe" && token === cfg.VERIFY_TOKEN
        ? res.status(200).send(challenge)
        : res.sendStatus(403);
    }

    // ── Procesamiento de mensajes POST ────────────────────
    try {
      const body = req.body;

      const statuses = body?.entry?.[0]?.changes?.[0]?.value?.statuses;
      if (Array.isArray(statuses) && statuses.length) return res.sendStatus(200);

      const messages = body?.entry?.[0]?.changes?.[0]?.value?.messages;
      const from     = messages?.[0]?.from;
      if (!messages || !from) return res.sendStatus(200);

      const waToken       = cfg.WHATSAPP_TOKEN;
      const phoneNumberId = cfg.WHATSAPP_PHONE_NUMBER_ID;
      const msg           = messages[0];

      let userText      = "";
      let interactiveId = "";
      if (msg.type === "text") {
        userText = msg.text.body.trim();
      } else if (msg.type === "interactive") {
        if (msg.interactive.type === "button_reply") {
          interactiveId = msg.interactive.button_reply.id;
          userText      = msg.interactive.button_reply.title;
        } else if (msg.interactive.type === "list_reply") {
          interactiveId = msg.interactive.list_reply.id;
          userText      = msg.interactive.list_reply.title;
        }
      } else {
        return res.sendStatus(200);
      }

      const send = (text) => sendText({ to: from, text, token: waToken, phoneNumberId });
      const db   = getPool(cfg);

      let session = await getSession(from);
      logger.info(`[BOT] from=${from} state=${session?.state || "NEW"} userText="${userText}" interactiveId="${interactiveId}"`);

      // ── SIN SESIÓN ────────────────────────────────────────
      if (!session) {
        const client = await findClientByPhone(db, from);
        if (!client) {
          await saveSession(from, { state: "ONBOARDING_NOMBRE" });
          await send(
            "¡Hola! 👋 Bienvenido a *LaptopFix* 🔧\n\n" +
            "Veo que es la primera vez que nos visitas 😊\n" +
            "Antes de continuar necesito registrarte.\n\n" +
            "¿Cuál es tu *nombre y apellido*?\n" +
            "_Ejemplo: Juan Pérez_"
          );
        } else {
          await saveSession(from, { state: "MENU", nombre: client.nombre_usuario });
          await enviarMenuPrincipal({ to: from, nombre: client.nombre_usuario, token: waToken, phoneNumberId, esNuevo: false });
        }
        return res.sendStatus(200);
      }

      // ── ESTADO: MENU ──────────────────────────────────────
      if (session.state === "MENU" || interactiveId === "menu_registrar") {

        if (interactiveId === "menu_seguimiento") {
          try {
            const cliente = await findClientByPhone(db, from);
            if (!cliente) {
              await send("🔍 No encontramos órdenes asociadas a tu número. Si crees que es un error, contáctanos directamente.");
              return res.sendStatus(200);
            }
            const [rows] = await db.execute(
              `SELECT o.id_orden,
                      COALESCE(e.nombre_estatus, 'Pendiente') AS nombre_estatus,
                      o.fecha_cita, o.fecha_inicio, o.descripcion
               FROM ordenes o
               LEFT JOIN estatus e ON o.id_estatus_seguimiento = e.id_estatus
               WHERE o.estatus = 1 AND o.id_cliente = ?
               ORDER BY o.fecha_inicio DESC LIMIT 5`,
              [cliente.id_usuario]
            );
            if (!rows.length) {
              await send("🔍 Por el momento no tienes órdenes activas. ¡Cuando agendes una, aparecerá aquí!");
              return res.sendStatus(200);
            }
            let texto = `🔍 *Tus órdenes recientes (${cliente.nombre_usuario}):*\n\n`;
            for (const r of rows) {
              const f = r.fecha_cita
                ? `📅 Cita: ${new Date(r.fecha_cita).toLocaleDateString("es-MX", { weekday:"long", day:"2-digit", month:"long" })}`
                : r.fecha_inicio
                ? `📅 Ingreso: ${new Date(r.fecha_inicio).toLocaleDateString("es-MX", { day:"2-digit", month:"long", year:"numeric" })}`
                : "";
              texto += `🎫 *Folio #${r.id_orden}*\n`;
              texto += `📊 Estado: *${r.nombre_estatus}*\n`;
              if (r.descripcion) texto += `🔧 ${r.descripcion}\n`;
              if (f) texto += `${f}\n`;
              texto += "\n";
            }
            texto += "━━━━━━━━━━━━━━━━━━━━\nEscribe *Hola* para hacer otra consulta.";
            await send(texto);
          } catch (e) {
            logger.error("Error consultando reparaciones:", e);
            await send("Ocurrió un error al consultar tus órdenes. Por favor intenta más tarde.");
          }
          return res.sendStatus(200);
        }

        if (interactiveId === "menu_catalogo") {
          const categorias = await getCategoriasCatalogo(db);
          if (!categorias.length) {
            await send("📖 Por el momento no hay categorías de servicios disponibles. Contáctanos para más información.");
            return res.sendStatus(200);
          }

          const rows = categorias.map((c) => ({
            id: `cat_${c.id_categoria}`,
            title: c.nombre_categoria,
          }));

          await saveSession(from, { state: "CATALOGO_CATEGORIA" });
          await sendList({
            to: from,
            token: waToken,
            phoneNumberId,
            body: "📖 Selecciona una categoría para ver los servicios disponibles:",
            buttonLabel: "Ver categorías",
            sections: [{ title: "Categorías", rows }],
          });
          return res.sendStatus(200);
        }

        if (interactiveId === "menu_asesor") {
          await send(
            "💬 *Contacto de soporte técnico*\n\n" +
            `${SUPPORT_BLOCK}\n\n` +
            "Escríbenos o llámanos y con gusto te atendemos. 🙌"
          );
          return res.sendStatus(200);
        }

        if (interactiveId === "menu_registrar") {
          const client    = await findClientByPhone(db, from);
          const idUsuario = client?.id_usuario  || session?.idUsuario;
          const nombre    = client?.nombre_usuario || session?.nombre  || "";
          const apellido  = client?.ap_paterno     || session?.apellido || "";
          const email     = client?.correo         || session?.email   || "";

          await saveSession(from, { state: "CITA_AGENDAR", idUsuario, nombre, apellido, email });

          await sendButtons({
            to: from, token: waToken, phoneNumberId,
            body:
              "Bienvenido a *LaptopFix* 🔧\n" +
              "Los especialistas en laptops, equipo de cómputo y redes en Querétaro.\n\n" +
              "📍 *Laboratorio:*\n" +
              "Av. Paseo de la Constitución 100-int3\n" +
              "Villas del Parque, 76140\n" +
              "_https://waze.com/ul/h9g8t79f51_\n\n" +
              "¿Deseas agendar una cita para traer tu equipo de cómputo?",
            buttons: [
              { id: "cita_si", title: "✅ Sí, agendar" },
              { id: "cita_no", title: "❌ No por ahora" },
            ],
          });
          return res.sendStatus(200);
        }

        // Texto libre en MENU → re-mostrar menú
        const esNuevoCliente = session.esNuevoCliente || false;
        await enviarMenuPrincipal({ to: from, nombre: session.nombre, token: waToken, phoneNumberId, esNuevo: esNuevoCliente });
        return res.sendStatus(200);
      }

      // ── ESTADO: CATALOGO_CATEGORIA ───────────────────────
      if (session.state === "CATALOGO_CATEGORIA") {
        const matchCategoria = interactiveId.match(/^cat_(\d+)$/);
        if (!matchCategoria) {
          const categorias = await getCategoriasCatalogo(db);
          if (!categorias.length) {
            await clearSession(from);
            await saveSession(from, { state: "MENU", nombre: session.nombre });
            await send("📖 No encontramos categorías activas por ahora.");
            return res.sendStatus(200);
          }

          const rows = categorias.map((c) => ({
            id: `cat_${c.id_categoria}`,
            title: c.nombre_categoria,
          }));

          await sendList({
            to: from,
            token: waToken,
            phoneNumberId,
            body: "Por favor elige una categoría de la lista 👇",
            buttonLabel: "Ver categorías",
            sections: [{ title: "Categorías", rows }],
          });
          return res.sendStatus(200);
        }

        const idCategoria = parseInt(matchCategoria[1], 10);
        const servicios = await getServiciosPorCategoria(db, idCategoria);
        if (!servicios.length) {
          await send("No encontramos servicios activos para esta categoría por el momento.");
          return res.sendStatus(200);
        }

        const categoriaNombre = servicios[0].nombre_categoria || "Categoría";
        let texto = `📖 *Servicios de ${categoriaNombre}*\n\n`;

        for (const s of servicios) {
          const precio = Number(s.precio || 0);
          const precioTxt = precio > 0 ? `$${precio.toFixed(2)}` : "Precio a consultar";
          texto += `• *${s.nombre_servicio}* — ${precioTxt}\n`;
          if (s.descripcion_servicio) texto += `  ${s.descripcion_servicio}\n`;
          texto += "\n";
        }

        texto += "💬 ¿Quieres otra categoría? Escribe *catalogo*.\n";
        texto += "Escribe *hola* para volver al menú principal.";

        await saveSession(from, { state: "MENU", nombre: session.nombre, apellido: session.apellido, idUsuario: session.idUsuario });
        await send(texto);
        return res.sendStatus(200);
      }

      // ── ESTADO: ONBOARDING_NOMBRE ─────────────────────────
      if (session.state === "ONBOARDING_NOMBRE") {
        const partes   = userText.split(/\s+/);
        const nombre   = partes[0];
        const apellido = partes.slice(1).join(" ") || "N/A";

        if (!nombre || nombre.length < 2) {
          await send("Por favor ingresa tu nombre completo (nombre y apellido).\n_Ejemplo: Juan Pérez_");
          return res.sendStatus(200);
        }

        await saveSession(from, { state: "ONBOARDING_CORREO", nombre, apellido });
        await send(`Mucho gusto, *${nombre}* 😊\n\n¿Cuál es tu *correo electrónico*?\n_Ejemplo: tucorreo@gmail.com_`);
        return res.sendStatus(200);
      }

      // ── ESTADO: ONBOARDING_CORREO ─────────────────────────
      if (session.state === "ONBOARDING_CORREO") {
        const correo     = userText.toLowerCase();
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(correo)) {
          await send("El correo no parece válido. Por favor intenta de nuevo.\n_Ejemplo: tucorreo@gmail.com_");
          return res.sendStatus(200);
        }

        const idUsuario = await createClient(db, {
          nombre:   session.nombre,
          apellido: session.apellido,
          correo,
          telefono: from,
        });

        await saveSession(from, {
          state:          "MENU",
          idUsuario,
          nombre:         session.nombre,
          apellido:       session.apellido,
          esNuevoCliente: true,
        });

        await send(`¡Listo, *${session.nombre}*! ✅ Tu registro está completo.`);
        await enviarMenuPrincipal({ to: from, nombre: session.nombre, token: waToken, phoneNumberId, esNuevo: true });
        return res.sendStatus(200);
      }

      // ── ESTADO: REG_NOMBRE (fallback) ─────────────────────
      if (session.state === "REG_NOMBRE") {
        const partes   = userText.split(/\s+/);
        const nombre   = partes[0];
        const apellido = partes.slice(1).join(" ") || "N/A";

        if (!nombre || nombre.length < 2) {
          await send("Por favor ingresa tu nombre completo (nombre y apellido).");
          return res.sendStatus(200);
        }

        await saveSession(from, { state: "REG_CORREO", nombre, apellido });
        await pedirCorreo({ to: from, nombre, token: waToken, phoneNumberId });
        return res.sendStatus(200);
      }

      // ── ESTADO: REG_CORREO ────────────────────────────────
      if (session.state === "REG_CORREO") {
        const correo     = userText.toLowerCase();
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(correo)) {
          await send("El correo no parece válido. Por favor intenta de nuevo.\n_Ejemplo: tucorreo@gmail.com_");
          return res.sendStatus(200);
        }

        const idUsuario = await createClient(db, {
          nombre:   session.nombre,
          apellido: session.apellido,
          correo,
          telefono: from,
        });

        await saveSession(from, {
          state:          "MENU",
          correo,
          idUsuario,
          nombre:         session.nombre,
          apellido:       session.apellido,
          esNuevoCliente: true,
        });
        await send(`¡Listo ${session.nombre}! Tu cuenta ha sido creada ✅`);
        await enviarMenuPrincipal({ to: from, nombre: session.nombre, token: waToken, phoneNumberId, esNuevo: true });
        return res.sendStatus(200);
      }

      // ── HELPER: sub-menú A/B/C/D ─────────────────────────
      const mostrarSubmenu = async () => {
        try {
          await sendList({
            to: from, token: waToken, phoneNumberId,
            body:        "¿En qué más podemos ayudarte? 🤝",
            buttonLabel: "Ver opciones",
            sections: [{
              title: "Selecciona una opción",
              rows: [
                { id: "sub_a", title: "A. Estado de mi orden",  description: "Consulta el estatus de tu servicio" },
                { id: "sub_b", title: "B. Informes y precios",  description: "Servicios y tarifas disponibles"    },
                { id: "sub_c", title: "C. Solicitar factura",   description: "Tramitar CFDI de tu servicio"       },
                { id: "sub_d", title: "D. Cotización empresa",  description: "Servicios para empresas"            },
              ],
            }],
          });
        } catch (errList) {
          logger.error("Falló sendList submenu, enviando fallback texto:", errList?.response?.data || errList);
          await send(
            "¿En qué más podemos ayudarte? 🤝\n\n" +
            "*A.* Estado de mi orden\n" +
            "*B.* Informes y precios\n" +
            "*C.* Solicitar factura\n" +
            "*D.* Cotización empresarial\n\n" +
            "_Escribe la letra de la opción que deseas (A, B, C o D)._"
          );
        }
      };

      // ── ESTADO: CITA_AGENDAR ──────────────────────────────
      if (session.state === "CITA_AGENDAR") {
        if (interactiveId === "cita_no") {
          await saveSession(from, {
            state: "SUBMENU",
            nombre: session.nombre, apellido: session.apellido, idUsuario: session.idUsuario,
          });
          await mostrarSubmenu();
          return res.sendStatus(200);
        }
        await saveSession(from, { state: "CITA_MARCA" });
        await send("¿Cuál es la *marca* de tu laptop o computadora?\n_Ejemplo: HP, Dell, Lenovo, Apple, Samsung..._");
        return res.sendStatus(200);
      }

      // ── ESTADO: CITA_MARCA ────────────────────────────────
      if (session.state === "CITA_MARCA") {
        if (userText.length < 2) {
          await send("Por favor indica la marca de tu equipo.");
          return res.sendStatus(200);
        }
        await saveSession(from, { state: "CITA_MODELO", marca: userText });
        await send("¿Cuál es el *modelo* de tu equipo?\n_Ejemplo: Pavilion 15, XPS 13, IdeaPad 3, MacBook Air M1_");
        return res.sendStatus(200);
      }

      // ── ESTADO: CITA_MODELO ───────────────────────────────
      if (session.state === "CITA_MODELO") {
        if (userText.length < 2) {
          await send("Por favor indica el modelo del equipo.");
          return res.sendStatus(200);
        }

        const clienteMarca   = await findClientByPhone(db, from);
        const correoConocido = session.email || clienteMarca?.correo;

        if (correoConocido) {
          await saveSession(from, {
            state: "CITA_PROBLEMA_TIPO",
            modelo: userText,
            email: correoConocido,
          });
          await sendButtons({
            to: from, token: waToken, phoneNumberId,
            body: "¿Qué tipo de problema presenta tu equipo? 🔍",
            buttons: [
              { id: "tipo_software", title: "💻 Software" },
              { id: "tipo_hardware", title: "🔧 Hardware" },
            ],
          });
        } else {
          await saveSession(from, { state: "CITA_EMAIL", modelo: userText });
          await send("¿Cuál es tu *correo electrónico*? 📧\n_Ejemplo: tucorreo@gmail.com_");
        }
        return res.sendStatus(200);
      }

      // ── ESTADO: CITA_EMAIL ────────────────────────────────
      if (session.state === "CITA_EMAIL") {
        const emailRegexCita = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegexCita.test(userText)) {
          await send("El correo no parece válido. Por favor intenta de nuevo.\n_Ejemplo: tucorreo@gmail.com_");
          return res.sendStatus(200);
        }
        await saveSession(from, { state: "CITA_PROBLEMA_TIPO", email: userText.toLowerCase() });
        await sendButtons({
          to: from, token: waToken, phoneNumberId,
          body: "¿Qué tipo de problema presenta tu equipo? 🔍",
          buttons: [
            { id: "tipo_software", title: "💻 Software" },
            { id: "tipo_hardware", title: "🔧 Hardware" },
          ],
        });
        return res.sendStatus(200);
      }

      // ── ESTADO: CITA_PROBLEMA_TIPO ────────────────────────
      if (session.state === "CITA_PROBLEMA_TIPO") {
        let rows         = [];
        let tipoProblema = "";

        if (interactiveId === "tipo_software") {
          tipoProblema = "Software";
          rows = [
            { id: "prob_lento",     title: "Equipo lento",      description: "No funciona como cuando era nuevo" },
            { id: "prob_virus",     title: "Posible virus",      description: "Aparecen ventanas extrañas"        },
            { id: "prob_programas", title: "Instalar programas", description: "Office, antivirus, etc."           },
            { id: "prob_formatear", title: "Formatear equipo",   description: "Reinstalación del sistema"         },
            { id: "prob_recuperar", title: "Recuperar datos",    description: "Información borrada del disco"     },
            { id: "prob_soft_otro", title: "Otro",               description: "Describe tu situación"             },
          ];
        } else if (interactiveId === "tipo_hardware") {
          tipoProblema = "Hardware";
          rows = [
            { id: "prob_pantalla",   title: "Pantalla rota",    description: "Cambio de display"                 },
            { id: "prob_teclado",    title: "Teclado / líquido", description: "Ya no funciona el teclado"        },
            { id: "prob_ruido",      title: "Ruido extraño",    description: "Hace ruidos inusuales"             },
            { id: "prob_actualizar", title: "Actualizar equipo", description: "Quiero que sea más rápida"        },
            { id: "prob_negra",      title: "Pantalla negra",   description: "Prende pero sin imagen"            },
            { id: "prob_caida",      title: "Se cayó",          description: "Se cayó y ya no prende"            },
            { id: "prob_ram",        title: "Instalar RAM",     description: "Más memoria, mejor rendimiento"    },
            { id: "prob_hard_otro",  title: "Otro",             description: "Describe tu situación"             },
          ];
        } else {
          await sendButtons({
            to: from, token: waToken, phoneNumberId,
            body: "Por favor selecciona el tipo de problema 👆",
            buttons: [
              { id: "tipo_software", title: "💻 Software" },
              { id: "tipo_hardware", title: "🔧 Hardware" },
            ],
          });
          return res.sendStatus(200);
        }

        await saveSession(from, { state: "CITA_PROBLEMA_DETALLE", tipoProblema });
        await sendList({
          to: from, token: waToken, phoneNumberId,
          body:        `¿Cuál es el problema de *${tipoProblema}*?`,
          buttonLabel: "Ver problemas",
          sections:    [{ title: "Selecciona el problema", rows }],
        });
        return res.sendStatus(200);
      }

      // ── ESTADO: CITA_PROBLEMA_DETALLE ─────────────────────
      if (session.state === "CITA_PROBLEMA_DETALLE") {
        const esOtro = interactiveId === "prob_soft_otro" || interactiveId === "prob_hard_otro";
        if (esOtro) {
          await saveSession(from, { state: "CITA_PROBLEMA_OTRO" });
          await send("Por favor descríbenos brevemente el problema de tu equipo: 📝");
          return res.sendStatus(200);
        }
        if (!PROBLEMAS[interactiveId]) {
          await send("Por favor selecciona una opción de la lista 👆");
          return res.sendStatus(200);
        }

        const problemaDetalle = PROBLEMAS[interactiveId];
        await saveSession(from, { state: "CITA_ACCESORIOS", problemaDetalle });
        await pedirAccesorios({ to: from, token: waToken, phoneNumberId });
        return res.sendStatus(200);
      }

      // ── ESTADO: CITA_PROBLEMA_OTRO ────────────────────────
      if (session.state === "CITA_PROBLEMA_OTRO") {
        if (userText.length < 5) {
          await send("Por favor descríbenos el problema con un poco más de detalle 🙏");
          return res.sendStatus(200);
        }
        const problemaDetalle = userText;
        await saveSession(from, { state: "CITA_ACCESORIOS", problemaDetalle });
        await pedirAccesorios({ to: from, token: waToken, phoneNumberId });
        return res.sendStatus(200);
      }

      // ── ESTADO: CITA_ACCESORIOS ───────────────────────────
      if (session.state === "CITA_ACCESORIOS") {
        const texto = (userText || "").trim();
        const accesorios = parsearAccesorios(texto);
        const sinSeleccion =
          !accesorios.bateria && !accesorios.cargador && !accesorios.memoria && !accesorios.disco_duro && !accesorios.otros;

        if (sinSeleccion && !/\b0\b/.test(texto)) {
          await send("No pude identificar los accesorios. Escribe números (1-5) o *0* si no trae ninguno.");
          return res.sendStatus(200);
        }

        const { fechaStr, hora } = await siguienteDisponible(db);
        await saveSession(from, {
          state: "CITA_CONFIRMAR",
          accesorios,
          citaFecha: fechaStr,
          citaHora: hora,
        });

        await sendButtons({
          to: from, token: waToken, phoneNumberId,
          body:
            `Tenemos disponible el *${fechaStr}* a las *${hora} hrs* para recibir tu equipo. 📅\n\n` +
            `El precio del *diagnóstico* es de *$350 pesos* y se toma a cuenta si el equipo tiene reparación y la autorizas.\n\n` +
            `¿Deseas agendar la cita para diagnóstico?`,
          buttons: [
            { id: "cita_confirmar_si", title: "✅ Sí, agendar" },
            { id: "cita_confirmar_no", title: "❌ No por ahora" },
          ],
        });
        return res.sendStatus(200);
      }

      // ── HELPER: parsear fecha de cita a SQL ───────────────
      const parseFechaCita = (citaFecha, citaHora) => {
        try {
          const meses = ["enero","febrero","marzo","abril","mayo","junio","julio",
                         "agosto","septiembre","octubre","noviembre","diciembre"];
          const m = citaFecha.match(/(\d+)\s+de\s+(\w+)/);
          if (!m) return null;
          const dia = parseInt(m[1]);
          const mes = meses.indexOf(m[2].toLowerCase());
          const now = new Date(new Date().toLocaleString("en-US", { timeZone: "America/Mexico_City" }));
          const [hh, mm] = citaHora.split(":");
          const dt = new Date(now.getFullYear(), mes, dia, parseInt(hh), parseInt(mm), 0);
          return dt.toISOString().slice(0, 19).replace("T", " ");
        } catch { return null; }
      };

      const registrarCita = async (sessionData, nombreCompletoInput = null) => {
        let nombreCita = sessionData.nombre || "";
        let apellidoCita = sessionData.apellido || "";

        if (nombreCompletoInput) {
          const partes = nombreCompletoInput.trim().split(/\s+/);
          nombreCita = partes[0] || nombreCita;
          apellidoCita = partes.slice(1).join(" ") || apellidoCita;
        }

        const nombreCompleto = `${nombreCita} ${apellidoCita || ""}`.trim();
        const clientCita = await findClientByPhone(db, from);
        let idUsuarioCita = sessionData.idUsuario || clientCita?.id_usuario;
        const correoResumen = sessionData.email || clientCita?.correo || "";

        if (!idUsuarioCita) {
          idUsuarioCita = await createClient(db, {
            nombre: nombreCita || "Cliente",
            apellido: apellidoCita || "N/A",
            correo: correoResumen,
            telefono: from,
          });
        }

        let idDireccionOrden = null;
        if (sessionData.entregaTipo === "domicilio" && sessionData.direccionDomicilio) {
          idDireccionOrden = await crearDireccionDesdeTexto(db, {
            idUsuario: idUsuarioCita,
            direccionTexto: sessionData.direccionDomicilio,
          });
        }

        const fechaCitaSQL = parseFechaCita(sessionData.citaFecha, sessionData.citaHora);
        const idOrden = await crearOrden(db, {
          idCliente: idUsuarioCita,
          idSucursal: sessionData.idSucursal || 1,
          idDireccion: idDireccionOrden,
          descripcion: sessionData.problemaDetalle,
          categoriaProblema: sessionData.tipoProblema || null,
          tipoEquipo: sessionData.tipoProblema || "No determinado",
          marca: sessionData.marca,
          modelo: sessionData.modelo || "No especificado",
          serie: null,
          contrasena: null,
          accesorios: sessionData.accesorios || { bateria: false, cargador: false, memoria: false, disco_duro: false, otros: null },
          fechaCita: fechaCitaSQL,
        });

        await clearSession(from);

        const entregaTxt = `🏪 *Entrega:* ${sessionData.sucursalNombre || "Matriz"}`;
        const accs = [];
        if (sessionData.accesorios?.bateria) accs.push("Batería");
        if (sessionData.accesorios?.cargador) accs.push("Cargador");
        if (sessionData.accesorios?.memoria) accs.push("Memoria RAM");
        if (sessionData.accesorios?.disco_duro) accs.push("Disco duro");
        if (sessionData.accesorios?.otros) accs.push(`Otros: ${sessionData.accesorios.otros}`);
        const accesoriosTxt = accs.length ? accs.join(", ") : "Ninguno";

        await send(
          "📋 *RESUMEN DE SU CITA*\n\n" +
          `Le esperamos este próximo *${sessionData.citaFecha}* a las *${sessionData.citaHora} hrs*\n` +
          `con la computadora o laptop marca: *${sessionData.marca}*\n` +
          `Modelo: *${sessionData.modelo || "No especificado"}*\n\n` +
          `👤 *A nombre de:* ${nombreCompleto}\n` +
          `🧩 *Categoría del problema:* ${sessionData.tipoProblema || "No determinado"}\n` +
          `🔧 *Problema:* ${sessionData.problemaDetalle}\n` +
          `📦 *Accesorios:* ${accesoriosTxt}\n` +
          `${entregaTxt}\n` +
          `🎫 *Folio:* #${idOrden}\n\n` +
          `El precio por el diagnóstico es de *$350 pesos más IVA* _(en caso de requerir factura)_\n` +
          `Aceptamos pago con tarjeta, transferencia electrónica y efectivo. 💳\n\n` +
          (correoResumen ? `📧 Te enviamos confirmación a *${correoResumen}*\n\n` : "") +
          `¡Te esperamos! 🔧\n\n` +
          `━━━━━━━━━━━━━━━━━━━━\n` +
          `Escribe *Hola* si deseas hacer otra consulta.`
        );
      };

      // ── ESTADO: CITA_CONFIRMAR ────────────────────────────
      if (session.state === "CITA_CONFIRMAR") {
        if (interactiveId === "cita_confirmar_no") {
          await saveSession(from, {
            state: "SUBMENU",
            nombre: session.nombre, apellido: session.apellido, idUsuario: session.idUsuario,
          });
          await mostrarSubmenu();
          return res.sendStatus(200);
        }

        if (interactiveId === "cita_confirmar_si") {
          if (session.nombre && session.idUsuario) {
            try {
              await registrarCita({
                ...session,
                entregaTipo: "sucursal",
                idSucursal: session.idSucursal || 1,
                sucursalNombre: session.sucursalNombre || "Matriz",
              });
            } catch (dbErr) {
              logger.error("Error al crear cita directo:", dbErr);
              await send(
                "❌ Ocurrió un error al guardar tu cita 😔\n\n" +
                "Contáctanos directamente:\n" +
                `${SUPPORT_BLOCK}`
              );
            }
            return res.sendStatus(200);
          }

          await saveSession(from, {
            state: "CITA_NOMBRE",
            entregaTipo: "sucursal",
            idSucursal: session.idSucursal || 1,
            sucursalNombre: session.sucursalNombre || "Matriz",
          });
          await send("¿Cuál es tu *nombre completo* (nombre y apellido)? 👤\n_Ejemplo: Juan Pérez García_");
          return res.sendStatus(200);
        }

        // Texto libre sin botón → re-mostrar
        await sendButtons({
          to: from, token: waToken, phoneNumberId,
          body: "¿Confirmas la cita? Por favor presiona uno de los botones 👆",
          buttons: [
            { id: "cita_confirmar_si", title: "✅ Sí, agendar" },
            { id: "cita_confirmar_no", title: "❌ No por ahora" },
          ],
        });
        return res.sendStatus(200);
      }

      // ── ESTADO: CITA_NOMBRE ───────────────────────────────
      if (session.state === "CITA_NOMBRE") {
        if (userText.length < 3) {
          await send("Por favor ingresa tu nombre y apellido completos.");
          return res.sendStatus(200);
        }
        try {
          await registrarCita(
            {
              ...session,
              entregaTipo: "sucursal",
              idSucursal: session.idSucursal || 1,
              sucursalNombre: session.sucursalNombre || "Matriz",
            },
            userText
          );
        } catch (dbErr) {
          logger.error("Error al crear cita:", dbErr);
          await send(
            "❌ Ocurrió un error al guardar tu cita 😔\n\n" +
            "Contáctanos directamente:\n" +
            `${SUPPORT_BLOCK}`
          );
        }
        return res.sendStatus(200);
      }

      // ── ESTADO: SUBMENU ───────────────────────────────────
      if (session.state === "SUBMENU") {
        const textoOpcion = (userText || "").trim().toLowerCase().charAt(0);
        const opcion =
          interactiveId === "sub_a" || textoOpcion === "a" ? "A"
          : interactiveId === "sub_b" || textoOpcion === "b" ? "B"
          : interactiveId === "sub_c" || textoOpcion === "c" ? "C"
          : interactiveId === "sub_d" || textoOpcion === "d" ? "D"
          : null;

        if (opcion === "A") {
          await saveSession(from, { state: "ORDEN_STATUS" });
          await send("Por favor teclea el *número de orden de servicio* o tu *nombre completo* para consultar el estado:");
          return res.sendStatus(200);
        }

        if (opcion === "B") {
          const categorias = await getCategoriasCatalogo(db);
          if (!categorias.length) {
            await clearSession(from);
            await send("📖 Por el momento no hay categorías de servicios disponibles.");
            return res.sendStatus(200);
          }

          const rows = categorias.map((c) => ({
            id: `cat_${c.id_categoria}`,
            title: c.nombre_categoria,
          }));

          await saveSession(from, { state: "CATALOGO_CATEGORIA" });
          await sendList({
            to: from,
            token: waToken,
            phoneNumberId,
            body: "📖 Selecciona una categoría para ver servicios y precios:",
            buttonLabel: "Ver categorías",
            sections: [{ title: "Categorías", rows }],
          });
          return res.sendStatus(200);
        }

        if (opcion === "C") {
          await saveSession(from, { state: "FACTURA_ORDEN" });
          await send("Para solicitar tu factura, teclea el *número de orden de servicio* o tu *nombre completo*:");
          return res.sendStatus(200);
        }

        if (opcion === "D") {
          // FIX #3 — Registrar lead de cotización empresarial en cotizaciones
          try {
            await registrarSolicitudCotizacion(db);
          } catch (e) {
            logger.error("Error al registrar solicitud cotización:", e);
          }

          await clearSession(from);
          await send(
            "Para una *cotización empresarial* contáctanos directamente:\n\n" +
            `${SUPPORT_BLOCK}\n\n` +
            "📍 Av. Paseo de la Constitución 100-int3, Villas del Parque, 76140\n\n" +
            "━━━━━━━━━━━━━━━━━━━━\n" +
            "Escribe *Hola* si deseas hacer otra consulta."
          );
          return res.sendStatus(200);
        }

        // Opción inválida → re-mostrar
        await mostrarSubmenu();
        return res.sendStatus(200);
      }

      // ── ESTADO: ORDEN_STATUS ──────────────────────────────
      if (session.state === "ORDEN_STATUS") {
        try {
          const resultados = await getOrdenStatus(db, userText.trim());
          if (!resultados.length) {
            await clearSession(from);
            await send(
              "No encontramos órdenes con ese dato 😕\n\n" +
              "Verifica el número de folio o nombre. Si necesitas ayuda contáctanos directamente.\n\n" +
              "━━━━━━━━━━━━━━━━━━━━\n" +
              "Escribe *Hola* para hacer otra consulta."
            );
          } else {
            let textoStatus = "🔍 *Estado de tus órdenes:*\n\n";
            for (const r of resultados) {
              const fStr = r.fecha_cita
                ? `📅 Cita: ${new Date(r.fecha_cita).toLocaleDateString("es-MX", { weekday:"long", day:"2-digit", month:"long" })}`
                : r.fecha_inicio
                ? `📅 Ingreso: ${new Date(r.fecha_inicio).toLocaleDateString("es-MX", { day:"2-digit", month:"long", year:"numeric" })}`
                : "";
              textoStatus += `🎫 *Folio #${r.id_orden}*\n`;
              textoStatus += `👤 ${(r.cliente || "").trim()}\n`;
              textoStatus += `📊 Estado: *${r.nombre_estatus}*\n`;
              if (fStr) textoStatus += `${fStr}\n`;
              textoStatus += "\n";
            }
            textoStatus += "━━━━━━━━━━━━━━━━━━━━\nEscribe *Hola* para hacer otra consulta.";
            await clearSession(from);
            await send(textoStatus);
          }
        } catch (e) {
          logger.error("Error al consultar orden:", e);
          await send("Ocurrió un error al consultar. Por favor intenta más tarde.");
        }
        return res.sendStatus(200);
      }

      // ── ESTADO: FACTURA_ORDEN ─────────────────────────────
      if (session.state === "FACTURA_ORDEN") {
        try {
          const resFactura = await getOrdenStatus(db, userText.trim());
          if (!resFactura.length) {
            await clearSession(from);
            await send(
              "No encontramos esa orden 😕\n\n" +
              "Para facturación contáctanos directamente:\n" +
              `${SUPPORT_BLOCK}\n\n` +
              "━━━━━━━━━━━━━━━━━━━━\nEscribe *Hola* para hacer otra consulta."
            );
            return res.sendStatus(200);
          }
          const ordenFact = resFactura[0];
          await saveSession(from, {
            state: "FACTURA_CONFIRMAR_ORDEN",
            idOrdenFactura: ordenFact.id_orden,
            idClienteFactura: ordenFact.id_cliente,
          });
          await sendButtons({
            to: from, token: waToken, phoneNumberId,
            body:
              `¿Esta es tu orden de servicio?\n\n` +
              `🎫 *Folio #${ordenFact.id_orden}*\n` +
              `📊 Estado: ${ordenFact.nombre_estatus}\n` +
              `👤 Cliente: ${(ordenFact.cliente || "").trim()}`,
            buttons: [
              { id: "fact_orden_si", title: "✅ Sí, es esta" },
              { id: "fact_orden_no", title: "❌ No es esta"  },
            ],
          });
        } catch (e) {
          logger.error("Error al buscar orden para factura:", e);
          await send("Ocurrió un error. Por favor intenta más tarde.");
        }
        return res.sendStatus(200);
      }

      // ── ESTADO: FACTURA_CONFIRMAR_ORDEN ───────────────────
      if (session.state === "FACTURA_CONFIRMAR_ORDEN") {
        if (interactiveId === "fact_orden_no") {
          await clearSession(from);
          await send(
            "Para facturación contáctanos directamente:\n\n" +
            `${SUPPORT_BLOCK}\n\n` +
            "━━━━━━━━━━━━━━━━━━━━\nEscribe *Hola* para hacer otra consulta."
          );
          return res.sendStatus(200);
        }
        await saveSession(from, { state: "FACTURA_RFC" });
        await send("Por favor teclea tu *RFC*:\n_Ejemplo: PERJ900101ABC_");
        return res.sendStatus(200);
      }

      // ── ESTADO: FACTURA_RFC ───────────────────────────────
      if (session.state === "FACTURA_RFC") {
        if (userText.length < 12) {
          await send("El RFC no parece válido. Por favor vuelve a teclearlo:\n_Ejemplo: PERJ900101ABC_");
          return res.sendStatus(200);
        }
        await saveSession(from, { state: "FACTURA_RAZON", factRFC: userText.toUpperCase() });
        await send("Teclea tu *Razón Social* (nombre fiscal):\n_Ejemplo: Juan Pérez García / Mi Empresa SA de CV_");
        return res.sendStatus(200);
      }

      // ── ESTADO: FACTURA_RAZON ─────────────────────────────
      if (session.state === "FACTURA_RAZON") {
        await saveSession(from, { state: "FACTURA_PAGO", factRazon: userText });
        await sendButtons({
          to: from, token: waToken, phoneNumberId,
          body: "¿Cuál fue tu *forma de pago*?",
          buttons: [
            { id: "pago_efectivo",      title: "💵 Efectivo"      },
            { id: "pago_transferencia", title: "🏦 Transferencia"  },
            { id: "pago_tarjeta",       title: "💳 Tarjeta"        },
          ],
        });
        return res.sendStatus(200);
      }

      // ── ESTADO: FACTURA_PAGO ──────────────────────────────
      if (session.state === "FACTURA_PAGO") {
        const formasPago = {
          pago_efectivo:      "Efectivo",
          pago_transferencia: "Transferencia electrónica",
          pago_tarjeta:       "Tarjeta",
        };
        const formaPago = formasPago[interactiveId] || userText;
        await saveSession(from, { state: "FACTURA_CSF", factPago: formaPago });
        await send(
          "Adjunta tu *Constancia de Situación Fiscal (CSF)* o teclea tu *dirección fiscal* completa:\n" +
          "_Ejemplo: Calle 5 de Mayo 100, Centro, Querétaro, QRO, CP 76000_"
        );
        return res.sendStatus(200);
      }

// ── ESTADO: FACTURA_CSF ───────────────────────────────
if (session.state === "FACTURA_CSF") {
  await saveSession(from, { state: "FACTURA_CFDI", factCSF: userText });
  await sendList({
    to: from, token: waToken, phoneNumberId,
    body:        "Señálanos el *uso de CFDI*:",
    buttonLabel: "Ver opciones",
    sections: [{
      title: "Uso de CFDI",
      rows: [
        { id: "cfdi_g01",  title: "G01 - Mercancías" },
        { id: "cfdi_g03",  title: "G03 - Gastos gral" },
        { id: "cfdi_i04",  title: "I04 - Equipo" },
        { id: "cfdi_s01",  title: "S01 - Sin efecto" },
        { id: "cfdi_cp01", title: "CP01 - Pagos" },
      ],
    }],
  });
  return res.sendStatus(200);
}

      // ── ESTADO: FACTURA_CFDI ──────────────────────────────
      if (session.state === "FACTURA_CFDI") {
        const cfdiMap = {
          cfdi_g01:  "G01 - Adquisición de mercancias",
          cfdi_g03:  "G03 - Gastos en general",
          cfdi_i04:  "I04 - Equipo de cómputo y accesorios",
          cfdi_s01:  "S01 - Sin efectos fiscales",
          cfdi_cp01: "CP01 - Pagos",
        };
        const usoCFDI = cfdiMap[interactiveId] || userText;
        await saveSession(from, { state: "FACTURA_EMAIL_ENVIO", factCFDI: usoCFDI });
        await send("Teclea el *correo electrónico* al que enviaremos tu factura:");
        return res.sendStatus(200);
      }

      // ── ESTADO: FACTURA_EMAIL_ENVIO ───────────────────────
      // FIX #1 — INSERT real en datosFiscales + UPDATE ordenes.factura = 1
      if (session.state === "FACTURA_EMAIL_ENVIO") {
        const emailReFactura = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailReFactura.test(userText)) {
          await send("El correo no parece válido. Por favor intenta de nuevo.");
          return res.sendStatus(200);
        }
        const factEmail = userText.toLowerCase();

        try {
          let idUsuarioFact = session.idClienteFactura || session.idUsuario || null;

          if (!idUsuarioFact) {
            const clienteFact = await findClientByPhone(db, from);
            idUsuarioFact = clienteFact?.id_usuario || null;
          }

          if (!idUsuarioFact || !session.idOrdenFactura) {
            throw new Error("No se encontró idUsuario o idOrden para facturación");
          }

          await guardarDatosFiscales(db, {
            idUsuario:      idUsuarioFact,
            idOrden:        session.idOrdenFactura,
            rfc:            session.factRFC,
            razonSocial:    session.factRazon,
            correo:         factEmail,
            direccionTexto: session.factCSF,
            usoCfdi:        session.factCFDI,
          });
        } catch (dbErr) {
          logger.error("Error al guardar datos fiscales:", dbErr);
          await send(
            "⚠️ Recibimos tus datos, pero hubo un problema al guardarlos en sistema.\n" +
            "Por favor comparte este mensaje con un asesor para validar tu factura."
          );
          return res.sendStatus(200);
        }

        await clearSession(from);
        await send(
          "✅ *Datos recibidos para facturación:*\n\n" +
          `🎫 Orden: #${session.idOrdenFactura}\n` +
          `📋 RFC: ${session.factRFC}\n` +
          `🏢 Razón Social: ${session.factRazon}\n` +
          `💳 Forma de pago: ${session.factPago}\n` +
          `📂 Uso CFDI: ${session.factCFDI}\n` +
          `📧 Enviar a: ${factEmail}\n\n` +
          `*Te mandaremos tu factura en menos de 24 horas.* ⏱️\n\n` +
          `━━━━━━━━━━━━━━━━━━━━\n` +
          `Escribe *Hola* para hacer otra consulta.`
        );
        return res.sendStatus(200);
      }

      // ── Fallback: estado desconocido → menú ───────────────
      await clearSession(from);
      const client = await findClientByPhone(db, from);
      await saveSession(from, { state: "MENU" });
      await enviarMenuPrincipal({ to: from, nombre: client?.nombre_usuario, token: waToken, phoneNumberId });

    } catch (err) {
      logger.error("Error webhook:", err?.response?.data || err);
      return res.sendStatus(200);
    }

    return res.sendStatus(200);
  }
);