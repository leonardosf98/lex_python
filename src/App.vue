<template>
  <div class="chatbot-container">
    <!-- Header -->
    <div class="chatbot-header">
      <h2 class="chatbot-title">Assistente Virtual</h2>
    </div>

    <!-- Mensagens -->
    <div class="messages-area" ref="messagesArea">
      <div v-for="(m, i) in messages" :key="i" :class="['message', m.sender]">
        <div class="message-bubble">
          {{ m.text }}
        </div>
      </div>
      <div v-if="isTyping" class="message bot">
        <div class="message-bubble typing-indicator">
          Digitando...
        </div>
      </div>
    </div>

    <!-- Input -->
    <div class="chatbot-input-container">
      <input
        v-model="userInput"
        @keyup.enter="sendMessage"
        placeholder="Digite sua mensagem..."
        class="chatbot-input"
        :disabled="isTyping"
      />
      <button @click="sendMessage" class="send-button" :disabled="isTyping || !userInput.trim()">
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"
          fill="none" stroke="currentColor" stroke-width="2"
          stroke-linecap="round" stroke-linejoin="round"
          class="send-icon">
          <line x1="22" y1="2" x2="11" y2="13"></line>
          <polygon points="22 2 15 22 11 13 2 9 22 2"></polygon>
        </svg>
      </button>
    </div>
  </div>
</template>

<script>
import {  RecognizeTextCommand } from '@aws-sdk/client-lex-runtime-v2';
import { lexClient } from './aws';
import { v4 as uuidv4 } from 'uuid';

export default {
  name: "LexChatbot",
  data() {
    return {
      userInput: "",
      messages: [],
      isTyping: false,
      sessionId: null,
    }
  },
  created() {
    this.sessionId = uuidv4();
  },
  methods: {
    async sendMessage() {
      if (!this.userInput.trim() || this.isTyping) return

      const currentInput = this.userInput
      this.messages.push({ sender: "user", text: currentInput })
      this.userInput = ""
      this.scrollToBottom()

      try{
        this.isTyping = true;
        const command = new RecognizeTextCommand({
          botId: process.env.VUE_APP_LEX_BOT_ID,
          botAliasId: process.env.VUE_APP_LEX_BOT_ALIAS_ID,
          localeId: "pt_BR",
          sessionId: this.sessionId,
          text: currentInput,
        })

      const response = await lexClient.send(command);

      const messages = response.messages || [];
      if (Array.isArray(messages)) {
          messages.forEach((msg) =>
            this.messages.push({ sender: "bot", text: msg.content })
          );
        } else if (response.message) {
          this.messages.push({ sender: "bot", text: response.message });
        }
      } catch (error) {
        console.error("Erro ao enviar mensagem para o Lex:", error);
        this.messages.push({ sender: "bot", text: "Desculpe, ocorreu um erro ao processar sua mensagem." });
      } finally {
        this.isTyping = false;
        this.scrollToBottom();
      }
    },
    scrollToBottom() {
      this.$nextTick(() => {
        const el = this.$refs.messagesArea
        if (el) el.scrollTop = el.scrollHeight
      })
    }
  }
}
</script>

<style scoped>
:root {
  --primary-blue: #007bff;
  --secondary-blue: #0056b3;
  --light-gray: #f0f2f5;
  --dark-gray: #333;
}

.chatbot-container {
  font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
  max-width: 100vw;
  margin: 0 auto;
  overflow: hidden;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
  background-color: #fff;
  display: flex;
  flex-direction: column;
  height: 100%;
}

.chatbot-header {
  background-color: #0056b3;
  color: #fff;
  padding: 1.5rem 1rem;
  text-align: center;
  border-bottom: 2px solid #004494;
}

.chatbot-title {
  margin: 0;
  font-size: 1.5rem;
}

.messages-area {
  flex-grow: 1;
  padding: 1rem;
  overflow-y: auto;
  background-color: var(--light-gray);
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.message {
  display: flex;
  max-width: 80%;
}

.message.user {
  justify-content: flex-end;
  align-self: flex-end;
}

.message.bot {
  justify-content: flex-start;
  align-self: flex-start;
}

.message-bubble {
  padding: 0.75rem 1rem;
  border-radius: 18px;
  line-height: 1.4;
  word-wrap: break-word;
  white-space: pre-wrap;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}

.user .message-bubble {
  background-color: #007bff;
  color: #fff;
  border-bottom-right-radius: 4px;
}

.bot .message-bubble {
  background-color: #e2e8f0;
  color: var(--dark-gray);
  border-bottom-left-radius: 4px;
}

.typing-indicator {
  font-style: italic;
  color: #666;
}

.chatbot-input-container {
  display: flex;
  padding: 1rem;
  background-color: #fff;
  border-top: 1px solid #ccc;
  gap: 0.5rem;
}

.chatbot-input {
  flex-grow: 1;
  padding: 0.75rem 1rem;
  border: 1px solid #ccc;
  border-radius: 25px;
  font-size: 1rem;
  outline: none;
  transition: border-color 0.2s;
}

.chatbot-input:focus {
  border-color: #007bff;
}

.send-button {
  background-color: #007bff;
  border: none;
  border-radius: 50%;
  width: 45px;
  height: 45px;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: background-color 0.2s;
}

.send-button:hover {
  background-color: var(--secondary-blue);
}

.send-icon {
  width: 20px;
  height: 20px;
  color: #fff;
}
</style>
