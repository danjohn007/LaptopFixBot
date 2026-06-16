// =========================================================
// 📱 LaptopFixBot – Chatbot de WhatsApp con Firebase Functions
// Flujo Junio 2026 + persistencia completa en MySQL
// =========================================================

import { onRequest } from "firebase-functions/v2/https";
import * as logger from "firebase-functions/logger";
import { defineSecret } from "firebase-functions/params";
import axios from "axios";
import mysql from "mysql2/promise";
import { randomBytes } from "node:crypto";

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

// =========================================================
// 🏢 DATOS DE LAPTOPFIX
// =========================================================
const SUPPORT_PHONE_DISPLAY = "+52 1 442 123 2732";
const BUSINESS_QUOTE_CONTACT_NAME = "Elías Raso";
const BUSINESS_QUOTE_CONTACT_PHONE = "+52 1 442 123 2732";
const RECEPCION_HORARIO = "9:30 a 16:00 hrs, de lunes a viernes";
const LAB_ADDRESS = "Av. Paseo de la Constitución 100-int3, Villas del Parque, 76140, Querétaro, Qro.";
const WAZE_URL = "https://waze.com/ul/h9g8t79f51";
const GMAPS_URL = "https://maps.app.goo.gl/LCekBVt7su8TFnrT8?g_st=iwb";
const ORDER_HELP_URL = "https://laptopfix.com.mx/index.php";
const DEFAULT_BRANCH_NAME = "Matriz";
const BUSINESS_TIME_ZONE = "America/Mexico_City";

const SUPPORT_BLOCK =
  `📞 *${SUPPORT_PHONE_DISPLAY}*\n` +
  `🕘 *Horario de recepción:* ${RECEPCION_HORARIO}\n` +
  `📍 *Taller:* ${LAB_ADDRESS}\n` +
  `🚙 Waze: ${WAZE_URL}\n` +
  `🗺️ Google Maps: ${GMAPS_URL}`;

// =========================================================
// 📚 PROBLEMAS DEL FLUJO DE REGISTRO
// Los problemas corresponden al flujo de registro. El catálogo usa textos del documento y precios de MySQL.
// =========================================================
const SOFTWARE_PROBLEMS = [
  { id: "PROB_SW_LENTO", title: "Equipo lento", description: "No funciona como cuando recién lo compré", value: "Equipo lento; no funciona como cuando recién lo compré" },
  { id: "PROB_SW_VIRUS", title: "Ventanas o virus", description: "Aparecen ventanas o parece tener virus", value: "Aparecen ventanas; parece que tiene virus" },
  { id: "PROB_SW_PROGRAMAS", title: "Instalar programas", description: "Programas, antivirus u otras aplicaciones", value: "Deseo instalar programas o antivirus" },
  { id: "PROB_SW_FORMATEAR", title: "Formatear equipo", description: "Formatear laptop o computadora", value: "Quiero formatear mi laptop o computadora" },
  { id: "PROB_SW_DATOS", title: "Recuperar datos", description: "Recuperar información borrada del disco", value: "Deseo recuperar información borrada de mi disco duro" },
  { id: "PROB_SW_OTRO", title: "Otro problema", description: "Describir otro problema de software", value: null },
];

const HARDWARE_PROBLEMS = [
  { id: "PROB_HW_PANTALLA", title: "Cambiar pantalla", description: "La pantalla se rompió", value: "Se rompió la pantalla y deseo cambiarla" },
  { id: "PROB_HW_TECLADO", title: "Teclado o líquido", description: "Teclado dañado o contacto con líquido", value: "Ya no funciona el teclado o le cayó un líquido" },
  { id: "PROB_HW_RUIDO", title: "Ruido inusual", description: "Hace un ruido que antes no hacía", value: "Tiene un ruido que no hacía antes" },
  { id: "PROB_HW_ACTUALIZAR", title: "Actualizar equipo", description: "Está lento y quiero actualizarlo", value: "Está lenta y quiero actualizarla" },
  { id: "PROB_HW_NEGRA", title: "Pantalla negra", description: "Enciende pero no muestra imagen", value: "Prende pero tiene pantalla negra" },
  { id: "PROB_HW_CAIDA", title: "No prende por caída", description: "Se cayó y dejó de encender", value: "Se cayó y ya no prende" },
  { id: "PROB_HW_RAM", title: "Instalar memoria RAM", description: "Aumentar memoria para mejorar velocidad", value: "Quiero instalar memoria RAM para que sea más rápida" },
  { id: "PROB_HW_OTRO", title: "Otro problema", description: "Describir otro problema de hardware", value: null },
];

// =========================================================
// 📖 CATÁLOGO DEL DOCUMENTO JUNIO 2026
// Los nombres y descripciones son los solicitados en el documento.
// Los importes se resuelven desde catalogo_servicios en MySQL.
// =========================================================
const DOCUMENT_CATALOG = {
  Software: [
    {
      key: "software_general",
      name: "Servicio de software para laptops, desktops, periféricos y equipo de cómputo",
      dbName: "Servicio de software para laptops, desktops, periféricos, equipo de cómputo",
      dbCategory: "Software",
      includeIva: false,
      description: ({ diagnosticPrice }) =>
        `Se toman a cuenta los ${diagnosticPrice || "$350.00"} pagados del diagnóstico.`,
    },
    {
      key: "diagnostico_taller",
      name: "Revisión y diagnóstico en taller",
      dbName: "Revisión y diagnóstico en taller",
      dbCategory: "Software",
      includeIva: true,
      description: () =>
        "Pago por anticipado; se toma a cuenta para el servicio de software. Aceptamos pago con tarjeta, transferencia o efectivo.",
    },
    {
      key: "recoleccion_diagnostico",
      name: "Recolección a domicilio + diagnóstico en taller",
      priceParts: [
        {
          dbName: "Recolección o entrega de laptop en Querétaro (hasta 20 km, área metropolitana de Querétaro)",
          dbCategory: "Software",
        },
        {
          dbName: "Revisión y diagnóstico en taller",
          dbCategory: "Software",
        },
      ],
      includeIva: true,
      description: ({ diagnosticPrice }) =>
        "Hasta 20 km a la redonda en el área metropolitana de Querétaro. " +
        `Los ${diagnosticPrice || "$350.00"} del diagnóstico se toman a cuenta si se autoriza el servicio de software o la reparación de hardware. ` +
        "Kilómetro adicional: +$50.00.",
    },
    {
      key: "recoleccion_entrega",
      name: "Recolección o entrega de laptop en Querétaro",
      dbName: "Recolección o entrega de laptop en Querétaro (hasta 20 km, área metropolitana de Querétaro)",
      dbCategory: "Software",
      includeIva: true,
      description: () =>
        "Hasta 20 km en el área metropolitana de Querétaro. No incluye reparación, refacciones ni diagnóstico. Kilómetro adicional: +$50.00.",
    },
    {
      key: "software_domicilio",
      name: "Servicio de solución de software a domicilio",
      dbName: "Servicio de solución de software a domicilio, incluye revisión, diagnóstico y solución (hasta 20 km, área metropolitana de Querétaro)",
      dbCategory: "Software",
      includeIva: true,
      description: () =>
        "Incluye revisión, diagnóstico y solución hasta 20 km en el área metropolitana de Querétaro. No incluye reparación de hardware ni piezas de repuesto. Kilómetro adicional: +$50.00.",
    },
  ],
  Hardware: [
    {
      key: "disco_duro",
      name: "Disco duro",
      dbName: "Disco duro",
      dbCategory: "Hardware",
      includeIva: true,
      description: ({ diagnosticPrice }) =>
        "Cambio de disco duro mecánico (HDD) a disco de estado sólido (SSD). No incluye el precio del SSD nuevo. Incluye respaldo de información. " +
        `Se toman a cuenta los ${diagnosticPrice || "$350.00"} pagados del diagnóstico.`,
    },
    {
      key: "mantenimiento_preventivo",
      name: "Mantenimiento preventivo",
      dbName: "Mantenimiento preventivo",
      dbCategory: "Hardware",
      includeIva: true,
      description: ({ diagnosticPrice }) =>
        "Mantenimiento preventivo físico del hardware de laptop, limpieza interna de CPU y sistema de enfriamiento, y reforzamiento de pasta térmica. " +
        `Se toman a cuenta los ${diagnosticPrice || "$350.00"} pagados del diagnóstico.`,
    },
    {
      key: "cambio_pantalla",
      name: "Cambio de pantalla (display) de laptop",
      dbName: "Cambio de pantalla (display) de laptop",
      dbCategory: "Hardware",
      includeIva: true,
      description: ({ diagnosticPrice }) =>
        "Cambio de display; no incluye el precio de la pantalla de repuesto. Incluye mantenimiento preventivo del hardware del equipo. " +
        `Se toman a cuenta los ${diagnosticPrice || "$350.00"} pagados del diagnóstico.`,
    },
    {
      key: "cambio_bateria",
      name: "Cambio de batería",
      dbName: "Cambio de batería",
      dbCategory: "Hardware",
      includeIva: true,
      description: ({ diagnosticPrice }) =>
        "Cambio de batería; no incluye el precio de la batería de repuesto. Incluye mantenimiento preventivo del hardware del equipo. " +
        `Se toman a cuenta los ${diagnosticPrice || "$350.00"} pagados del diagnóstico.`,
    },
    {
      key: "reparacion_hardware_taller",
      name: "Reparación de hardware en taller",
      dbName: "Reparación de hardware en taller",
      dbCategory: "Hardware",
      includeIva: true,
      description: ({ diagnosticPrice }) =>
        "Reparación a nivel componente de tarjetas madre, puertos USB, ventiladores del sistema de enfriamiento y cambio de teclado. No incluye piezas de repuesto. " +
        `Se toman a cuenta los ${diagnosticPrice || "$350.00"} pagados del diagnóstico.`,
    },
    {
      key: "hardware_domicilio",
      name: "Servicio de hardware a domicilio",
      dbName: "Servicio de hardware a domicilio (hasta 20 km, área metropolitana de Querétaro)",
      dbCategory: "Hardware",
      includeIva: true,
      description: () =>
        "Servicio hasta 20 km en el área metropolitana de Querétaro. No incluye piezas de repuesto. Kilómetro adicional: +$50.00.",
    },
  ],
};

// =========================================================
// 🗄️ CONEXIÓN A MYSQL
// =========================================================
let pool = null;
let initializeTablesPromise = null;

function getPool(cfg) {
  if (!pool) {
    pool = mysql.createPool({
      host: cfg.DB_HOST,
      user: cfg.DB_USER,
      password: cfg.DB_PASSWORD,
      database: cfg.DB_NAME,
      waitForConnections: true,
      connectionLimit: 5,
      queueLimit: 0,
      timezone: "Z",
      dateStrings: true,
      charset: "utf8mb4",
    });
  }
  return pool;
}

