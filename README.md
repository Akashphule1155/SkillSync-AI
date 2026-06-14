# SkillSync – AI Career Skill Tracker

Full-stack web application to track professional skills and get AI-driven recommendations based on job market trends.

## Technology Stack

| Layer    | Technologies                          |
|----------|----------------------------------------|
| Backend  | Java 17, Spring Boot 3, MongoDB, JWT, Lombok, Maven |
| Frontend | React 18, Vite, Tailwind CSS, Axios, Chart.js, React Router |

## Quick start (Windows)

1. Install **JDK 17+**, **Node.js**, and **MongoDB** (MongoDB service running).
2. In PowerShell, go to the project folder and run:

   ```powershell
   .\Run-SkillSync.ps1
   ```

   This opens two windows: backend and frontend. When the frontend shows `localhost:3000`, open **http://localhost:3000** in your browser (not in PowerShell).

## Project Structure

```
SkillSync – AI Based Career Skill Tracker/
├── backend/
│   ├── src/main/java/com/skillsync/
│   │   ├── config/          # Security, CORS
│   │   ├── controller/      # REST controllers
│   │   ├── model/           # Entities + DTOs
│   │   ├── repository/      # MongoDB repositories
│   │   ├── security/        # JWT filter, UserDetails, JwtUtil
│   │   ├── service/         # Business logic
│   │   └── SkillSyncApplication.java
│   ├── src/main/resources/
│   │   └── application.properties
│   └── pom.xml
├── frontend/
│   ├── src/
│   │   ├── components/     # Layout, Sidebar, Header, SkillBadge
│   │   ├── hooks/          # useAuth, useDarkMode
│   │   ├── pages/          # Login, Register, Dashboard, SkillManager, Recommendations, Progress
│   │   └── services/       # api.js (Axios)
│   ├── index.html
│   ├── package.json
│   ├── tailwind.config.js
│   └── vite.config.js
└── README.md
```

## Prerequisites

- **Java 17+** (required)
- **Maven 3.8+** (optional on Windows if you use `run-backend.ps1` — it downloads portable Maven once into `backend/.tools/`)
- **Node.js 18+** and npm
- **MongoDB** (local or Atlas) running and reachable

## Backend Setup & Run

1. **MongoDB**  
   - Install and start MongoDB, or use a cloud URI.  
   - Default config: `mongodb://localhost:27017/skillsync`

2. **Configure (optional)**  
   - Edit `backend/src/main/resources/application.properties` if needed:
     - `spring.data.mongodb.uri` – MongoDB connection string  
     - `jwt.secret` – Secret for JWT (use a long random string in production)  
     - `app.cors.allowed-origins` – Frontend origin (default `http://localhost:3000`)

3. **Run (Windows – no Maven install needed)**

   In PowerShell, from the project folder:

   ```powershell
   cd backend
   .\run-backend.ps1
   ```

   The first run downloads Apache Maven into `backend/.tools/` (about 9 MB).

4. **Run (with Maven on PATH)**

   ```bash
   cd backend
   mvn clean install
   mvn spring-boot:run
   ```

   API base: **http://localhost:8080**

## Frontend Setup & Run

1. **Install dependencies**

   ```bash
   cd frontend
   npm install
   ```

   **Windows shortcut:** `.\run-frontend.ps1` (runs `npm install` if needed, then `npm run dev`).

2. **Configure API URL (optional)**  
   - By default the app uses `http://localhost:8080`.  
   - To override, create `.env` in `frontend/`:
     ```
     VITE_API_URL=http://localhost:8080
     ```

3. **Run dev server**

   ```bash
   npm run dev
   ```

   App: **http://localhost:3000**

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST   | `/api/auth/register` | Register user |
| POST   | `/api/auth/login`    | Login (returns JWT) |
| POST   | `/api/skills/add`   | Add skill (auth) |
| PUT    | `/api/skills/update/{skillId}` | Update skill (auth) |
| DELETE | `/api/skills/delete/{skillId}` | Delete skill (auth) |
| GET    | `/api/skills/list`  | List user skills (auth) |
| GET    | `/api/recommendations` | AI recommendations + trending (auth) |
| POST   | `/api/progress`     | Create/update progress (auth) |
| GET    | `/api/progress`     | Get user progress (auth) |
| GET    | `/api/progress/analytics` | Analytics for charts (auth) |
| GET    | `/api/trending`     | Trending skills (auth) |
| POST   | `/api/trending/refresh` | Refresh trending data (auth) |

**Authentication:** Send JWT in header: `Authorization: Bearer <token>`

## Database Collections (MongoDB)

- **users** – email, password (BCrypt), fullName, role  
- **skills** – userId, name, level (BEGINNER/INTERMEDIATE/EXPERT), category, notes  
- **trending_skills** – name, category, demandScore, description (job trend data)  
- **learning_progress** – userId, skillId, skillName, completionPercentage, weeklyProgress  

## Features

- **Auth:** Register, login, JWT, password encryption (Spring Security + BCrypt)
- **Skills:** Add, update level, delete, list with categories
- **Job trends:** Mock trending skills (replace with real job APIs later)
- **AI recommendations:** Rule-based suggestions from user skills + trending (e.g. Java + SQL → Spring Boot, Microservices)
- **Progress:** Store completion %, weekly progress, analytics for Chart.js
- **UI:** Responsive layout, sidebar nav, dark mode, skill badges, toasts

## Build for Production

**Backend**

```bash
cd backend
mvn clean package
java -jar target/skillsync-backend-1.0.0.jar
```

**Frontend**

```bash
cd frontend
npm run build
```

Serve the `frontend/dist` folder with any static server (e.g. Nginx) and point API requests to your backend URL (e.g. via env `VITE_API_URL` and rebuild).

---

**SkillSync** – Track skills, get recommendations, grow your career.
