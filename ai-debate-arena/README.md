# AI Debate Arena

A Flutter + Node.js application that allows you to ask a single question and receive sequential responses from 5 different AI models (ChatGPT, Claude, DeepSeek, Grok, and Gemini).

## Project Structure

```
ai-debate-arena/
├── backend/            # Express.js server
│   ├── .env           # API Keys configuration
│   └── server.js      # Main server logic with SSE
├── frontend/           # Flutter application
│   ├── lib/
│   │   ├── main.dart
│   │   ├── services/  # API & State Management
│   │   └── screens/   # UI Screens
└── README.md
```

## Prerequisites

- [Node.js](https://nodejs.org/) (v14+)
- [Flutter SDK](https://flutter.dev/) (v3.0+)
- API Keys for:
    - OpenAI
    - Anthropic
    - DeepSeek
    - xAI (Grok)
    - Google Gemini

## Setup Instructions

### 1. Backend Setup

1.  Navigate to the `backend` directory:
    ```bash
    cd backend
    ```
2.  Install dependencies:
    ```bash
    npm install
    ```
3.  Configure API Keys:
    - Open `.env` file in the `backend` folder.
    - Replace `your_key_here` with your actual API keys.
    ```env
    OPENAI_API_KEY=sk-...
    ANTHROPIC_API_KEY=sk-ant-...
    DEEPSEEK_API_KEY=...
    XAI_API_KEY=...
    GOOGLE_API_KEY=...
    PORT=3000
    ```
4.  Start the server:
    ```bash
    node server.js
    ```
    - The server will start on `http://localhost:3000`.

### 2. Frontend Setup

1.  Open a new terminal and navigate to the `frontend` directory:
    ```bash
    cd frontend
    ```
2.  Get dependencies:
    ```bash
    flutter pub get
    ```
3.  Run the application (Windows Desktop):
    ```bash
    flutter run -d windows
    ```
    - *Note: You can also run on Chrome (`-d chrome`) or macOS (`-d macos`) if supported.*

## Usage

1.  Launch the app.
2.  Type your question in the input box (e.g., "Explain Quantum Computing in one sentence").
3.  Click **"Ask All AIs"**.
4.  Watch as each AI model thinks and responds in sequence!

## Troubleshooting

- **Server Error**: Ensure `backend` is running and `.env` has valid keys.
- **Connection Refused**: Ensure backend is on port 3000 and frontend is pointing to `http://localhost:3000/api`.
- **Flutter Build Errors**: Run `flutter doctor` to check your environment.