async function ensureBotTables(db) {
  if (!initializeTablesPromise) {
    initializeTablesPromise = Promise.all([
      db.execute(`
        CREATE TABLE IF NOT EXISTS bot_sessions (
          phone      VARCHAR(20) NOT NULL PRIMARY KEY,
          data       JSON NOT NULL,
          updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                     ON UPDATE CURRENT_TIMESTAMP
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
      `),
      db.execute(`
        CREATE TABLE IF NOT EXISTS bot_processed_messages (
          message_id VARCHAR(191) NOT NULL PRIMARY KEY,
          phone      VARCHAR(20) DEFAULT NULL,
          processed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
      `),
    ]).catch((error) => {
      initializeTablesPromise = null;
      throw error;
    });
  }
  await initializeTablesPromise;
}

// =========================================================
// 💾 SESIONES E IDEMPOTENCIA
// =========================================================
async function getSession(db, phone) {
  const [rows] = await db.execute(
    "SELECT data FROM bot_sessions WHERE phone = ? LIMIT 1",
    [phone]
  );
  if (!rows.length) return null;
  const raw = rows[0].data;
  if (raw !== null && typeof raw === "object") return raw;
  try {
    return JSON.parse(raw);
  } catch {
    return null;
  }
}

async function setSession(db, phone, data) {
  await db.execute(
    `INSERT INTO bot_sessions (phone, data) VALUES (?, ?)
     ON DUPLICATE KEY UPDATE data = VALUES(data)`,
    [phone, JSON.stringify(data)]
  );
}

async function clearSession(db, phone) {
  await db.execute("DELETE FROM bot_sessions WHERE phone = ?", [phone]);
}

async function registerMessageOnce(db, messageId, phone) {
  if (!messageId) return true;
  const [result] = await db.execute(
    "INSERT IGNORE INTO bot_processed_messages (message_id, phone) VALUES (?, ?)",
    [messageId, phone]
  );
  return result.affectedRows === 1;
}

// =========================================================
// 💬 WHATSAPP CLOUD API
// =========================================================
const GRAPH_API_VERSION = "v25.0";
const WHATSAPP_REQUEST_TIMEOUT_MS = 15000;
const WHATSAPP_MAX_ATTEMPTS = 3;

const WA_API = (phoneNumberId) =>
  `https://graph.facebook.com/${GRAPH_API_VERSION}/${phoneNumberId}/messages`;

const waHeaders = (token) => ({
  Authorization: `Bearer ${token}`,
  "Content-Type": "application/json",
});

function wait(ms) {
  return new Promise((resolve) => setTimeout(resolve, ms));
}

function getMetaErrorDetails(error) {
  const metaError = error?.response?.data?.error || {};
  return {
    status: error?.response?.status || null,
    code: metaError.code ?? null,
    subcode: metaError.error_subcode ?? null,
    type: metaError.type ?? null,
    isTransient: metaError.is_transient === true,
    message: metaError.message || error?.message || "Error desconocido",
    fbtraceId: metaError.fbtrace_id ?? null,
    requestId: error?.response?.headers?.["x-fb-request-id"] ?? null,
  };
}

function shouldRetryWhatsAppRequest(error) {
  const details = getMetaErrorDetails(error);
  return (
    details.isTransient ||
    details.status === 408 ||
    details.status === 429 ||
    (details.status !== null && details.status >= 500)
  );
}

async function postWhatsAppMessage({ phoneNumberId, token, payload }) {
  let lastError = null;

  for (let attempt = 1; attempt <= WHATSAPP_MAX_ATTEMPTS; attempt += 1) {
    try {
      const response = await axios.post(
        WA_API(phoneNumberId),
        payload,
        {
          headers: waHeaders(token),
          timeout: WHATSAPP_REQUEST_TIMEOUT_MS,
        }
      );

      if (attempt > 1) {
        logger.info("[WHATSAPP] Mensaje enviado después de reintento", {
          attempt,
          recipient: payload.to,
          messageType: payload.type,
        });
      }

      return response;
    } catch (error) {
      lastError = error;
      const details = getMetaErrorDetails(error);
      const retry = shouldRetryWhatsAppRequest(error);

      // Nunca se registra el objeto completo de Axios porque contiene
      // el encabezado Authorization con el token de WhatsApp.
      logger.warn("[WHATSAPP] Falló el envío", {
        attempt,
        maxAttempts: WHATSAPP_MAX_ATTEMPTS,
        recipient: payload.to,
        messageType: payload.type,
        retry,
        ...details,
      });

      if (!retry || attempt === WHATSAPP_MAX_ATTEMPTS) {
        throw error;
      }

      // Espera progresiva: 1 s antes del segundo intento y 2 s antes del tercero.
      await wait(1000 * (2 ** (attempt - 1)));
    }
  }

  throw lastError || new Error("No fue posible enviar el mensaje a WhatsApp.");
}

async function sendText({ to, text, token, phoneNumberId }) {
  await postWhatsAppMessage({
    phoneNumberId,
    token,
    payload: {
      messaging_product: "whatsapp",
      to,
      type: "text",
      text: { body: text, preview_url: false },
    },
  });
}

async function sendButtons({ to, body, buttons, token, phoneNumberId }) {
  await postWhatsAppMessage({
    phoneNumberId,
    token,
    payload: {
      messaging_product: "whatsapp",
      to,
      type: "interactive",
      interactive: {
        type: "button",
        body: { text: body },
        action: {
          buttons: buttons.slice(0, 3).map((button) => ({
            type: "reply",
            reply: {
              id: button.id,
              title: button.title.slice(0, 20),
            },
          })),
        },
      },
    },
  });
}

async function sendList({ to, body, buttonLabel, sections, token, phoneNumberId }) {
  await postWhatsAppMessage({
    phoneNumberId,
    token,
    payload: {
      messaging_product: "whatsapp",
      to,
      type: "interactive",
      interactive: {
        type: "list",
        body: { text: body },
        action: {
          button: buttonLabel.slice(0, 20),
          sections: sections.map((section) => ({
            title: section.title.slice(0, 24),
            rows: section.rows.map((row) => ({
              id: row.id,
              title: row.title.slice(0, 24),
              ...(row.description
                ? { description: row.description.slice(0, 72) }
                : {}),
            })),
          })),
        },
      },
    },
  });
}

// =========================================================
// 🧰 UTILIDADES
// =========================================================
function normalizeText(value = "") {
  return String(value)
    .normalize("NFD")
    .replace(/\p{Diacritic}/gu, "")
    .toLowerCase()
    .trim()
    .replace(/\s+/g, " ");
}

function normalizePhone(value = "") {
  const digits = String(value).replace(/\D/g, "");
  return digits.length > 10 ? digits.slice(-10) : digits;
}

function cleanText(value, maxLength = 500) {
  return String(value ?? "").trim().replace(/\s+/g, " ").slice(0, maxLength);
}

function isValidEmail(value) {
  return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(String(value).trim()) && String(value).trim().length <= 70;
}

function isValidRfc(value) {
  return /^[A-ZÑ&]{3,4}\d{6}[A-Z0-9]{3}$/.test(String(value).trim().toUpperCase());
}

function isYes(text, interactiveId = "") {
  const normalized = normalizeText(text);
  return interactiveId === "YES" || interactiveId.endsWith("_SI") || ["si", "s", "1", "confirmar", "acepto"].includes(normalized);
}

function isNo(text, interactiveId = "") {
  const normalized = normalizeText(text);
  return interactiveId === "NO" || interactiveId.endsWith("_NO") || ["no", "n", "2", "cancelar"].includes(normalized);
}

function normalizeOptionalAnswer(value, maxLength = 100) {
  const cleaned = cleanText(value, maxLength);
  const normalized = normalizeText(cleaned);
  const emptyValues = [
    "no se", "n/a", "na", "no aplica", "sin dato", "ninguno", "ninguna",
  ];
  return emptyValues.includes(normalized) ? "N/A" : cleaned;
}

function yesNoText(value) {
  return value ? "SÍ" : "NO";
}

function splitFullName(fullName) {
  const parts = cleanText(fullName, 260).split(" ").filter(Boolean);
  if (parts.length === 1) {
    return { nombre: parts[0], paterno: null, materno: null };
  }
  if (parts.length === 2) {
    return { nombre: parts[0], paterno: parts[1], materno: null };
  }
  return {
    nombre: parts.slice(0, -2).join(" ").slice(0, 70),
    paterno: parts.at(-2).slice(0, 120),
    materno: parts.at(-1).slice(0, 70),
  };
}

function generateOrderToken() {
  return randomBytes(16).toString("hex");
}

function parseIncomingMessage(msg) {
  let userText = "";
  let interactiveId = "";

  if (msg.type === "text") {
    userText = msg.text?.body?.trim() || "";
  } else if (msg.type === "interactive") {
    if (msg.interactive?.type === "button_reply") {
      interactiveId = msg.interactive.button_reply?.id || "";
      userText = msg.interactive.button_reply?.title || "";
    } else if (msg.interactive?.type === "list_reply") {
      interactiveId = msg.interactive.list_reply?.id || "";
      userText = msg.interactive.list_reply?.title || "";
    }
  }

  return { userText, interactiveId };
}

function dateKeyFromUtcDate(date) {
  return `${date.getUTCFullYear()}-${String(date.getUTCMonth() + 1).padStart(2, "0")}-${String(date.getUTCDate()).padStart(2, "0")}`;
}

function getMexicoTodayParts() {
  const parts = new Intl.DateTimeFormat("en-CA", {
    timeZone: BUSINESS_TIME_ZONE,
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
  }).formatToParts(new Date());

  const map = Object.fromEntries(parts.map((part) => [part.type, part.value]));
  return {
    year: Number(map.year),
    month: Number(map.month),
    day: Number(map.day),
  };
}

function addCalendarDays(dateKey, days) {
  const [year, month, day] = dateKey.split("-").map(Number);
  return dateKeyFromUtcDate(new Date(Date.UTC(year, month - 1, day + days)));
}

function weekdayForDateKey(dateKey) {
  const [year, month, day] = dateKey.split("-").map(Number);
  return new Date(Date.UTC(year, month - 1, day)).getUTCDay();
}

function formatSpanishDate(dateKey) {
  const [year, month, day] = dateKey.split("-").map(Number);
  return new Intl.DateTimeFormat("es-MX", {
    timeZone: "UTC",
    weekday: "long",
    day: "numeric",
    month: "long",
    year: "numeric",
  }).format(new Date(Date.UTC(year, month - 1, day)));
}

function formatDbDateTime(value) {
  if (!value) return "Sin fecha registrada";
  const raw = String(value).replace("T", " ").slice(0, 19);
  const [date, time = ""] = raw.split(" ");
  return `${formatSpanishDate(date)}${time ? ` a las ${time.slice(0, 5)} hrs` : ""}`;
}

function formatMoney(value) {
  const number = Number(value || 0);
  return new Intl.NumberFormat("es-MX", {
    style: "currency",
    currency: "MXN",
  }).format(number);
}

