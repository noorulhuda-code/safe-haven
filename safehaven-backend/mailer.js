const nodemailer = require("nodemailer");

// create transporter
const transporter = nodemailer.createTransport({
  host: "smtp.gmail.com",
  port: 587,              // TLS port
  secure: false,          // false for TLS, true for SSL (465)
  auth: {
    user: "Safe.haven2608@gmail.com",       // your Gmail address
    pass: "znlbflquyeztnfbx"     // your Gmail App Password
  }
});

// send test email
async function sendTestEmail() {
  try {
    await transporter.sendMail({
      from: '"Safe Haven" <yourgmail@gmail.com>',
      to: "recipient@example.com",
      subject: "Test Email from Node.js",
      html: "<h2>Hello!</h2><p>This is a test email.</p>"
    });
    console.log("✅ Email sent successfully");
  } catch (err) {
    console.error("❌ Email failed:", err);
  }
}

sendTestEmail();
