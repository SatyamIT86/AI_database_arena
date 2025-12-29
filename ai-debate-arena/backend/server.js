const express = require('express');
const cors = require('cors');
const dotenv = require('dotenv');
const aiController = require('./controllers/aiController');

dotenv.config();

const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());
app.use(express.json());

// API Routes
app.post('/api/ask-all-ais', aiController.askAllAis);

// Root endpoint for testing
app.get('/', (req, res) => {
  res.send('AI Debate Arena Backend is Running');
});

app.listen(PORT, () => {
  console.log(`Server is running on http://localhost:${PORT}`);
});