function getProblemBySelection(category, interactiveId, userText) {
  const collection = category === "Software" ? SOFTWARE_PROBLEMS : HARDWARE_PROBLEMS;
  const byId = collection.find((item) => item.id === interactiveId);
  if (byId) return byId;

  const normalized = normalizeText(userText);
  const numericIndex = Number.parseInt(normalized, 10);
  if (Number.isInteger(numericIndex) && numericIndex >= 1 && numericIndex <= collection.length) {
    return collection[numericIndex - 1];
  }

  return collection.find((item) =>
    normalizeText(item.title) === normalized || normalizeText(item.value || "") === normalized
  ) || null;
}

function parseRegimenCodes(raw) {
  return String(raw || "")
    .split(",")
    .map((value) => value.trim())
    .filter(Boolean);
}

function normalizeCatalogValue(value = "") {
  return normalizeText(value).replace(/[^a-z0-9ñ ]/g, "");
}

// El catálogo oficial se relaciona únicamente por nombre y categoría exactos.
// No se usan alias ni IDs heredados para evitar tomar precios de servicios antiguos.
function findCatalogSource(rows, { dbName, dbCategory } = {}) {
  const expectedName = normalizeCatalogValue(dbName);
  const expectedCategory = normalizeCatalogValue(dbCategory);

  if (!expectedName) return null;

  return rows.find((row) => {
    const rowName = normalizeCatalogValue(row.nombre_servicio);
    const rowCategory = normalizeCatalogValue(row.nombre_categoria);
    return Number(row.estatus) === 1 &&
      rowName === expectedName &&
      (!expectedCategory || rowCategory === expectedCategory);
  }) || null;
}

function catalogPriceFromSource(source) {
  if (!source) return null;
  const price = Number(source.precio);
  return Number.isFinite(price) && price >= 0 ? price : null;
}

function resolveDocumentCatalogItem(item, rows, diagnosticPrice) {
  if (Array.isArray(item.priceParts) && item.priceParts.length) {
    const partSources = item.priceParts.map((part) => findCatalogSource(rows, part));
    const partPrices = partSources.map(catalogPriceFromSource);
    const allPricesAvailable = partPrices.every((value) => value !== null);
    const totalPrice = allPricesAvailable
      ? partPrices.reduce((total, value) => total + value, 0)
      : null;

    return {
      ...item,
      price: totalPrice,
      pricePartsResolved: partPrices,
      sourceIds: partSources.filter(Boolean).map((source) => source.id_servicio),
      description: item.description({
        diagnosticPrice: diagnosticPrice !== null ? formatMoney(diagnosticPrice) : null,
      }),
    };
  }

  const source = findCatalogSource(rows, item);
  return {
    ...item,
    price: catalogPriceFromSource(source),
    sourceIds: source ? [source.id_servicio] : [],
    description: item.description({
      diagnosticPrice: diagnosticPrice !== null ? formatMoney(diagnosticPrice) : null,
    }),
  };
}

function formatCatalogPrice(service) {
  if (Array.isArray(service.pricePartsResolved) && service.pricePartsResolved.length === 2) {
    const [first, second] = service.pricePartsResolved;
    if (first !== null && second !== null && service.price !== null) {
      return `${formatMoney(first)} + ${formatMoney(second)} = ${formatMoney(service.price)}`;
    }
  }

  return service.price !== null ? formatMoney(service.price) : "Precio por confirmar";
}

function buildCatalogMessages(category, services) {
  const icon = category === "Software" ? "💻" : "🧰";
  const heading = category === "Software"
    ? `${icon} *SERVICIOS DE SOFTWARE*`
    : `${icon} *SERVICIO DE REPARACIÓN DE HARDWARE*`;
  const footer =
    "💬 ¿Quieres otra categoría? Escribe *catálogo* o *catalogo*.\n" +
    "Escribe *hola* para volver al menú principal.";

  const items = services.map((service) => {
    const ivaText = service.includeIva ? " + IVA" : "";
    const priceText = formatCatalogPrice(service);
    return `• *${service.name}* — ${priceText}${ivaText}\n${service.description}`;
  });

  const messages = [];
  let current = `${heading}\n\n`;

  for (const item of items) {
    const addition = `${item}\n\n`;
    if ((current + addition + footer).length > 3800 && current !== `${heading}\n\n`) {
      messages.push(current.trimEnd());
      current = `${heading} _(continuación)_\n\n${addition}`;
    } else {
      current += addition;
    }
  }

  current += footer;
  messages.push(current);
  return messages;
}

// =========================================================
// 🔎 CONSULTAS AUXILIARES A LA BASE DE DATOS
// =========================================================
async function getCatalogServices(db, categoryName) {
  const templates = DOCUMENT_CATALOG[categoryName];
  if (!templates) return [];

  const [rows] = await db.execute(
    `SELECT cs.id_servicio, cs.nombre_servicio, cs.descripcion_servicio,
            cs.precio, cs.palabras_clave, cs.id_categoria, cs.estatus,
            c.nombre_categoria
       FROM catalogo_servicios cs
       INNER JOIN categorias_servicios c
               ON c.id_categoria = cs.id_categoria
      WHERE cs.estatus = 1
        AND c.estatus = 1
        AND LOWER(TRIM(c.nombre_categoria)) IN ('software', 'hardware')
      ORDER BY c.nombre_categoria, cs.id_servicio ASC`
  );

  const diagnosticSource = findCatalogSource(rows, {
    dbName: "Revisión y diagnóstico en taller",
    dbCategory: "Software",
  });
  const diagnosticPrice = catalogPriceFromSource(diagnosticSource);

  return templates.map((item) =>
    resolveDocumentCatalogItem(item, rows, diagnosticPrice)
  );
}

async function getDiagnosticService(db) {
  const [rows] = await db.execute(
    `SELECT cs.id_servicio, cs.nombre_servicio, cs.descripcion_servicio, cs.precio
       FROM catalogo_servicios cs
       INNER JOIN categorias_servicios c
               ON c.id_categoria = cs.id_categoria
      WHERE cs.estatus = 1
        AND c.estatus = 1
        AND LOWER(TRIM(c.nombre_categoria)) = 'software'
        AND LOWER(TRIM(cs.nombre_servicio)) = LOWER(TRIM(?))
      ORDER BY cs.id_servicio ASC
      LIMIT 1`,
    ["Revisión y diagnóstico en taller"]
  );

  if (!rows.length) return null;

  const service = rows[0];
  const price = Number(service.precio);
  if (!Number.isFinite(price) || price < 0) {
    throw new Error(
      `El servicio de diagnóstico #${service.id_servicio} no tiene un precio válido en catalogo_servicios.`
    );
  }

  return { ...service, precio: price };
}
async function getBranch(db) {
  const [rows] = await db.execute(
    `SELECT s.id_sucursal, s.nombre_sucursal, s.telefono,
            d.calle, d.num_ext, d.num_int, d.colonia, d.cp,
            d.latitud, d.longitud
       FROM sucursales s
       LEFT JOIN direcciones d ON d.id_direccion = s.id_direccion
      WHERE s.estatus = 1
      ORDER BY CASE WHEN s.nombre_sucursal = ? THEN 0 ELSE 1 END,
               s.id_sucursal ASC
      LIMIT 1`,
    [DEFAULT_BRANCH_NAME]
  );

  if (!rows.length) {
    throw new Error("No existe una sucursal activa en la base de datos.");
  }
  return rows[0];
}

async function getStatusId(db, name, fallback) {
  const [rows] = await db.execute(
    "SELECT id_estatus FROM estatus WHERE nombre_estatus = ? AND estatus = 1 LIMIT 1",
    [name]
  );
  return rows[0]?.id_estatus ?? fallback;
}

async function getOrderTypeId(db, name, fallback) {
  const [rows] = await db.execute(
    "SELECT id_tipo_orden FROM tipo_ordenServico WHERE TRIM(nombre_tipo_orden) = ? AND estatus = 1 LIMIT 1",
    [name]
  );
  return rows[0]?.id_tipo_orden ?? fallback;
}

async function getClientProfileId(db) {
  const [rows] = await db.execute(
    "SELECT id_perfil FROM perfiles WHERE nombre_perfil = 'Cliente' AND estatus = 1 LIMIT 1"
  );
  return rows[0]?.id_perfil ?? 8;
}

async function getInternetSourceId(db) {
  const [rows] = await db.execute(
    "SELECT id_fuente FROM tipo_fuente WHERE tipo_fuente = 'Internet' AND estatus = 1 LIMIT 1"
  );
  return rows[0]?.id_fuente ?? 1;
}

async function findOrCreateClient(connection, { fullName, email, phone, branchId }) {
  const profileId = await getClientProfileId(connection);
  const sourceId = await getInternetSourceId(connection);
  const normalizedPhone = normalizePhone(phone);
  const names = splitFullName(fullName);

  const [existingRows] = await connection.execute(
    `SELECT id_usuario
       FROM usuarios
      WHERE telefono = ? AND id_perfil = ?
      ORDER BY id_usuario DESC
      LIMIT 1`,
    [normalizedPhone, profileId]
  );

  if (existingRows.length) {
    const userId = existingRows[0].id_usuario;
    await connection.execute(
      `UPDATE usuarios
          SET nombre_usuario = ?,
              ap_paterno = ?,
              ap_materno = ?,
              correo = ?,
              id_sucursal = COALESCE(id_sucursal, ?),
              id_fuente = COALESCE(id_fuente, ?),
              estatus = 1
        WHERE id_usuario = ?`,
      [names.nombre, names.paterno, names.materno, email, branchId, sourceId, userId]
    );
    return userId;
  }

  const [result] = await connection.execute(
    `INSERT INTO usuarios
      (nombre_usuario, ap_paterno, ap_materno, telefono, contrasena,
       correo, imagen_url, puntos, id_sucursal, id_perfil,
       fecha_registro, estatus, id_fuente)
     VALUES (?, ?, ?, ?, NULL, ?, 'profile_pic.png', 0, ?, ?, NOW(), 1, ?)`,
    [names.nombre, names.paterno, names.materno, normalizedPhone, email, branchId, profileId, sourceId]
  );
  return result.insertId;
}

async function getAvailableSlots(db, branchId, limit = 3) {
  const today = getMexicoTodayParts();
  const todayKey = `${today.year}-${String(today.month).padStart(2, "0")}-${String(today.day).padStart(2, "0")}`;
  const firstDate = addCalendarDays(todayKey, 1);
  const lastDate = addCalendarDays(todayKey, 30);

  const [bookedRows] = await db.execute(
    `SELECT fecha_cita
       FROM ordenes
      WHERE id_sucursal = ?
        AND estatus = 1
        AND fecha_cita >= ?
        AND fecha_cita < ?`,
    [branchId, `${firstDate} 00:00:00`, `${addCalendarDays(lastDate, 1)} 00:00:00`]
  );

  const booked = new Set(
    bookedRows
      .map((row) => String(row.fecha_cita || "").slice(0, 16))
      .filter(Boolean)
  );

  const times = ["10:00", "12:00", "15:00"];
  const slots = [];

  for (let offset = 1; offset <= 30 && slots.length < limit; offset += 1) {
    const date = addCalendarDays(todayKey, offset);
    const weekday = weekdayForDateKey(date);
    if (weekday === 0 || weekday === 6) continue;

    for (const time of times) {
      const key = `${date} ${time}`;
      if (!booked.has(key)) {
        slots.push({
          date,
          time,
          db: `${date} ${time}:00`,
          label: `${formatSpanishDate(date)} a las ${time} hrs`,
        });
      }
      if (slots.length >= limit) break;
    }
  }

  return slots;
}

