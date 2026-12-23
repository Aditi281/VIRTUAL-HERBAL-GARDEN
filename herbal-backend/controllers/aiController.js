const { GoogleGenAI } = require("@google/genai");

const ai = new GoogleGenAI({
    apiKey: process.env.GEMINI_API_KEY
});

console.log("Gemini API key loaded:", !!process.env.GEMINI_API_KEY);

// Ordered fallback chain: try the best current free-tier model first,
// drop down to the next one if it's unavailable / rate-limited.
// gemini-2.5-flash is being cut off for many accounts ahead of its
// official retirement, so it's kept only as a last-ditch fallback.
const MODEL_CHAIN = [
    "gemini-3-flash-preview",
    "gemini-3.1-flash-lite",
    "gemini-2.5-flash"
];

const SYSTEM_INSTRUCTION = `
You are the AI Herbal Assistant for Virtual Herbal Garden.

Answer questions about medicinal plants in simple and easy language.

Explain:
- Traditional uses
- General benefits
- General precautions
- Basic medicinal plant information

Do not diagnose diseases.
Do not prescribe medicines.
Do not tell users to replace medical treatment.

If the question is unrelated to medicinal plants,
politely explain that you are designed mainly to help
with medicinal plants.
`;

async function generateWithFallback(message) {
    let lastError;

    for (const model of MODEL_CHAIN) {
        try {
            const response = await ai.models.generateContent({
                model,
                contents: message,
                config: {
                    systemInstruction: SYSTEM_INSTRUCTION
                }
            });

            console.log(`GEMINI RESPONSE RECEIVED (model: ${model})`);
            return { text: response.text, modelUsed: model };

        } catch (error) {
            lastError = error;
            const status = error?.status || error?.code;
            const isRetryable = status === 429 || status === 404 || status === 503;

            console.warn(`Model "${model}" failed (${status || "unknown"}): ${error.message}`);

            if (!isRetryable) {
                throw error;
            }
            // otherwise fall through and try the next model in the chain
        }
    }

    throw lastError;
}

const chatWithAI = async (req, res) => {
    console.log("BODY RECEIVED:", req.body);

    try {
        const message = req.body.message;

        if (!message) {
            return res.status(400).json({
                reply: "Please provide a question."
            });
        }

        const { text, modelUsed } = await generateWithFallback(message);

        res.json({
            reply: text,
            model: modelUsed
        });

    } catch (error) {
        console.error("GEMINI ERROR:", error);

        res.status(500).json({
            reply: "AI Error: " + error.message
        });
    }
};

module.exports = {
    chatWithAI
};