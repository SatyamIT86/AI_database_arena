const { OpenAI } = require('openai');
const Anthropic = require('@anthropic-ai/sdk');
const { GoogleGenerativeAI } = require('@google/generative-ai');
const axios = require('axios');

// Initialize Clients
const getOpenAIClient = () => new OpenAI({ apiKey: process.env.OPENAI_API_KEY });
const getAnthropicClient = () => new Anthropic({ apiKey: process.env.ANTHROPIC_API_KEY });
const getGeminiClient = () => new GoogleGenerativeAI(process.env.GOOGLE_API_KEY);

const askAllAis = async (req, res) => {
    const { question } = req.body;

    if (!question) {
        return res.status(400).json({ error: 'Question is required' });
    }

    // Set headers for Server-Sent Events
    res.setHeader('Content-Type', 'text/event-stream');
    res.setHeader('Cache-Control', 'no-cache');
    res.setHeader('Connection', 'keep-alive');

    const sendEvent = (data) => {
        res.write(`data: ${JSON.stringify(data)}\n\n`);
    };

    try {
        // 1. ChatGPT
        try {
            sendEvent({ model: 'ChatGPT', status: 'thinking' });
            const openai = getOpenAIClient();
            const chatCompletion = await openai.chat.completions.create({
                messages: [{ role: 'user', content: question }],
                model: 'gpt-4o-mini',
            });
            const answer = chatCompletion.choices[0].message.content;
            sendEvent({ model: 'ChatGPT', status: 'done', response: answer });
        } catch (error) {
            console.error('ChatGPT Error:', error.message);
            sendEvent({ model: 'ChatGPT', status: 'error', error: error.message });
        }

        // 2. Claude
        try {
            sendEvent({ model: 'Claude', status: 'thinking' });
            const anthropic = getAnthropicClient();
            const message = await anthropic.messages.create({
                max_tokens: 1024,
                messages: [{ role: 'user', content: question }],
                model: 'claude-3-haiku-20240307',
            });
            const answer = message.content[0].text;
            sendEvent({ model: 'Claude', status: 'done', response: answer });
        } catch (error) {
            console.error('Claude Error:', error.message);
            sendEvent({ model: 'Claude', status: 'error', error: error.message });
        }

        // 3. DeepSeek
        try {
            sendEvent({ model: 'DeepSeek', status: 'thinking' });
            // Using axios for DeepSeek
            const response = await axios.post('https://api.deepseek.com/chat/completions', {
                model: "deepseek-chat",
                messages: [{ role: "user", content: question }]
            }, {
                headers: {
                    'Authorization': `Bearer ${process.env.DEEPSEEK_API_KEY}`,
                    'Content-Type': 'application/json'
                }
            });
            const answer = response.data.choices[0].message.content;
            sendEvent({ model: 'DeepSeek', status: 'done', response: answer });
        } catch (error) {
            console.error('DeepSeek Error:', error.message);
            sendEvent({ model: 'DeepSeek', status: 'error', error: error.message });
        }

        // 4. Grok (xAI)
        try {
            sendEvent({ model: 'Grok', status: 'thinking' });
            // Using axios for Grok
            const response = await axios.post('https://api.x.ai/v1/chat/completions', {
                messages: [{ role: "user", content: question }],
                model: "grok-beta" // Checking latest model name or using standard
            }, {
                headers: {
                    'Authorization': `Bearer ${process.env.XAI_API_KEY}`,
                    'Content-Type': 'application/json'
                }
            });
            const answer = response.data.choices[0].message.content;
            sendEvent({ model: 'Grok', status: 'done', response: answer });
        } catch (error) {
            console.error('Grok Error:', error.message);
            sendEvent({ model: 'Grok', status: 'error', error: error.message });
        }

        // 5. Gemini
        try {
            sendEvent({ model: 'Gemini', status: 'thinking' });
            const genAI = getGeminiClient();
            const model = genAI.getGenerativeModel({ model: "gemini-pro" });
            const result = await model.generateContent(question);
            const response = await result.response;
            const answer = response.text();
            sendEvent({ model: 'Gemini', status: 'done', response: answer });
        } catch (error) {
            console.error('Gemini Error:', error.message);
            sendEvent({ model: 'Gemini', status: 'error', error: error.message });
        }

        // End stream
        res.end();

    } catch (error) {
        console.error('General API Error:', error);
        res.end(); // Ensure stream ends even on catastrophe
    }
};

module.exports = { askAllAis };