async function findOwnedOrder(db, orderId, phone) {
  const normalizedPhone = normalizePhone(phone);
  const [rows] = await db.execute(
    `SELECT o.id_orden, o.id_cliente, o.descripcion, o.indicaciones,
            o.fecha_inicio, o.fecha_cita, o.fecha_fin, o.factura,
            e.nombre_estatus,
            s.nombre_sucursal,
            de.tipo_equipo, de.marca, de.modelo, de.serie,
            (
              SELECT le.descripcion
                FROM logestatus le
               WHERE le.id_orden = o.id_orden
               ORDER BY le.fecha DESC, le.id_log DESC
               LIMIT 1
            ) AS ultimo_movimiento
       FROM ordenes o
       INNER JOIN usuarios u ON u.id_usuario = o.id_cliente
       LEFT JOIN estatus e ON e.id_estatus = o.id_estatus_seguimiento
       LEFT JOIN sucursales s ON s.id_sucursal = o.id_sucursal
       LEFT JOIN datos_equipo de ON de.id_orden = o.id_orden
      WHERE o.id_orden = ?
        AND u.telefono = ?
        AND o.estatus <> 0
      LIMIT 1`,
    [orderId, normalizedPhone]
  );
  return rows[0] || null;
}

async function getCompatibleCfdiUses(db, regimeCode) {
  const [rows] = await db.execute(
    `SELECT id_cfdi, nombre_cfdi, regimenFiscalReceptor
       FROM uso_cfdi
      WHERE estatus = 1
      ORDER BY id_cfdi ASC`
  );

  return rows.filter((row) => {
    const allowed = parseRegimenCodes(row.regimenFiscalReceptor);
    return allowed.length === 0 || allowed.includes(String(regimeCode));
  });
}

// =========================================================
// 📨 MENSAJES DE NAVEGACIÓN
// =========================================================
async function showMainMenu(ctx) {
  await ctx.sendList({
    body:
      "¡Hola! Yo soy *LapBotFix* y estoy diseñado para ayudarte a reparar tu laptop, " +
      "agendar una cita en nuestro laboratorio, revisar precios o solicitar una factura.\n\n" +
      "¿Hoy cómo puedo apoyarte?",
    buttonLabel: "Ver opciones",
    sections: [
      {
        title: "Menú principal",
        rows: [
          { id: "MENU_CATALOGO", title: "1. Ver catálogo", description: "Servicios y precios" },
          { id: "MENU_REGISTRO", title: "2. Registrar equipo", description: "Agendar diagnóstico" },
          { id: "MENU_ESTATUS", title: "3. Mis reparaciones", description: "Consultar una orden" },
          { id: "MENU_GESTIONES", title: "4. Factura y ayuda", description: "Factura, cotización o agente" },
        ],
      },
    ],
  });
  await setSession(ctx.db, ctx.from, { state: "MENU" });
}

async function showCatalogMenu(ctx, previousSession = null, returnState = null) {
  const preserved = previousSession ? { ...previousSession } : {};
  await ctx.sendList({
    body: "📖 Selecciona una categoría para ver los servicios y precios:",
    buttonLabel: "Ver categorías",
    sections: [
      {
        title: "Catálogo",
        rows: [
          { id: "CAT_SOFTWARE", title: "Software", description: "Servicios de software" },
          { id: "CAT_HARDWARE", title: "Hardware", description: "Reparación y mantenimiento" },
        ],
      },
    ],
  });
  await setSession(ctx.db, ctx.from, {
    ...preserved,
    state: "CATALOGO_MENU",
    returnState: returnState || preserved.returnState || null,
  });
}

async function showCatalogCategory(ctx, session, category) {
  const services = await getCatalogServices(ctx.db, category);

  if (!services.length) {
    await ctx.send(
      `No encontré servicios activos en la categoría *${category}* dentro de la base de datos. ` +
      `Puedes comunicarte al ${SUPPORT_PHONE_DISPLAY} para recibir apoyo.`
    );
  } else {
    const messages = buildCatalogMessages(category, services);
    for (const message of messages) {
      await ctx.send(message);
    }
  }

  const returnToAppointment = session.returnState === "REGISTRO_DECISION_CITA";
  await ctx.sendButtons({
    body: "¿Qué deseas hacer ahora?",
    buttons: [
      { id: "CAT_AGAIN", title: "Otra categoría" },
      returnToAppointment
        ? { id: "CAT_RETURN", title: "Volver a la cita" }
        : { id: "CAT_MENU", title: "Menú principal" },
    ],
  });

  await setSession(ctx.db, ctx.from, { ...session, state: "CATALOGO_MENU" });
}

async function showManagementMenu(ctx) {
  await ctx.sendList({
    body: "Selecciona la gestión que necesitas:",
    buttonLabel: "Ver opciones",
    sections: [
      {
        title: "Factura y ayuda",
        rows: [
          { id: "GEST_FACTURA", title: "Solicitar factura", description: "Registrar datos fiscales" },
          { id: "GEST_COTIZACION", title: "Cotización empresa", description: "Contacto y ubicación" },
          { id: "GEST_AGENTE", title: "Contactar un agente", description: "Teléfono y ubicación" },
        ],
      },
    ],
  });
  await setSession(ctx.db, ctx.from, { state: "GESTIONES_MENU" });
}

async function showNoAppointmentMenu(ctx) {
  await ctx.sendList({
    body: "No hay problema. ¿Con qué opción deseas continuar?",
    buttonLabel: "Elegir opción",
    sections: [
      {
        title: "Otras opciones",
        rows: [
          { id: "NO_CITA_ESTATUS", title: "A. Estado de mi orden", description: "Consultar una reparación" },
          { id: "NO_CITA_CATALOGO", title: "B. Informes y precios", description: "Ir al catálogo" },
          { id: "NO_CITA_FACTURA", title: "C. Solicitar factura", description: "Registrar datos fiscales" },
          { id: "NO_CITA_COTIZA", title: "D. Cotización empresa", description: "Contacto y ubicación" },
        ],
      },
    ],
  });
  await setSession(ctx.db, ctx.from, { state: "POST_NO_CITA" });
}

// =========================================================
// 📝 FLUJO DE REGISTRO Y CITA
// =========================================================
async function startRegistration(ctx) {
  await ctx.send("💻 ¿Qué marca es tu laptop o computadora?");
  await setSession(ctx.db, ctx.from, { state: "REGISTRO_MARCA" });
}

async function askEquipmentType(ctx, session) {
  await ctx.sendList({
    body: "💻 ¿Qué tipo de equipo vas a llevar al taller?",
    buttonLabel: "Elegir equipo",
    sections: [
      {
        title: "Tipo de equipo",
        rows: [
          { id: "EQ_LAPTOP", title: "Laptop", description: "Computadora portátil" },
          { id: "EQ_DESKTOP", title: "Desktop", description: "Computadora de escritorio" },
          { id: "EQ_ALL_IN_ONE", title: "All in One", description: "Equipo todo en uno" },
          { id: "EQ_OTRO", title: "Otro equipo", description: "Especificar otro tipo" },
        ],
      },
    ],
  });
  await setSession(ctx.db, ctx.from, { ...session, state: "REGISTRO_TIPO_EQUIPO" });
}

async function finalizeAppointmentRegistration(ctx, session) {
  const result = await createAppointment(ctx, session);
  if (result) {
    await sendAppointmentSummary(ctx, session, result);
  }
}

async function askProblemCategory(ctx, session) {
  await ctx.sendList({
    body: "¿Qué tipo de problema presenta tu equipo de cómputo o laptop?",
    buttonLabel: "Elegir tipo",
    sections: [
      {
        title: "Tipo de problema",
        rows: [
          { id: "REG_CAT_SOFTWARE", title: "Software", description: "Sistema, virus, programas o datos" },
          { id: "REG_CAT_HARDWARE", title: "Hardware", description: "Pantalla, teclado, batería o piezas" },
        ],
      },
    ],
  });
  await setSession(ctx.db, ctx.from, { ...session, state: "REGISTRO_CATEGORIA" });
}

async function askSpecificProblem(ctx, session, category) {
  const problems = category === "Software" ? SOFTWARE_PROBLEMS : HARDWARE_PROBLEMS;
  await ctx.sendList({
    body: `Selecciona el problema de *${category}* que presenta tu equipo:`,
    buttonLabel: "Ver problemas",
    sections: [
      {
        title: category,
        rows: problems.map(({ id, title, description }) => ({ id, title, description })),
      },
    ],
  });
  await setSession(ctx.db, ctx.from, {
    ...session,
    state: "REGISTRO_PROBLEMA",
    problemCategory: category,
  });
}

async function prepareAppointmentDecision(ctx, session) {
  const branch = await getBranch(ctx.db);
  const diagnosticService = await getDiagnosticService(ctx.db);

  if (!diagnosticService) {
    await ctx.send(
      "No encontré un servicio de diagnóstico activo en la base de datos. " +
      `Comunícate al ${SUPPORT_PHONE_DISPLAY} para que podamos ayudarte.`
    );
    await showNoAppointmentMenu(ctx);
    return;
  }

  const slots = await getAvailableSlots(ctx.db, branch.id_sucursal, 3);

  if (!slots.length) {
    await ctx.send(
      "Por el momento no encontré horarios disponibles en los próximos días. " +
      `Comunícate al ${SUPPORT_PHONE_DISPLAY} para que te apoyemos personalmente.\n\n${SUPPORT_BLOCK}`
    );
    await showNoAppointmentMenu(ctx);
    return;
  }

  const updatedSession = {
    ...session,
    state: "REGISTRO_DECISION_CITA",
    branchId: branch.id_sucursal,
    branchName: branch.nombre_sucursal,
    diagnosticServiceId: diagnosticService.id_servicio,
    diagnosticServiceName: diagnosticService.nombre_servicio,
    diagnosticPrice: diagnosticService.precio,
    proposedSlot: slots[0],
    alternativeSlots: slots,
  };

  await ctx.sendButtons({
    body:
      `Tenemos disponible el *${slots[0].label}* para recibir tu equipo de cómputo.\n\n` +
      `La inversión del diagnóstico es de *${formatMoney(diagnosticService.precio)}* y se toma a cuenta si tu laptop o computadora tiene reparación y la autorizas.\n\n` +
      "¿Deseas agendar la cita para diagnóstico?",
    buttons: [
      { id: "REG_CITA_SI", title: "Sí, agendar" },
      { id: "REG_CATALOGO", title: "Ver catálogo" },
      { id: "REG_CITA_NO", title: "No agendar" },
    ],
  });

  await setSession(ctx.db, ctx.from, updatedSession);
}

