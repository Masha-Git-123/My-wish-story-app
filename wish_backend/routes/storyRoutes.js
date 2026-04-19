const express = require("express");
const router = express.Router();

const {
  addStory,
  getStories
} = require("../controllers/storyController");

router.post("/add", addStory);
router.get("/:user_id", getStories);

module.exports = router;