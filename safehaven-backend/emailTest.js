const sendMail = require("./mailer");

async function test() {
  await sendMail(
    "recipient@example.com",
    "Test Email from Safe Haven",
    "<h2>Hello!</h2><p>This is a test email.</p>"
  );
}

test();
