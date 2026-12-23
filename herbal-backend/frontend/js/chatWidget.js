// Floating AI Herbal Assistant widget
// Include this script on any page (after Bootstrap) to add a
// chat button + slide-in panel connected to /api/chat

(function () {

    // ---- Inject styles ----
    const style = document.createElement("style");
    style.textContent = `
        #herbalChatToggle {
            position: fixed;
            bottom: 24px;
            right: 24px;
            width: 76px;
            height: 76px;
            border-radius: 50%;
            background: #198754;
            color: #fff;
            border: none;
            box-shadow: 0 4px 14px rgba(0,0,0,0.25);
            font-size: 38px;
            z-index: 1050;
            cursor: pointer;
        }

        #herbalChatPanel {
            position: fixed;
            top: 0;
            right: -380px;
            width: 360px;
            max-width: 90vw;
            height: 100%;
            background: #fff;
            box-shadow: -4px 0 16px rgba(0,0,0,0.2);
            z-index: 1049;
            display: flex;
            flex-direction: column;
            transition: right 0.3s ease;
        }

        #herbalChatPanel.open {
            right: 0;
        }

        #herbalChatBox {
            flex: 1;
            overflow-y: auto;
            padding: 16px;
        }

        @media (max-width: 480px) {
            #herbalChatPanel {
                width: 100vw;
                right: -100vw;
            }
        }
    `;
    document.head.appendChild(style);

    // ---- Inject markup ----
    const wrapper = document.createElement("div");
    wrapper.innerHTML = `
        <button id="herbalChatToggle" title="Ask AI Herbal Assistant">🤖</button>

        <div id="herbalChatPanel">

            <div class="card-header bg-success text-white d-flex justify-content-between align-items-center p-3">
                <h6 class="mb-0">🤖 AI Herbal Assistant</h6>
                <button id="herbalChatClose" class="btn-close btn-close-white"></button>
            </div>

            <div id="herbalChatBox">
                <div class="alert alert-light">
                    👋 Hi! Ask me anything about medicinal plants.
                </div>
            </div>

            <div class="card-footer p-2">
                <form id="herbalChatForm" class="d-flex gap-2">
                    <input
                        type="text"
                        id="herbalChatInput"
                        class="form-control"
                        placeholder="Ask about a medicinal plant..."
                        required>
                    <button type="submit" class="btn btn-success">Send</button>
                </form>
            </div>

        </div>
    `;
    document.body.appendChild(wrapper);

    // ---- Behaviour ----
    const toggleBtn = document.getElementById("herbalChatToggle");
    const closeBtn = document.getElementById("herbalChatClose");
    const panel = document.getElementById("herbalChatPanel");
    const form = document.getElementById("herbalChatForm");
    const input = document.getElementById("herbalChatInput");
    const chatBox = document.getElementById("herbalChatBox");

    toggleBtn.addEventListener("click", () => panel.classList.add("open"));
    closeBtn.addEventListener("click", () => panel.classList.remove("open"));

    form.addEventListener("submit", async function (event) {
        event.preventDefault();

        const message = input.value.trim();
        if (!message) return;

        chatBox.innerHTML += `
            <div class="text-end mb-3">
                <span class="badge bg-success p-2">${message}</span>
            </div>
        `;

        input.value = "";

        const loading = document.createElement("div");
        loading.className = "mb-3";
        loading.innerHTML = `<div class="alert alert-light">🤖 Thinking...</div>`;
        chatBox.appendChild(loading);
        chatBox.scrollTop = chatBox.scrollHeight;

        try {
            const response = await fetch("/api/chat", {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({ message: message })
            });

            const data = await response.json();
            loading.remove();

            if (!response.ok) {
                throw new Error(data.reply || "Something went wrong");
            }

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
                <div class="alert alert-danger">❌ ${error.message}</div>
            `;
        }

        chatBox.scrollTop = chatBox.scrollHeight;
    });

})();