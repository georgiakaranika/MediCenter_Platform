# MediCenter

A cloud-based healthcare management platform built with Docker Compose, combining a low-code Appsmith UI, custom microservices, and AI-generated health tips.

## Overview

MediCenter is a healthcare management application that lets patients browse doctors, book appointments, manage a medication cart, and receive personalized AI health tips. The platform runs as a multi-container Docker environment, integrating a low-code UI (Appsmith), custom Node.js APIs, a relational database, and external data/AI services.

## Features

- Personalized home page with AI-generated daily health tips (Groq API)
- Doctor directory with experience/rating details and appointment booking
- Favorites list for preferred doctors
- Appointments overview
- Pharmacy page with medication list (via OpenFDA), cart, and checkout

## Tech Stack

- **Containerization:** Docker, Docker Compose
- **UI:** Appsmith (low-code platform)
- **Backend:** Node.js microservices (Doctors API, Drugs API)
- **Database:** MariaDB, Adminer (DB admin UI)
- **External integrations:** Groq API (AI health tips), OpenFDA (medication data), Firebase Firestore (logging)

## Screenshots

| Sign In | Home — AI Health Tips |
|---|---|
| ![Sign In](screenshots/sign-in.png) | ![Home](screenshots/home.png) |

| Doctors | Appointments |
|---|---|
| ![Doctors](screenshots/doctors.png) | ![Appointments](screenshots/appointments.png) |

**Pharmacy**
![Pharmacy](screenshots/pharmacy.png)

## Setup & Installation

### Prerequisites
- Docker Desktop (Windows/Mac) or Docker Engine (Linux) — [Download here](https://www.docker.com/products/docker-desktop/)

### Steps
1. Clone or download this repository
2. Create a `.env` file in the root folder with the following variables:
   ```
   MYSQL_ROOT_PASSWORD=your_root_password
   MYSQL_DATABASE=medicenter_db
   MYSQL_USER=your_username
   MYSQL_PASSWORD=your_password
   ```
3. Start the services:
   ```
   docker-compose up -d
   ```
4. Verify all containers are running:
   ```
   docker-compose ps
   ```
   All services should show status `Up`.

### Accessing the Services
- **Appsmith (UI):** http://localhost — register an admin account on first login
- **Adminer (Database):** http://localhost:8081 — Server: `my-db`, DB: `medicenter_db` (use credentials from your `.env`)

### Configuring Datasources
After importing the MediCenter application into Appsmith, sensitive credentials are stripped automatically and must be re-entered manually:

| Datasource | Configuration |
|---|---|
| **DrugsAPI** | URL: `http://drugs-api:3000` |
| **DoctorsAPI** | URL: `http://doctors-api:3000/doctors` |
| **MediCenter_DB** | Host: `my-db` · Port: `3306` · credentials from your `.env` |
| **GenAI (Groq)** | URL: `https://api.groq.com/openai/v1/chat/completions` — requires your own API key from [console.groq.com](https://console.groq.com) |
| **FirestoreDB** | URL: `https://medicenter-logs.firebaseio.com` — requires your own Firebase service account credentials |

### Demo Login
```
Email: giorgos@test.com
Password: 12345678901
```

## Credits

Developed individually as part of the MSc in Information Systems and Services, University of Piraeus (Cloud Computing course).