async function createAppointment(ctx, session) {
  const connection = await ctx.db.getConnection();
  try {
    await connection.beginTransaction();

    const branch = await getBranch(connection);
    const diagnosticService = await getDiagnosticService(connection);
    if (!diagnosticService) {
      throw new Error("No existe un servicio de diagnóstico activo en catalogo_servicios.");
    }

    const scheduledStatusId = await getStatusId(connection, "Agendado", 20);
    const orderTypeId = session.problemCategory === "Software"
      ? await getOrderTypeId(connection, "Software", 2)
      : await getOrderTypeId(connection, "Hardware", 1);

    const [occupied] = await connection.execute(
      `SELECT id_orden
         FROM ordenes
        WHERE id_sucursal = ?
          AND fecha_cita = ?
          AND estatus = 1
        LIMIT 1
        FOR UPDATE`,
      [branch.id_sucursal, session.proposedSlot.db]
    );

    if (occupied.length) {
      await connection.rollback();
      const slots = await getAvailableSlots(ctx.db, branch.id_sucursal, 3);
      const newSession = {
        ...session,
        state: "REGISTRO_DECISION_CITA",
        proposedSlot: slots[0],
        alternativeSlots: slots,
        diagnosticServiceId: diagnosticService.id_servicio,
        diagnosticServiceName: diagnosticService.nombre_servicio,
        diagnosticPrice: diagnosticService.precio,
      };
      await ctx.send("Ese horario acaba de ocuparse. Te muestro el siguiente horario disponible.");
      await setSession(ctx.db, ctx.from, newSession);
      await ctx.sendButtons({
        body:
          `Tenemos disponible el *${slots[0].label}*.\n\n` +
          `El diagnóstico tiene una inversión de *${formatMoney(diagnosticService.precio)}*. ¿Deseas agendar?`,
        buttons: [
          { id: "REG_CITA_SI", title: "Sí, agendar" },
          { id: "REG_CATALOGO", title: "Ver catálogo" },
          { id: "REG_CITA_NO", title: "No agendar" },
        ],
      });
      return null;
    }

    const clientId = await findOrCreateClient(connection, {
      fullName: session.fullName,
      email: session.email,
      phone: ctx.from,
      branchId: branch.id_sucursal,
    });

    let addressId = null;
    if (session.address && session.address !== "N/A") {
      const address = cleanText(session.address, 200);
      const [addressResult] = await connection.execute(
        `INSERT INTO direcciones
          (calle, num_ext, num_int, colonia, cp, id_estado, id_municipio,
           latitud, longitud, descripcion, estatus, id_usuario)
         VALUES (?, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, ?, 1, ?)`,
        [address.slice(0, 100), address, clientId]
      );
      addressId = addressResult.insertId;
    }

    const orderToken = generateOrderToken();
    const customerInstructions = session.technicianInstructions === "N/A"
      ? "Sin indicaciones adicionales del cliente"
      : cleanText(session.technicianInstructions, 250);
    const indications = cleanText(
      `Registro generado desde WhatsApp. Categoría: ${session.problemCategory}. ` +
      `Equipo: ${session.equipmentType}. Marca: ${session.brand}. ` +
      `Modelo: ${session.model}. Serie: ${session.serial}. Correo: ${session.email}. ` +
      `Indicaciones del cliente: ${customerInstructions}.`,
      500
    );

    const [orderResult] = await connection.execute(
      `INSERT INTO ordenes
        (descripcion, indicaciones, fecha_inicio, fecha_cita, fecha_fin,
         id_cliente, id_direccion, id_empleado, id_sucursal,
         id_tipo_orden, id_estatus_seguimiento, major_ayuda,
         estatus, tipo_pedido, id_garantia, factura, tokenOrden)
       VALUES (?, ?, NOW(), ?, NULL, ?, ?, NULL, ?, ?, ?, NULL, 1, 2, NULL, ?, ?)`,
      [
        cleanText(session.problem, 500),
        indications,
        session.proposedSlot.db,
        clientId,
        addressId,
        branch.id_sucursal,
        orderTypeId,
        scheduledStatusId,
        session.invoiceRequested ? 1 : 0,
        orderToken,
      ]
    );

    const orderId = orderResult.insertId;

    const [equipmentResult] = await connection.execute(
      `INSERT INTO datos_equipo
        (id_orden, tipo_equipo, marca, modelo, serie, contrasena_equipo)
       VALUES (?, ?, ?, ?, ?, ?)`,
      [
        orderId,
        cleanText(session.equipmentType, 100),
        cleanText(session.brand, 100),
        normalizeOptionalAnswer(session.model, 100),
        normalizeOptionalAnswer(session.serial, 100),
        "N/A",
      ]
    );

    await connection.execute(
      `INSERT INTO componentes_equipo
        (id_equipo, bateria, cargador, memoria, disco_duro, otros, mochila, comentario)
       VALUES (?, ?, ?, ?, ?, ?, 0, ?)`,
      [
        equipmentResult.insertId,
        session.hasBattery ? 1 : 0,
        session.hasCharger ? 1 : 0,
        session.hasMemory ? 1 : 0,
        session.hasHardDrive ? 1 : 0,
        session.otherItems === "N/A" ? "N/A" : cleanText(session.otherItems, 500),
        "Datos declarados por el cliente durante el registro por WhatsApp",
      ]
    );

    await connection.execute(
      `INSERT INTO logestatus (id_orden, id_estatus, fecha, descripcion)
       VALUES (?, ?, NOW(), ?)`,
      [orderId, scheduledStatusId, "Cita de diagnóstico agendada por WhatsApp"]
    );

    await connection.execute(
      `INSERT INTO cotizaciones
        (id_orden, id_servicio, fecha_cotizacion, costo, cantidad, pagada, cotizacion)
       VALUES (?, ?, NOW(), ?, 1, 0, 0)`,
      [orderId, diagnosticService.id_servicio, diagnosticService.precio]
    );

    await connection.commit();
    return {
      orderId,
      branch,
      clientId,
      diagnosticServiceId: diagnosticService.id_servicio,
      diagnosticServiceName: diagnosticService.nombre_servicio,
      diagnosticPrice: diagnosticService.precio,
    };
  } catch (error) {
    await connection.rollback();
    throw error;
  } finally {
    connection.release();
  }
}

async function sendAppointmentSummary(ctx, session, result) {
  await clearSession(ctx.db, ctx.from);
  await ctx.send(
    `✅ *RESUMEN DE SU CITA*

` +
    `*Orden de servicio:* #${result.orderId}
` +
    `*Fecha agendada:* ${session.proposedSlot.label}

` +
    `👤 *DATOS DEL CLIENTE*
` +
    `*Nombre:* ${session.fullName}
` +
    `*Correo:* ${session.email}
` +
    `*Teléfono:* ${normalizePhone(ctx.from)}
` +
    `*Dirección:* ${session.address && session.address !== "N/A" ? session.address : "No proporcionada"}

` +
    `💻 *DATOS DEL EQUIPO*
` +
    `*Equipo:* ${session.equipmentType}
` +
    `*Marca:* ${session.brand}
` +
    `*Modelo:* ${session.model}
` +
    `*Serie:* ${session.serial}

` +
    `📦 *EL EQUIPO SE ENTREGA CON*
` +
    `*Batería:* ${yesNoText(session.hasBattery)}
` +
    `*Cargador:* ${yesNoText(session.hasCharger)}
` +
    `*Memoria:* ${yesNoText(session.hasMemory)}
` +
    `*Disco duro:* ${yesNoText(session.hasHardDrive)}
` +
    `*Otros:* ${session.otherItems}

` +
    `🧾 *DATOS DE LA ORDEN*
` +
    `*Solicita factura:* ${yesNoText(session.invoiceRequested)}
` +
    `*Problema reportado:* ${session.problem}
` +
    `*Indicaciones para el técnico:* ${session.technicianInstructions}
` +
    `*Estatus:* Agendado

` +
    `📍 *Ubicación:* ${LAB_ADDRESS}
` +
    `🚙 Waze: ${WAZE_URL}
` +
    `🗺️ Google Maps: ${GMAPS_URL}

` +
    `El precio del diagnóstico es de *${formatMoney(result.diagnosticPrice)} más IVA* en caso de requerir factura. ` +
    `Aceptamos tarjeta, transferencia electrónica y efectivo.

` +
    (session.invoiceRequested
      ? `Tu orden quedó marcada con solicitud de factura. Para registrar los datos fiscales, vuelve al menú y elige *Solicitar factura*.

`
      : "") +
    `¡Te esperamos!
━━━━━━━━━━━━━━━━━━━━
` +
    `Escribe *Hola* si deseas hacer otra consulta.`
  );
}

// =========================================================
// 🔍 FLUJO DE ESTATUS DE ORDEN
// =========================================================
async function startOrderStatus(ctx) {
  await ctx.send(
    "🔎 Escribe el *número de tu orden de servicio* para consultar su estatus.\n\n" +
    "Por seguridad, la orden debe estar registrada con el mismo número de WhatsApp desde el que escribes."
  );
  await setSession(ctx.db, ctx.from, { state: "ESTATUS_ORDEN" });
}

async function showOrderStatus(ctx, order) {
  const equipment = [order.tipo_equipo, order.marca, order.modelo]
    .filter(Boolean)
    .join(" ");

  await clearSession(ctx.db, ctx.from);
  await ctx.send(
    `🧾 *ESTATUS DE LA ORDEN #${order.id_orden}*\n\n` +
    `*Estatus actual:* ${order.nombre_estatus || "Sin estatus"}\n` +
    `*Equipo:* ${equipment || "No especificado"}\n` +
    `*Problema:* ${order.descripcion || "Sin descripción"}\n` +
    `*Sucursal:* ${order.nombre_sucursal || "Por asignar"}\n` +
    `*Fecha de registro:* ${formatDbDateTime(order.fecha_inicio)}\n` +
    (order.fecha_cita ? `*Fecha de cita:* ${formatDbDateTime(order.fecha_cita)}\n` : "") +
    (order.fecha_fin ? `*Fecha de conclusión:* ${formatDbDateTime(order.fecha_fin)}\n` : "") +
    `*Último movimiento:* ${order.ultimo_movimiento || "Sin movimientos adicionales"}\n\n` +
    `📘 *Cómo entender mi orden de servicio:*\n${ORDER_HELP_URL}\n\n` +
    `Escribe *Hola* para volver al menú principal.`
  );
}

// =========================================================
// 🧾 FLUJO DE SOLICITUD DE FACTURA
// =========================================================
async function startInvoice(ctx) {
  await ctx.send(
    "🧾 Para solicitar factura, escribe el *número de la orden de servicio* que deseas facturar."
  );
  await setSession(ctx.db, ctx.from, { state: "FACTURA_ORDEN" });
}

