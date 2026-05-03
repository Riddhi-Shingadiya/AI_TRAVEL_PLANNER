const express = require("express");
const axios = require("axios");
const cors = require("cors");

const app = express();
app.use(express.json());
app.use(cors());

require("dotenv").config();

const PORT = process.env.PORT || 3000;
const API_KEY = process.env.API_KEY;
console.log("API:", process.env.API_KEY);

app.get("/", (req, res) => {
  res.send("API is running 🚀");
});

app.post("/generate", async (req, res) => {

  console.log("Request received:", req.body);

  const { city, days, budget } = req.body;

  try {
    const response = await axios.post(
      "https://api.groq.com/openai/v1/chat/completions",
      {
//model: "llama-3.1-8b-instant",
model: "gpt-oss-safeguard-20b",
        messages: [
          {
            role: "user",
content: `Create a detailed ${days}-day travel itinerary for ${city} within a budget of ${budget}.

STRICT RULES:
- Do NOT use ** or markdown
- Follow EXACT format below
- Do NOT skip any day

FORMAT:

Day 1:
Morning: ...
Afternoon: ...
Evening: ...
Food: ...
Tips: ...

Day 2:
Morning: ...
Afternoon: ...
Evening: ...
Food: ...
Tips: ...

Continue until Day ${days}.
`          }
        ],
           temperature: 0.7,
            max_tokens: 3000
      },
      {
        headers: {
          Authorization: `Bearer ${API_KEY}`,
          "Content-Type": "application/json"
        }
      }
    );

    res.json(response.data);
  } catch (e) {
  console.error("FULL ERROR:", e.response?.data || e.message); // ✅ IMPORTANT
  res.status(500).json({ error: e.response?.data || e.message });

  }

});

app.listen(PORT, () => console.log("Server running on port" + PORT));