const db = require("../config/db");

// 💾 ADD STORY
exports.addStory = (req, res) => {
  const { user_id, category, story } = req.body;

  const sql =
    "INSERT INTO stories (user_id, category, story) VALUES (?, ?, ?)";

  db.query(sql, [user_id, category, story], (err) => {
    if (err) return res.json({ success: false });

    res.json({ success: true, message: "Story saved" });
  });
};

// 📥 GET STORIES
exports.getStories = (req, res) => {
  const user_id = req.params.user_id;

  const sql =
    "SELECT * FROM stories WHERE user_id = ? ORDER BY id DESC";

  db.query(sql, [user_id], (err, result) => {
    if (err) return res.json([]);

    res.json(result);
  });
};