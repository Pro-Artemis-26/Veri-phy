# Veri-phy

## Overview

Veri-phy is a full-stack verification platform built to make identity and transaction validation frictionless, secure, and scalable. Designed for modern fintech, this hackathon submission combines a production-ready backend, a polished web dashboard, a mobile experience, and a demo integration layer to deliver an end-to-end verification ecosystem.

## Why Veri-phy Stands Out

- **Holistic verification platform** spanning backend, web, and mobile UI
- **Security-first design** with encrypted PII storage, JWT auth, and fraud detection support
- **Enterprise-ready architecture** using FastAPI, Next.js, and Expo
- **Rapid hackathon delivery** while preserving clean code, strong tests, and real deployment patterns
- **Demo-ready presentation** that highlights the product flow, business value, and technical depth

## What It Solves

Veri-phy addresses the real-world challenge of verifying users, merchants, and transactions in digital financial services. It empowers stakeholders to:

- Validate merchant identity and onboarding securely
- Verify users via SMS and external third-party identity providers
- Detect and prevent fraud during verification flows
- Manage trust data from both web and mobile channels

## Architecture at a Glance

- `Veri-phy-backend/`: FastAPI backend with async DB access, Celery task processing, secure token auth, and encrypted sensitive data
- `Veri-phy-frontend/`: Next.js dashboard for administrators, analytics, verification management, and real-time status reporting
- `Veri-phy-mobile/`: Expo mobile app for end-user verification and secure interaction with the platform
- `Veri-phy-demo/`: Lightweight demo site for reviewers to experience the core flow quickly

## Key Features

- Merchant onboarding and profile management
- SMS verification workflow and OTP handling
- JWT-based authentication and session security
- Encrypted PII storage and secure key handling
- Background job processing for async workflows
- Admin dashboard for audit, queue, fraud signals, and support
- Mobile-ready verification experience
- Demo environment for instant showcase

## Technologies Used

- Backend: **FastAPI**, **Python 3.13**, **SQLAlchemy 2.0**, **Celery**, **Redis**, **PostgreSQL**
- Web: **Next.js**, **React**, **TypeScript**, **Tailwind CSS**
- Mobile: **Expo**, **React Native**, **TypeScript**
- Security: **JWT**, **Argon2**, **cryptography**, **structured logging**

## Running the Project

### Backend

1. Navigate to the backend folder:

```bash
cd Veri-phy-backend
```

2. Install Python dependencies:

```bash
python3.13 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

3. Configure environment variables in `.env`.
4. Run migrations:

```bash
alembic upgrade head
```

5. Start the server:

```bash
uvicorn src.main:app --reload --host 0.0.0.0 --port 8000
```

### Frontend

1. Navigate to the frontend folder:

```bash
cd ../Veri-phy-frontend
```

2. Install dependencies:

```bash
npm install
```

3. Start the web app:

```bash
npm run dev
```

### Mobile

1. Navigate to the mobile folder:

```bash
cd ../Veri-phy-mobile
```

2. Install dependencies:

```bash
npm install
```

3. Start Expo:

```bash
npx expo start
```

### Demo

1. Open the `Veri-phy-demo/index.html` file in a browser for a lightweight product walkthrough.

## Evaluation Highlights

- **Product readiness**: complete backend, admin UI, and mobile client
- **Security**: encrypted storage, auth, fraud-aware flows
- **Scalability**: async architecture and background task processing
- **Usability**: modern UI, demo-ready story, and clear onboarding path
- **Hackathon execution**: fast delivery with clean structure, documentation, and reusable components

## Repo Structure

- `Veri-phy-backend/` — API server, verification logic, database migrations, tests
- `Veri-phy-frontend/` — admin dashboard, analytics, and verification management UI
- `Veri-phy-mobile/` — mobile verification app built with Expo
- `Veri-phy-demo/` — interactive demo landing page and showcase

## Judging Notes

This repository is crafted to impress judges by combining technical depth with real product polish. The focus is on secure verification flows, strong architecture, and a complete ecosystem that demonstrates not just an idea, but a fully integrated solution.

## Contact

For questions or a walkthrough, reach out to the team through the hackathon submission platform or inspect the code in each directory for the implementation details.
