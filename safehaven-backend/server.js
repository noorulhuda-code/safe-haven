// ------------------ IMPORTS ------------------
const express = require("express");
const cors = require("cors");
const bcrypt = require("bcryptjs");
const jwt = require("jsonwebtoken");
const path = require("path");
const pool = require("./db"); // MySQL pool connection
require("dotenv").config();

const app = express();

// ------------------ MIDDLEWARE ------------------
app.use(
  cors({
    origin: "*",
    methods: ["GET", "POST", "PUT", "DELETE"],
    allowedHeaders: ["Content-Type", "Authorization"],
  })
);
app.use(express.json());

// ------------------ AUTH ------------------

// Registration
app.post("/api/auth/register", async (req, res) => {
  try {
    const {
      name,
      email,
      password,
      role,
      phone,
      address,
      regNo,
      services,
      donationType,
      amount,
    } = req.body;

    if (!name || !email || !password) {
      return res.status(400).json({ error: "All fields are required" });
    }

    const hashedPassword = await bcrypt.hash(password, 10);

    // Organization signup
    if (role && ["orphanage", "donation", "admin"].includes(role)) {
      const [result] = await pool.execute(
        `INSERT INTO organizations 
         (role, name, email, phone, address, password, reg_no, services, donation_type, amount)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
        [
          role,
          name,
          email,
          phone || null,
          address || null,
          hashedPassword,
          regNo || null,
          services || null,
          donationType || null,
          amount || null,
        ]
      );

      return res.status(201).json({
        message: "Organization registered successfully!",
        orgId: result.insertId,
      });
    }

    // Normal user signup
    const [result] = await pool.execute(
      "INSERT INTO users (username, email, password) VALUES (?, ?, ?)",
      [name, email, hashedPassword]
    );

    res.status(201).json({
      message: "User registered successfully!",
      userId: result.insertId,
    });
  } catch (err) {
    if (err.code === "ER_DUP_ENTRY") {
      return res.status(400).json({ error: "Email already exists" });
    }
    console.error("❌ Register Error:", err);
    res.status(500).json({ error: "Server error" });
  }
});

// ------------------ LOGIN ------------------
app.post("/api/login", async (req, res) => {
  try {
    const { email, password } = req.body;

    // Find user in DB
    const [rows] = await pool.execute(
      "SELECT id, name, email, password, role FROM users WHERE email = ?",
      [email]
    );

    if (rows.length === 0) {
      return res.status(400).json({ error: "User not found" });
    }

    const user = rows[0];

    // Compare password
    const isMatch = await bcrypt.compare(password, user.password);
    if (!isMatch) {
      return res.status(400).json({ error: "Invalid credentials" });
    }

    // ✅ Generate JWT with id, name, email, role
    const token = jwt.sign(
      { id: user.id, name: user.name, email: user.email, role: user.role },
      process.env.JWT_SECRET,
      { expiresIn: "1h" }
    );

    // ✅ Send both token and user object (excluding password)
    res.json({
      token,
      user: {
        id: user.id,
        name: user.name,
        email: user.email,
        role: user.role
      }
    });
  } catch (err) {
    console.error("❌ Login error:", err);
    res.status(500).json({ error: "Server error" });
  }
});

// ------------------ DONATIONS ------------------

// Middleware to verify JWT
function authenticateToken(req, res, next) {
  const authHeader = req.headers["authorization"];
  const token = authHeader && authHeader.split(" ")[1];
  if (!token) return res.status(401).json({ error: "Access denied" });

  jwt.verify(token, process.env.JWT_SECRET, (err, user) => {
    if (err) return res.status(403).json({ error: "Invalid token" });
    req.user = user;
    next();
  });
}

// Add donation
app.post("/api/donations", authenticateToken, async (req, res) => {
  const {
    donor_name,
    phone,
    email,
    amount,
    donate_where,
    method,
    account_details,
    message,
  } = req.body;

  if (!donor_name || !email || !donate_where || !method || !account_details) {
    return res.status(400).json({ error: "Please fill all required fields" });
  }

  try {
    const [result] = await pool.execute(
      `INSERT INTO donations 
       (user_id, donor_name, phone, email, amount, donate_where, method, account_details, message)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      [
        req.user.id,
        donor_name,
        phone || null,
        email,
        amount || 0,
        donate_where,
        method,
        account_details,
        message || null,
      ]
    );

    res.status(201).json({
      message: "Donation saved successfully!",
      donationId: result.insertId,
    });
  } catch (err) {
    console.error("❌ Donation Error:", err);
    res.status(500).json({ error: "Server error" });
  }
});

// Get donations for logged-in user (Donation History Page)
app.get("/api/donations", authenticateToken, async (req, res) => {
  try {
    const [donations] = await pool.execute(
      "SELECT id, donor_name, amount, donate_where, method, account_details, message, created_at FROM donations WHERE user_id = ? ORDER BY id DESC",
      [req.user.id]
    );

    res.json(donations);
  } catch (err) {
    console.error("❌ Fetch Donations Error:", err);
    res.status(500).json({ error: "Server error" });
  }
});

// Get donation by ID
app.get("/api/donations/:id", authenticateToken, async (req, res) => {
  try {
    const { id } = req.params;
    const [donations] = await pool.execute(
      "SELECT * FROM donations WHERE id = ? AND user_id = ?",
      [id, req.user.id]
    );

    if (!donations.length)
      return res.status(404).json({ error: "Donation not found" });
    res.json(donations[0]);
  } catch (err) {
    console.error("❌ Fetch Donation by ID Error:", err);
    res.status(500).json({ error: "Server error" });
  }
});

// ------------------ ANNUAL RECEIPTS ------------------
app.get("/api/annual-receipts", authenticateToken, async (req, res) => {
  try {
    const userId = req.user.id;

    const [rows] = await pool.execute(
      `SELECT YEAR(created_at) AS year,
              SUM(amount) AS amount,
              COUNT(*) AS count,
              GROUP_CONCAT(donate_where SEPARATOR ', ') AS statement
       FROM donations
       WHERE user_id = ?
       GROUP BY YEAR(created_at)
       ORDER BY YEAR(created_at) DESC`,
      [userId]
    );

    res.json(rows);
  } catch (err) {
    console.error("❌ Annual Receipts Error:", err);
    res.status(500).json({ error: "Server error" });
  }
});

// ------------------ CONTACT ------------------
app.post("/api/contact", async (req, res) => {
  const { name, email, phone, message } = req.body;
  try {
    await pool.execute(
      "INSERT INTO contact_messages (name, email, phone, message) VALUES (?, ?, ?, ?)",
      [name, email, phone || null, message || null]
    );

    res.json({ message: "Your message has been saved successfully!" });
  } catch (err) {
    console.error("❌ Contact Error:", err);
    res.status(500).json({ error: "Something went wrong!" });
  }
});

// ------------------ NEWSLETTER ------------------
app.post("/api/newsletter", async (req, res) => {
  const { email } = req.body;
  if (!email) return res.status(400).json({ error: "Email is required" });

  try {
    await pool.execute("INSERT INTO newsletter_subscribers (email) VALUES (?)", [
      email,
    ]);
    res.json({ message: "Subscribed successfully!" });
  } catch (err) {
    if (err.code === "ER_DUP_ENTRY")
      return res.status(400).json({ error: "This email is already subscribed" });
    console.error("❌ Newsletter Error:", err);
    res.status(500).json({ error: "Server error" });
  }
});

// ------------------ SERVE FRONTEND ------------------
app.use(express.static(path.join(__dirname, "../safehaven-frontend")));
app.use((req, res) => {
  res.sendFile(path.join(__dirname, "../safehaven-frontend", "index.html"));
});

// ------------------ START SERVER ------------------
const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
  console.log(`✅ Server running on http://localhost:${PORT}`);
});
