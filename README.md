# 🌿 Virtual Herbal Garden

An interactive web application that provides information about medicinal plants, their benefits, uses, growing conditions and precautions. The platform also includes an AI-powered Herbal Assistant to help users explore herbal information.

## 📌 Project Overview

Virtual Herbal Garden is a full-stack web application designed to make medicinal plant information accessible through a user-friendly digital platform.

Users can explore different medicinal plants, search for information and interact with an AI-based assistant.

## ✨ Key Features

- **Medicinal Plant Directory:** Explore 30+ medicinal plants with their scientific names, benefits, uses and precautions.
- **Search Functionality:** Search and discover plants using plant names and related information.
- **AI Herbal Assistant:** Integrated Google Gemini API to provide an interactive herbal information assistant.
- **Admin Panel:** Admin login and functionality to add and delete plant records.
- **Dynamic Database:** MySQL integration for storing and managing plant information.
- **Responsive Interface:** User-friendly frontend for browsing plant information.

## 🛠️ Technologies Used

| Category | Technologies |
|---|---|
| Frontend | HTML, CSS, Bootstrap, JavaScript |
| Backend | Node.js, Express.js |
| Database | MySQL |
| AI Integration | Google Gemini API |
| Tools | VS Code, MySQL Workbench, Git, GitHub |

## 📂 Project Structure

```text
Virtual-Herbal-Garden/
│
├── DATABASE/
│   ├── herbal_garden_setup.sql
│   └── Herbal_Garden_Plant_Data.xlsx
│
├── herbal-backend/
│   ├── config/
│   ├── controllers/
│   ├── routes/
│   ├── frontend/
│   ├── server.js
│   ├── package.json
│   └── plants.json
│
├── virtual herbal garden drontend/
│   └── virtual herbal garden/
│       └── frontend/
│
├── .gitignore
└── README.md
```

## ⚙️ Setup and Installation

### 1. Clone the repository

```bash
git clone https://github.com/Aditi281/VIRTUAL-HERBAL-GARDEN.git
```

### 2. Navigate to the backend folder

```bash
cd VIRTUAL-HERBAL-GARDEN/herbal-backend
```

### 3. Install dependencies

```bash
npm install
```

### 4. Configure environment variables

Create a `.env` file inside the backend folder and configure the required database credentials and Gemini API key.

Use the variable names expected by the backend source code. Do not upload your `.env` file or API key to GitHub.

### 5. Configure the database

- Create the MySQL database.
- Import the SQL setup file from the `DATABASE` folder.
- Configure the database connection in the backend.

### 6. Start the application

```bash
node server.js
```

Open the frontend using the configured local server or the appropriate frontend URL.

## 🤖 AI Integration

The application integrates the Google Gemini API to provide an AI-powered Herbal Assistant, allowing users to interact with the application and explore herbal information.

## 🎯 Project Objective

To create an accessible digital platform that combines medicinal plant information, database management and AI integration to improve the way users explore herbal resources.

## 👩‍💻 Developed By

**Aditi Gupta**

B.Tech – Information Technology

DY Patil University

---

*Built as an academic full-stack web development project.*
