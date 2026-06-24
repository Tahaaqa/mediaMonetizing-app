
<div align="center">

<img src="https://img.shields.io/badge/Lumio-Pay--to--Unlock%20Platform-6366f1?style=for-the-badge&logoColor=white" alt="Lumio" />

# 🔒 Lumio

### Turn your digital content into instant revenue — no middlemen, no accounts, just one secure link.

[![React](https://img.shields.io/badge/React-20232A?style=flat-square&logo=react&logoColor=61DAFB)](https://reactjs.org/)
[![Node.js](https://img.shields.io/badge/Node.js-339933?style=flat-square&logo=nodedotjs&logoColor=white)](https://nodejs.org/)
[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)](https://flutter.dev/)
[![MongoDB](https://img.shields.io/badge/MongoDB-4EA94B?style=flat-square&logo=mongodb&logoColor=white)](https://mongodb.com/)
[![Stripe](https://img.shields.io/badge/Stripe-626CD9?style=flat-square&logo=Stripe&logoColor=white)](https://stripe.com/)
[![AWS S3](https://img.shields.io/badge/AWS%20S3-FF9900?style=flat-square&logo=amazons3&logoColor=white)](https://aws.amazon.com/s3/)
[![TypeScript](https://img.shields.io/badge/TypeScript-007ACC?style=flat-square&logo=typescript&logoColor=white)](https://typescriptlang.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=flat-square)](LICENSE)

<br/>

[Features](#-features) · [Tech Stack](#️-tech-stack) · [Architecture](#-architecture) · [Getting Started](#-getting-started) · [Screenshots](#-screenshots) · [Contributing](#-contributing)

</div>

---

## 📖 About

**Lumio** is a cross-platform digital monetization platform that empowers independent creators to sell images, videos, and documents directly to their audience — instantly and securely.

The workflow is simple:
1. **Upload** your content and set your price
2. **Share** your unique pay-to-unlock link
3. **Earn** — buyers pay via Stripe and download immediately, no account required

Built with a **React web dashboard**, a **Flutter mobile app**, and a **Node.js backend**, Lumio handles the full pipeline: media processing, secure cloud storage, payment routing, and instant file delivery — giving creators everything they need to monetize their work worldwide.

---

## ✨ Features

| Feature | Description |
|---|---|
| 🔗 **Pay-to-Unlock Links** | Generate unique secure links for any file with a custom price in seconds |
| 💳 **Frictionless Checkout** | Buyers pay via Stripe and download instantly — no account creation needed |
| 📊 **Multi-Platform Dashboard** | Real-time sales, views, and payout analytics on both web and mobile |
| 🎞️ **Smart Media Processing** | Auto-generates blurred previews and thumbnails via FFmpeg & Sharp |
| ☁️ **Secure Cloud Storage** | All files stored and served via AWS S3 with presigned URLs |
| 🔔 **Push Notifications** | Firebase Cloud Messaging (FCM) for real-time sale alerts on mobile |
| 🪪 **KYC Verification** *(WIP)* | Document review queue for creator withdrawal eligibility |
| 🔐 **Security-First** | JWT auth, rate limiting, XSS protection, CSRF, and MongoDB sanitization |

---

## 🛠️ Tech Stack

### Frontend — Web
| Technology | Purpose |
|---|---|
| React + Vite + TypeScript | Core web framework |
| Tailwind CSS + shadcn/ui + Radix UI | UI components and styling |
| Framer Motion | Animations and transitions |
| Recharts | Sales and analytics charts |
| Embla Carousel | Media carousel components |

### Mobile — Flutter
| Technology | Purpose |
|---|---|
| Flutter + Dart | Cross-platform mobile framework |
| Flutter BLoC | State management |
| GetIt | Dependency injection |
| Dio | HTTP client |
| Firebase Core + FCM | Push notifications |
| Syncfusion Charts | Analytics visualizations |

### Backend — Node.js
| Technology | Purpose |
|---|---|
| Express.js | REST API framework |
| Stripe SDK | Payment processing |
| AWS SDK v3 (S3) | File storage and presigned URLs |
| FFmpeg + fluent-ffmpeg | Video processing and thumbnails |
| Sharp | Image processing and blur placeholders |
| Multer + Multer-S3 | File upload handling |
| Resend + Nodemailer | Transactional emails |
| Mongoose | MongoDB ODM |

### Infrastructure & Security
| Technology | Purpose |
|---|---|
| MongoDB | Primary database |
| JWT + Bcrypt | Authentication and password hashing |
| Email OTP | Two-factor verification |
| Helmet | HTTP security headers |
| Express Rate Limit | API rate limiting |
| XSS-Clean + CSURF | XSS and CSRF protection |
| Express Mongo Sanitize | NoSQL injection prevention |
| Vercel | Web frontend deployment |

---

## 🏗️ Architecture

```
lumio/
├── 📁 frontend/          # React + Vite web dashboard
│   ├── src/
│   │   ├── components/   # shadcn/ui + custom components
│   │   ├── pages/        # Route-level page components
│   │   ├── hooks/        # Custom React hooks
│   │   └── lib/          # Utilities and API clients
│
├── 📁 backend/           # Node.js + Express REST API
│   ├── controllers/      # Route handlers
│   ├── models/           # Mongoose schemas
│   ├── routes/           # API route definitions
│   ├── middleware/        # Auth, security, upload middleware
│   └── services/         # Stripe, S3, media processing
│
└── 📁 mobile/            # Flutter app
    ├── lib/
    │   ├── features/     # BLoC feature modules
    │   ├── core/         # DI, networking, shared utils
    │   └── ui/           # Widgets and screens
```

---

## 🚀 Getting Started

### Prerequisites

- Node.js `>= 18.x`
- Flutter SDK `>= 3.x`
- MongoDB instance (local or Atlas)
- AWS S3 bucket
- Stripe account

### 1. Clone the repository

```bash
git clone https://github.com/Tahaaqa/mediaMonetizing-app.git
cd mediaMonetizing-app
```

### 2. Backend setup

```bash
cd backend
npm install
cp .env.example .env
# Fill in your environment variables (see below)
npm run dev
```

### 3. Frontend setup

```bash
cd frontend
npm install
cp .env.example .env
npm run dev
```

### 4. Mobile setup

```bash
cd mobile
flutter pub get
flutter run
```

### Environment Variables

```env
# Backend .env
PORT=5000
MONGODB_URI=your_mongodb_connection_string
JWT_SECRET=your_jwt_secret

# AWS S3
AWS_ACCESS_KEY_ID=your_aws_access_key
AWS_SECRET_ACCESS_KEY=your_aws_secret_key
AWS_REGION=your_region
AWS_BUCKET_NAME=your_bucket_name

# Stripe
STRIPE_SECRET_KEY=your_stripe_secret_key
STRIPE_WEBHOOK_SECRET=your_webhook_secret

# Email
RESEND_API_KEY=your_resend_api_key
```

---

## 📸 Screenshots

> *(Add screenshots of your web dashboard, mobile app, and checkout flow here)*

| Web Dashboard | Mobile App | Checkout Flow |
|---|---|---|
| ![Dashboard](screenshots/dashboard.png) | ![Mobile](screenshots/mobile.png) | ![Checkout](screenshots/checkout.png) |

---

## 🔄 How It Works

```
Creator uploads file + sets price
        ↓
Backend processes media (FFmpeg/Sharp)
        ↓
File stored securely on AWS S3
        ↓
Unique pay-to-unlock link generated
        ↓
Buyer clicks link → sees blurred preview
        ↓
Stripe Checkout → payment confirmed
        ↓
Presigned S3 URL unlocked → instant download
        ↓
Creator receives payout notification (FCM)
```

---

## 🗺️ Roadmap

- [x] Pay-to-unlock link generation
- [x] Stripe checkout integration
- [x] AWS S3 secure file storage
- [x] Media processing (thumbnails, blur previews)
- [x] Flutter mobile app with BLoC
- [x] Real-time analytics dashboard
- [x] Email OTP verification
- [ ] Firebase Authentication integration
- [ ] KYC verification system
- [ ] Creator payout dashboard
- [ ] Subscription-based content access
- [ ] Analytics export (CSV/PDF)

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create your feature branch: `git checkout -b feature/amazing-feature`
3. Commit your changes: `git commit -m 'feat: add amazing feature'`
4. Push to the branch: `git push origin feature/amazing-feature`
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

---

## 👤 Author

**Taha Yassine Ben Zouari**

[![GitHub](https://img.shields.io/badge/GitHub-Tahaaqa-181717?style=flat-square&logo=github)](https://github.com/Tahaaqa)

---

<div align="center">

⭐ If Lumio helped or inspired you, please consider giving it a star!

</div>

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