async function saveInvoiceRequest(ctx, session) {
  const connection = await ctx.db.getConnection();
  try {
    await connection.beginTransaction();

    const order = await findOwnedOrder(connection, session.invoiceOrderId, ctx.from);
    if (!order) {
      throw new Error("La orden ya no está disponible o no pertenece al número de WhatsApp.");
    }

    const [addressResult] = await connection.execute(
      `INSERT INTO direcciones
        (calle, num_ext, num_int, colonia, cp, id_estado, id_municipio,
         latitud, longitud, descripcion, estatus, id_usuario)
       VALUES (?, NULL, NULL, NULL, ?, NULL, NULL, NULL, NULL, ?, 1, ?)`,
      [
        cleanText(session.fiscalAddress, 100),
        session.fiscalCp,
        cleanText(session.fiscalAddress, 200),
        order.id_cliente,
      ]
    );

    const [existing] = await connection.execute(
      `SELECT idFiscales
         FROM datosFiscales
        WHERE id_usuario = ? AND RFC = ?
        ORDER BY idFiscales DESC
        LIMIT 1`,
      [order.id_cliente, session.rfc]
    );

    if (existing.length) {
      await connection.execute(
        `UPDATE datosFiscales
            SET id_direccion = ?, id_regimen = ?, rSocial = ?, correo = ?,
                estatus = 1, orden = 0, id_cfdi = ?
          WHERE idFiscales = ?`,
        [
          addressResult.insertId,
          session.regimeCode,
          cleanText(session.businessName, 255),
          session.fiscalEmail,
          session.cfdiCode,
          existing[0].idFiscales,
        ]
      );
    } else {
      await connection.execute(
        `INSERT INTO datosFiscales
          (id_usuario, id_direccion, id_regimen, rSocial, RFC, correo,
           estatus, orden, id_cfdi)
         VALUES (?, ?, ?, ?, ?, ?, 1, 0, ?)`,
        [
          order.id_cliente,
          addressResult.insertId,
          session.regimeCode,
          cleanText(session.businessName, 255),
          session.rfc,
          session.fiscalEmail,
          session.cfdiCode,
        ]
      );
    }

    await connection.execute(
      "UPDATE ordenes SET factura = 1 WHERE id_orden = ? AND id_cliente = ?",
      [session.invoiceOrderId, order.id_cliente]
    );

    await connection.commit();
  } catch (error) {
    await connection.rollback();
    throw error;
  } finally {
    connection.release();
  }
}

// =========================================================
// 🏢 CONTACTO PARA COTIZACIÓN EMPRESARIAL
// Esta rama solo informa con quién comunicarse y la ubicación del taller.
// No crea usuarios, órdenes ni registros en la tabla cotizaciones.
// =========================================================
async function showBusinessQuoteContact(ctx) {
  await ctx.send(
    `🏢 *COTIZACIÓN EMPRESARIAL*

` +
    `Para solicitar una cotización empresarial, comunícate con:

` +
    `👤 *${BUSINESS_QUOTE_CONTACT_NAME}*
` +
    `📞 *${BUSINESS_QUOTE_CONTACT_PHONE}*

` +
    `Te atenderá personalmente para conocer las necesidades de tu empresa.

` +
    `📍 *Ubicación de nuestro taller:*
` +
    `${LAB_ADDRESS}

` +
    `🚙 *Waze:*
${WAZE_URL}

` +
    `🗺️ *Google Maps:*
${GMAPS_URL}

` +
    `Escribe *Hola* si deseas hacer otra consulta.`
  );

  await clearSession(ctx.db, ctx.from);
}

