const chatForm = document.getElementById("chatForm");
const messageInput = document.getElementById("message");
const chatBox = document.getElementById("chatBox");

chatForm.addEventListener("submit", async function (event) {

    event.preventDefault();

    const message = messageInput.value.trim();

    if (!message) {
        return;
    }

    // Show user's message
    chatBox.innerHTML += `
        <div class="text-end mb-3">
            <span class="badge bg-success p-2">
                ${message}
            </span>
        </div>
    `;

    messageInput.value = "";

    // Show loading
    const loading = document.createElement("div");

    loading.className = "mb-3";

    loading.innerHTML = `
        <div class="alert alert-light">
            🤖 Thinking...
        </div>
    `;

    chatBox.appendChild(loading);

    chatBox.scrollTop = chatBox.scrollHeight;

    try {

        const response = await fetch("/api/chat", {

            method: "POST",

            headers: {
                "Content-Type": "application/json"
            },

            body: JSON.stringify({
                message: message
            })

        });

        const data = await response.json();

        loading.remove();

        if (!response.ok) {
            throw new Error(data.reply || "Something went wrong");
        }

        // Show AI response
        chatBox.innerHTML += `
            <div class="mb-3">
                <div class="alert alert-success">
                    <strong>🤖 AI:</strong><br>
                    ${data.reply}
                </div>
            </div>
        `;

    } catch (error) {

        loading.remove();

        chatBox.innerHTML += `
            <div class="alert alert-danger">
                ❌ ${error.message}
            </div>
        `;
    }

    chatBox.scrollTop = chatBox.scrollHeight;
});