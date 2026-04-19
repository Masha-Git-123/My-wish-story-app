const db = require("../config/db");

// 👤 SIGNUP
exports.signup = (req, res) => {
  const { email, password } = req.body;

  const sql = "INSERT INTO users (email, password) VALUES (?, ?)";

  db.query(sql, [email, password], (err) => {
    if (err) return res.json({ success: false, err });

    res.json({ success: true, message: "User created" });
  });
};

// 🔐 LOGIN
exports.login = (req, res) => {
  const { email, password } = req.body;

  const sql = "SELECT * FROM users WHERE email = ? AND password = ?";

  db.query(sql, [email, password], (err, result) => {
    if (err) return res.json({ success: false });

    if (result.length > 0) {
      res.json({
        success: true,
        user: result[0]
      });
    } else {
      res.json({ success: false, message: "Invalid login" });
    }
  });
};