// =========================================================
// 🧭 MANEJO DEL ESTADO ACTUAL
// =========================================================
async function handleState(ctx, session) {
  const normalized = normalizeText(ctx.userText);
  const id = ctx.interactiveId;

  switch (session.state) {
    case "MENU": {
      if (id === "MENU_CATALOGO" || normalized === "1" || normalized === "ver catalogo") {
        await showCatalogMenu(ctx);
        return;
      }
      if (id === "MENU_REGISTRO" || normalized === "2" || normalized === "registrar equipo") {
        await startRegistration(ctx);
        return;
      }
      if (id === "MENU_ESTATUS" || normalized === "3" || normalized === "mis reparaciones") {
        await startOrderStatus(ctx);
        return;
      }
      if (id === "MENU_GESTIONES" || normalized === "4" || normalized === "factura y ayuda") {
        await showManagementMenu(ctx);
        return;
      }
      await ctx.send("No identifiqué esa opción. Selecciona una opción del menú.");
      await showMainMenu(ctx);
      return;
    }

    case "CATALOGO_MENU": {
      if (id === "CAT_SOFTWARE" || normalized === "software" || normalized === "1") {
        await showCatalogCategory(ctx, session, "Software");
        return;
      }
      if (id === "CAT_HARDWARE" || normalized === "hardware" || normalized === "2") {
        await showCatalogCategory(ctx, session, "Hardware");
        return;
      }
      if (id === "CAT_AGAIN") {
        await showCatalogMenu(ctx, session, session.returnState);
        return;
      }
      if (id === "CAT_RETURN" && session.returnState === "REGISTRO_DECISION_CITA") {
        const diagnosticService = await getDiagnosticService(ctx.db);
        if (!diagnosticService) {
          await ctx.send(
            "No encontré un servicio de diagnóstico activo en la base de datos. " +
            `Comunícate al ${SUPPORT_PHONE_DISPLAY} para recibir apoyo.`
          );
          await showNoAppointmentMenu(ctx);
          return;
        }

        const restored = {
          ...session,
          state: "REGISTRO_DECISION_CITA",
          returnState: null,
          diagnosticServiceId: diagnosticService.id_servicio,
          diagnosticServiceName: diagnosticService.nombre_servicio,
          diagnosticPrice: diagnosticService.precio,
        };
        await ctx.sendButtons({
          body:
            `Regresamos a tu registro. Tenemos disponible el *${restored.proposedSlot.label}*.\n\n` +
            `¿Deseas agendar la cita de diagnóstico por ${formatMoney(diagnosticService.precio)}?`,
          buttons: [
            { id: "REG_CITA_SI", title: "Sí, agendar" },
            { id: "REG_CATALOGO", title: "Ver catálogo" },
            { id: "REG_CITA_NO", title: "No agendar" },
          ],
        });
        await setSession(ctx.db, ctx.from, restored);
        return;
      }
      if (id === "CAT_MENU") {
        await showMainMenu(ctx);
        return;
      }
      await ctx.send("Selecciona *Software* o *Hardware*.");
      await showCatalogMenu(ctx, session, session.returnState);
      return;
    }

    case "GESTIONES_MENU": {
      if (id === "GEST_FACTURA" || normalized === "1" || normalized.includes("factura")) {
        await startInvoice(ctx);
        return;
      }
      if (id === "GEST_COTIZACION" || normalized === "2" || normalized.includes("cotizacion")) {
        await showBusinessQuoteContact(ctx);
        return;
      }
      if (id === "GEST_AGENTE" || normalized === "3" || normalized.includes("agente")) {
        await ctx.send(
          `👩‍💼 Para recibir atención personal, contáctanos en:\n\n${SUPPORT_BLOCK}\n\n` +
          "Escribe *Hola* para volver al menú principal."
        );
        await clearSession(ctx.db, ctx.from);
        return;
      }
      await showManagementMenu(ctx);
      return;
    }

    case "POST_NO_CITA": {
      if (id === "NO_CITA_ESTATUS" || normalized === "a" || normalized === "1") {
        await startOrderStatus(ctx);
        return;
      }
      if (id === "NO_CITA_CATALOGO" || normalized === "b" || normalized === "2") {
        await showCatalogMenu(ctx);
        return;
      }
      if (id === "NO_CITA_FACTURA" || normalized === "c" || normalized === "3") {
        await startInvoice(ctx);
        return;
      }
      if (id === "NO_CITA_COTIZA" || normalized === "d" || normalized === "4") {
        await showBusinessQuoteContact(ctx);
        return;
      }
      await showNoAppointmentMenu(ctx);
      return;
    }

    case "REGISTRO_MARCA": {
      const brand = cleanText(ctx.userText, 100);
      if (brand.length < 2) {
        await ctx.send("Escribe una marca válida, por ejemplo: HP, Dell, Lenovo, Acer o Apple.");
        return;
      }
      await ctx.send("📧 ¿Cuál es tu email?");
      await setSession(ctx.db, ctx.from, { ...session, state: "REGISTRO_EMAIL", brand });
      return;
    }

    case "REGISTRO_EMAIL": {
      const email = cleanText(ctx.userText, 70).toLowerCase();
      if (!isValidEmail(email)) {
        await ctx.send("El correo no parece válido. Escríbelo nuevamente, por ejemplo: nombre@dominio.com");
        return;
      }
      await askProblemCategory(ctx, { ...session, email });
      return;
    }

    case "REGISTRO_CATEGORIA": {
      if (id === "REG_CAT_SOFTWARE" || normalized === "software" || normalized === "1") {
        await askSpecificProblem(ctx, session, "Software");
        return;
      }
      if (id === "REG_CAT_HARDWARE" || normalized === "hardware" || normalized === "2") {
        await askSpecificProblem(ctx, session, "Hardware");
        return;
      }
      await ctx.send("Selecciona si el problema es de *Software* o *Hardware*.");
      await askProblemCategory(ctx, session);
      return;
    }

    case "REGISTRO_PROBLEMA": {
      const selected = getProblemBySelection(session.problemCategory, id, ctx.userText);
      if (!selected) {
        await ctx.send("No identifiqué el problema. Selecciona una opción de la lista.");
        await askSpecificProblem(ctx, session, session.problemCategory);
        return;
      }
      if (!selected.value) {
        await ctx.send(`Describe brevemente el otro problema de ${session.problemCategory.toLowerCase()}:`);
        await setSession(ctx.db, ctx.from, { ...session, state: "REGISTRO_OTRO_PROBLEMA" });
        return;
      }
      await prepareAppointmentDecision(ctx, { ...session, problem: selected.value });
      return;
    }

    case "REGISTRO_OTRO_PROBLEMA": {
      const problem = cleanText(ctx.userText, 500);
      if (problem.length < 5) {
        await ctx.send("Describe el problema con un poco más de detalle.");
        return;
      }
      await prepareAppointmentDecision(ctx, { ...session, problem });
      return;
    }

    case "REGISTRO_DECISION_CITA": {
      if (id === "REG_CATALOGO" || normalized === "ver catalogo") {
        await showCatalogMenu(ctx, session, "REGISTRO_DECISION_CITA");
        return;
      }
      if (id === "REG_CITA_SI" || isYes(ctx.userText, id)) {
        await ctx.send("👤 ¿Cuál es tu nombre completo (nombre y apellidos)?");
        await setSession(ctx.db, ctx.from, { ...session, state: "REGISTRO_NOMBRE" });
        return;
      }
      if (id === "REG_CITA_NO" || isNo(ctx.userText, id)) {
        await showNoAppointmentMenu(ctx);
        return;
      }
      await ctx.send("Selecciona *Sí, agendar*, *Ver catálogo* o *No agendar*.");
      return;
    }

    case "REGISTRO_NOMBRE": {
      const fullName = cleanText(ctx.userText, 260);
      if (fullName.split(" ").filter(Boolean).length < 2) {
        await ctx.send("Escribe tu nombre completo incluyendo al menos un apellido.");
        return;
      }
      await askEquipmentType(ctx, { ...session, fullName });
      return;
    }

    case "REGISTRO_TIPO_EQUIPO": {
      const equipmentTypes = {
        EQ_LAPTOP: "Laptop",
        EQ_DESKTOP: "Desktop",
        EQ_ALL_IN_ONE: "All in One",
      };

      if (id === "EQ_OTRO") {
        await ctx.send("Escribe qué tipo de equipo vas a llevar:");
        await setSession(ctx.db, ctx.from, { ...session, state: "REGISTRO_TIPO_EQUIPO_OTRO" });
        return;
      }

      const equipmentType = equipmentTypes[id] || (
        ["laptop", "desktop", "all in one"].includes(normalized)
          ? ctx.userText
          : null
      );

      if (!equipmentType) {
        await ctx.send("Selecciona un tipo de equipo de la lista.");
        await askEquipmentType(ctx, session);
        return;
      }

      await ctx.send("¿Cuál es el *modelo* del equipo? Si no lo conoces, escribe *No sé*.");
      await setSession(ctx.db, ctx.from, {
        ...session,
        state: "REGISTRO_MODELO",
        equipmentType: cleanText(equipmentType, 100),
      });
      return;
    }

    case "REGISTRO_TIPO_EQUIPO_OTRO": {
      const equipmentType = cleanText(ctx.userText, 100);
      if (equipmentType.length < 2) {
        await ctx.send("Escribe un tipo de equipo válido.");
        return;
      }
      await ctx.send("¿Cuál es el *modelo* del equipo? Si no lo conoces, escribe *No sé*.");
      await setSession(ctx.db, ctx.from, { ...session, state: "REGISTRO_MODELO", equipmentType });
      return;
    }

    case "REGISTRO_MODELO": {
      const model = normalizeOptionalAnswer(ctx.userText, 100);
      if (!model) {
        await ctx.send("Escribe el modelo o responde *No sé*.");
        return;
      }
      await ctx.send("¿Cuál es el *número de serie* del equipo? Si no lo conoces, escribe *No sé*.");
      await setSession(ctx.db, ctx.from, { ...session, state: "REGISTRO_SERIE", model });
      return;
    }

    case "REGISTRO_SERIE": {
      const serial = normalizeOptionalAnswer(ctx.userText, 100);
      if (!serial) {
        await ctx.send("Escribe el número de serie o responde *No sé*.");
        return;
      }
      await ctx.sendButtons({
        body: "¿El equipo se entrega con *batería*?",
        buttons: [
          { id: "REG_BATERIA_SI", title: "Sí" },
          { id: "REG_BATERIA_NO", title: "No" },
        ],
      });
      await setSession(ctx.db, ctx.from, { ...session, state: "REGISTRO_BATERIA", serial });
      return;
    }

    case "REGISTRO_BATERIA": {
      if (!isYes(ctx.userText, id) && !isNo(ctx.userText, id)) {
        await ctx.send("Selecciona *Sí* o *No* para la batería.");
        return;
      }
      const hasBattery = isYes(ctx.userText, id);
      await ctx.sendButtons({
        body: "¿El equipo se entrega con *cargador*?",
        buttons: [
          { id: "REG_CARGADOR_SI", title: "Sí" },
          { id: "REG_CARGADOR_NO", title: "No" },
        ],
      });
      await setSession(ctx.db, ctx.from, { ...session, state: "REGISTRO_CARGADOR", hasBattery });
      return;
    }

    case "REGISTRO_CARGADOR": {
      if (!isYes(ctx.userText, id) && !isNo(ctx.userText, id)) {
        await ctx.send("Selecciona *Sí* o *No* para el cargador.");
        return;
      }
      const hasCharger = isYes(ctx.userText, id);
      await ctx.sendButtons({
        body: "¿El equipo se entrega con *memoria RAM instalada*?",
        buttons: [
          { id: "REG_MEMORIA_SI", title: "Sí" },
          { id: "REG_MEMORIA_NO", title: "No" },
        ],
      });
      await setSession(ctx.db, ctx.from, { ...session, state: "REGISTRO_MEMORIA", hasCharger });
      return;
    }

    case "REGISTRO_MEMORIA": {
      if (!isYes(ctx.userText, id) && !isNo(ctx.userText, id)) {
        await ctx.send("Selecciona *Sí* o *No* para la memoria RAM.");
        return;
      }
      const hasMemory = isYes(ctx.userText, id);
      await ctx.sendButtons({
        body: "¿El equipo se entrega con *disco duro o SSD instalado*?",
        buttons: [
          { id: "REG_DISCO_SI", title: "Sí" },
          { id: "REG_DISCO_NO", title: "No" },
        ],
      });
      await setSession(ctx.db, ctx.from, { ...session, state: "REGISTRO_DISCO", hasMemory });
      return;
    }

    case "REGISTRO_DISCO": {
      if (!isYes(ctx.userText, id) && !isNo(ctx.userText, id)) {
        await ctx.send("Selecciona *Sí* o *No* para el disco duro o SSD.");
        return;
      }
      const hasHardDrive = isYes(ctx.userText, id);
      await ctx.send(
        "¿El equipo se entrega con algún otro accesorio? Por ejemplo: mochila, mouse, adaptador o memoria USB. " +
        "Si no lleva otro accesorio, escribe *Ninguno*."
      );
      await setSession(ctx.db, ctx.from, { ...session, state: "REGISTRO_OTROS", hasHardDrive });
      return;
    }

    case "REGISTRO_OTROS": {
      const otherItems = normalizeOptionalAnswer(ctx.userText, 500);
      if (!otherItems) {
        await ctx.send("Describe los accesorios adicionales o escribe *Ninguno*.");
        return;
      }
      await ctx.send(
        "¿Tienes alguna *indicación especial para el técnico*? Por ejemplo: no formatear, no borrar archivos o llamar antes de reparar. " +
        "Si no tienes indicaciones, escribe *Ninguna*."
      );
      await setSession(ctx.db, ctx.from, { ...session, state: "REGISTRO_INDICACIONES", otherItems });
      return;
    }

    case "REGISTRO_INDICACIONES": {
      const technicianInstructions = normalizeOptionalAnswer(ctx.userText, 250);
      if (!technicianInstructions) {
        await ctx.send("Escribe una indicación o responde *Ninguna*.");
        return;
      }
      await ctx.sendButtons({
        body: "¿Requieres *factura* por el servicio?",
        buttons: [
          { id: "REG_FACTURA_SI", title: "Sí" },
          { id: "REG_FACTURA_NO", title: "No" },
        ],
      });
      await setSession(ctx.db, ctx.from, {
        ...session,
        state: "REGISTRO_FACTURA",
        technicianInstructions,
      });
      return;
    }

    case "REGISTRO_FACTURA": {
      if (!isYes(ctx.userText, id) && !isNo(ctx.userText, id)) {
        await ctx.send("Selecciona *Sí* o *No* para la factura.");
        return;
      }
      const invoiceRequested = isYes(ctx.userText, id);
      await ctx.sendButtons({
        body:
          "¿Deseas registrar la *dirección del cliente*? Es opcional para una cita en el taller y no cambia la ubicación de recepción.",
        buttons: [
          { id: "REG_DIRECCION_SI", title: "Sí, registrar" },
          { id: "REG_DIRECCION_NO", title: "Omitir" },
        ],
      });
      await setSession(ctx.db, ctx.from, {
        ...session,
        state: "REGISTRO_DIRECCION_DECISION",
        invoiceRequested,
      });
      return;
    }

    case "REGISTRO_DIRECCION_DECISION": {
      if (id === "REG_DIRECCION_SI" || isYes(ctx.userText, id)) {
        await ctx.send(
          "Escribe la dirección completa en un solo mensaje: calle, número, colonia, código postal, municipio y estado."
        );
        await setSession(ctx.db, ctx.from, { ...session, state: "REGISTRO_DIRECCION" });
        return;
      }
      if (id === "REG_DIRECCION_NO" || isNo(ctx.userText, id)) {
        await finalizeAppointmentRegistration(ctx, { ...session, address: "N/A" });
        return;
      }
      await ctx.send("Selecciona *Sí, registrar* u *Omitir*.");
      return;
    }

    case "REGISTRO_DIRECCION": {
      const address = cleanText(ctx.userText, 200);
      if (normalizeText(address) === "omitir") {
        await finalizeAppointmentRegistration(ctx, { ...session, address: "N/A" });
        return;
      }
      if (address.length < 10) {
        await ctx.send("Escribe una dirección más completa o escribe *Omitir* para continuar sin dirección.");
        return;
      }
      await finalizeAppointmentRegistration(ctx, { ...session, address });
      return;
    }

    case "ESTATUS_ORDEN": {
      const orderId = Number.parseInt(String(ctx.userText).replace(/\D/g, ""), 10);
      if (!Number.isInteger(orderId) || orderId <= 0) {
        await ctx.send("Escribe únicamente el número de tu orden, por ejemplo: 1254.");
        return;
      }
      const order = await findOwnedOrder(ctx.db, orderId, ctx.from);
      if (!order) {
        await ctx.send(
          "No encontré esa orden vinculada con este número de WhatsApp. " +
          `Verifica el número o comunícate al ${SUPPORT_PHONE_DISPLAY}.`
        );
        return;
      }
      await showOrderStatus(ctx, order);
      return;
    }

    case "FACTURA_ORDEN": {
      const orderId = Number.parseInt(String(ctx.userText).replace(/\D/g, ""), 10);
      if (!Number.isInteger(orderId) || orderId <= 0) {
        await ctx.send("Escribe un número de orden válido.");
        return;
      }
      const order = await findOwnedOrder(ctx.db, orderId, ctx.from);
      if (!order) {
        await ctx.send(
          "No encontré esa orden vinculada con este WhatsApp. Verifica el número de orden."
        );
        return;
      }
      await ctx.send("Escribe tu *RFC* con homoclave, sin espacios ni guiones:");
      await setSession(ctx.db, ctx.from, {
        ...session,
        state: "FACTURA_RFC",
        invoiceOrderId: orderId,
        invoiceClientId: order.id_cliente,
      });
      return;
    }

    case "FACTURA_RFC": {
      const rfc = cleanText(ctx.userText, 13).toUpperCase();
      if (!isValidRfc(rfc)) {
        await ctx.send("El RFC no tiene un formato válido. Debe contener 12 o 13 caracteres e incluir homoclave.");
        return;
      }
      await ctx.send("¿Cuál es tu *razón social o nombre fiscal* exactamente como aparece en tu constancia?");
      await setSession(ctx.db, ctx.from, { ...session, state: "FACTURA_RAZON", rfc });
      return;
    }

    case "FACTURA_RAZON": {
      const businessName = cleanText(ctx.userText, 255).toUpperCase();
      if (businessName.length < 3) {
        await ctx.send("Escribe una razón social válida.");
        return;
      }
      await ctx.send("¿A qué *correo electrónico* debemos enviar la factura?");
      await setSession(ctx.db, ctx.from, { ...session, state: "FACTURA_CORREO", businessName });
      return;
    }

    case "FACTURA_CORREO": {
      const fiscalEmail = cleanText(ctx.userText, 70).toLowerCase();
      if (!isValidEmail(fiscalEmail)) {
        await ctx.send("Escribe un correo electrónico válido.");
        return;
      }
      await ctx.send("Escribe el *código postal fiscal* de 5 dígitos:");
      await setSession(ctx.db, ctx.from, { ...session, state: "FACTURA_CP", fiscalEmail });
      return;
    }

    case "FACTURA_CP": {
      const fiscalCp = String(ctx.userText).replace(/\D/g, "");
      if (!/^\d{5}$/.test(fiscalCp)) {
        await ctx.send("El código postal fiscal debe tener exactamente 5 dígitos.");
        return;
      }
      await ctx.send(
        "Escribe tu *domicilio fiscal completo* en un solo mensaje: calle, número, colonia, municipio y estado."
      );
      await setSession(ctx.db, ctx.from, { ...session, state: "FACTURA_DOMICILIO", fiscalCp });
      return;
    }

    case "FACTURA_DOMICILIO": {
      const fiscalAddress = cleanText(ctx.userText, 200);
      if (fiscalAddress.length < 10) {
        await ctx.send("Escribe un domicilio fiscal más completo.");
        return;
      }
      await ctx.send(
        "Escribe la *clave de tu régimen fiscal* de 3 dígitos, por ejemplo: 601, 612 o 626."
      );
      await setSession(ctx.db, ctx.from, { ...session, state: "FACTURA_REGIMEN", fiscalAddress });
      return;
    }

    case "FACTURA_REGIMEN": {
      const regimeCode = Number.parseInt(String(ctx.userText).replace(/\D/g, ""), 10);
      const [regimeRows] = await ctx.db.execute(
        "SELECT id_regimen, nombre_regimen FROM regimen_fiscal WHERE id_regimen = ? AND estatus = 1 LIMIT 1",
        [regimeCode]
      );
      if (!regimeRows.length) {
        await ctx.send("No encontré ese régimen fiscal activo. Verifica la clave de 3 dígitos en tu constancia fiscal.");
        return;
      }

      const cfdiUses = await getCompatibleCfdiUses(ctx.db, regimeCode);
      const cfdiText = cfdiUses
        .map((row) => `• *${row.id_cfdi}* — ${row.nombre_cfdi}`)
        .join("\n");

      await ctx.send(
        `Régimen seleccionado: *${regimeRows[0].id_regimen} — ${regimeRows[0].nombre_regimen}*\n\n` +
        `Escribe la *clave de Uso de CFDI* que necesitas:\n${cfdiText}`
      );
      await setSession(ctx.db, ctx.from, {
        ...session,
        state: "FACTURA_CFDI",
        regimeCode,
        regimeName: regimeRows[0].nombre_regimen,
        validCfdiCodes: cfdiUses.map((row) => row.id_cfdi),
      });
      return;
    }

    case "FACTURA_CFDI": {
      const cfdiCode = cleanText(ctx.userText, 6).toUpperCase();
      if (!session.validCfdiCodes?.includes(cfdiCode)) {
        await ctx.send("Ese Uso de CFDI no es compatible con el régimen fiscal seleccionado. Escribe una de las claves mostradas.");
        return;
      }

      const [cfdiRows] = await ctx.db.execute(
        "SELECT nombre_cfdi FROM uso_cfdi WHERE id_cfdi = ? AND estatus = 1 LIMIT 1",
        [cfdiCode]
      );
      const updated = {
        ...session,
        state: "FACTURA_CONFIRMAR",
        cfdiCode,
        cfdiName: cfdiRows[0]?.nombre_cfdi || "",
      };

      await ctx.sendButtons({
        body:
          `Confirma tus datos fiscales:\n\n` +
          `*Orden:* #${updated.invoiceOrderId}\n` +
          `*RFC:* ${updated.rfc}\n` +
          `*Razón social:* ${updated.businessName}\n` +
          `*Correo:* ${updated.fiscalEmail}\n` +
          `*CP fiscal:* ${updated.fiscalCp}\n` +
          `*Régimen:* ${updated.regimeCode} — ${updated.regimeName}\n` +
          `*Uso CFDI:* ${updated.cfdiCode} — ${updated.cfdiName}\n\n` +
          "¿Los datos son correctos?",
        buttons: [
          { id: "FACTURA_SI", title: "Sí, registrar" },
          { id: "FACTURA_NO", title: "Cancelar" },
        ],
      });
      await setSession(ctx.db, ctx.from, updated);
      return;
    }

    case "FACTURA_CONFIRMAR": {
      if (id === "FACTURA_NO" || isNo(ctx.userText, id)) {
        await ctx.send("La solicitud de factura fue cancelada. Escribe *Hola* para volver al menú.");
        await clearSession(ctx.db, ctx.from);
        return;
      }
      if (id !== "FACTURA_SI" && !isYes(ctx.userText, id)) {
        await ctx.send("Confirma con *Sí, registrar* o selecciona *Cancelar*.");
        return;
      }

      await saveInvoiceRequest(ctx, session);
      await clearSession(ctx.db, ctx.from);
      await ctx.send(
        `✅ Tu solicitud de factura para la orden *#${session.invoiceOrderId}* quedó registrada.\n\n` +
        `La factura será procesada con el RFC *${session.rfc}* y enviada a *${session.fiscalEmail}*.\n\n` +
        `Para cualquier aclaración:\n${SUPPORT_BLOCK}\n\n` +
        "Escribe *Hola* para hacer otra consulta."
      );
      return;
    }

    default: {
      logger.warn(`[BOT] Estado desconocido: ${session.state}`);
      await showMainMenu(ctx);
    }
  }
}

// =========================================================
// 🚀 WEBHOOK PRINCIPAL
// =========================================================
export const whatsappWebhookLaptopFixBot = onRequest(
  {
    cors: true,
    region: "us-central1",
    secrets: [
      VERIFY_TOKEN,
      WHATSAPP_TOKEN,
      WHATSAPP_PHONE_NUMBER_ID,
      DB_HOST,
      DB_USER,
      DB_PASSWORD,
      DB_NAME,
    ],
  },
  async (req, res) => {
    const cfg = {
      VERIFY_TOKEN: VERIFY_TOKEN.value(),
      WHATSAPP_TOKEN: WHATSAPP_TOKEN.value(),
      WHATSAPP_PHONE_NUMBER_ID: WHATSAPP_PHONE_NUMBER_ID.value(),
      DB_HOST: DB_HOST.value(),
      DB_USER: DB_USER.value(),
      DB_PASSWORD: DB_PASSWORD.value(),
      DB_NAME: DB_NAME.value(),
    };

    // Verificación del webhook de Meta.
    if (req.method === "GET") {
      const mode = req.query["hub.mode"];
      const token = req.query["hub.verify_token"];
      const challenge = req.query["hub.challenge"];
      return mode === "subscribe" && token === cfg.VERIFY_TOKEN
        ? res.status(200).send(challenge)
        : res.sendStatus(403);
    }

    if (req.method !== "POST") {
      return res.sendStatus(405);
    }

    let from = null;
    let sendEmergencyMessage = null;

    try {
      const value = req.body?.entry?.[0]?.changes?.[0]?.value;
      const statuses = value?.statuses;
      if (Array.isArray(statuses) && statuses.length) {
        return res.sendStatus(200);
      }

      const messages = value?.messages;
      if (!Array.isArray(messages) || !messages.length) {
        return res.sendStatus(200);
      }

      const msg = messages[0];
      from = msg.from;
      if (!from) return res.sendStatus(200);

      const { userText, interactiveId } = parseIncomingMessage(msg);
      if (!userText && !interactiveId) {
        return res.sendStatus(200);
      }

      const db = getPool(cfg);
      await ensureBotTables(db);

      const isNewMessage = await registerMessageOnce(db, msg.id, from);
      if (!isNewMessage) {
        logger.info(`[BOT] Mensaje duplicado ignorado: ${msg.id}`);
        return res.sendStatus(200);
      }

      const baseMessageArgs = {
        to: from,
        token: cfg.WHATSAPP_TOKEN,
        phoneNumberId: cfg.WHATSAPP_PHONE_NUMBER_ID,
      };

      const ctx = {
        db,
        from,
        userText,
        interactiveId,
        send: (text) => sendText({ ...baseMessageArgs, text }),
        sendButtons: ({ body, buttons }) =>
          sendButtons({ ...baseMessageArgs, body, buttons }),
        sendList: ({ body, buttonLabel, sections }) =>
          sendList({ ...baseMessageArgs, body, buttonLabel, sections }),
      };

      sendEmergencyMessage = ctx.send;

      let session = await getSession(db, from);
      const normalized = normalizeText(userText);

      logger.info(
        `[BOT] from=${from} state=${session?.state || "NEW"} ` +
        `userText="${userText}" interactiveId="${interactiveId}"`
      );

      // Comandos globales que funcionan desde cualquier parte del flujo.
      if (["hola", "menu", "menu principal", "inicio", "cancelar"].includes(normalized)) {
        await showMainMenu(ctx);
        return res.sendStatus(200);
      }

      if (["catalogo", "ver catalogo"].includes(normalized)) {
        const returnState = session?.state === "REGISTRO_DECISION_CITA"
          ? "REGISTRO_DECISION_CITA"
          : null;
        await showCatalogMenu(ctx, session, returnState);
        return res.sendStatus(200);
      }

      if (!session) {
        await showMainMenu(ctx);
        return res.sendStatus(200);
      }

      await handleState(ctx, session);
      return res.sendStatus(200);
    } catch (error) {
      const errorDetails = getMetaErrorDetails(error);
      logger.error("Error en webhook LaptopFixBot", {
        message: error?.message,
        code: error?.code || null,
        sqlCode: error?.code?.startsWith?.("ER_") ? error.code : null,
        sqlMessage: error?.sqlMessage || null,
        stack: error?.stack,
        meta: error?.response ? errorDetails : null,
      });

      if (sendEmergencyMessage) {
        await sendEmergencyMessage(
          "Ocurrió un problema al procesar tu solicitud. Tus datos no se marcarán como confirmados hasta completar el flujo. " +
          `Escribe *Hola* para volver a intentarlo o comunícate al ${SUPPORT_PHONE_DISPLAY}.`
        ).catch((sendError) => {
          logger.error("No fue posible enviar el mensaje de error", {
            message: sendError?.message,
            code: sendError?.code || null,
            meta: getMetaErrorDetails(sendError),
          });
        });
      }

      // Meta recibe 200 para evitar reintentos duplicados del mismo evento.
      return res.sendStatus(200);
    }
  }
);
