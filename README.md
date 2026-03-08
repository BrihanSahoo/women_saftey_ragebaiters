# LiveSafe: Your Personal Safety, Reimagined

LiveSafe is a proactive, data-driven navigation and safety platform designed to reinforce security and prioritize a secure world for everyone. Built with a safety-first philosophy, this mobile app empowers individuals by shifting the focus from reactive emergency responses to proactive prevention.

🌐 **Demo Website:** [https://live-safe.vercel.app/](https://live-safe.vercel.app/)
video link:  https://youtu.be/u_k8Q33XKGU

---

## 🚀 Key Features

- **Safety-Aware Routing:** The engine calculates and scores routes based on lighting, commercial activity, and crowd density rather than just distance and time.

- **"Shop Open" Layer:** Blends real-time visibility with lived experiences by prioritizing commercially active streets and avoiding routes with a history of negative sentiment.

- **Crowd Density Heatmaps:** Leverages anonymized real-time GPS signals to create live presence heatmaps, classifying routes as *Populated* or *Isolated* to reduce isolation risks.

- **Safe Haven Mesh & AI Guardian:** Integrates a verified network of 24/7 safe zones (like police booths, hospitals, and guarded ATMs) for emergency navigation. A background AI SOS bot can auto-share your live location and incident context directly with the nearest control room.

- **Civic Action & Lighting Audit:** Gamifies the reporting of broken streetlights and dark spots, automatically generating geo-tagged complaints for local municipal bodies to drive real civic improvements.

- **AI Saathi:** An integrated AI safety assistant trained to provide conversational support and information regarding women's safety.

- **Quick Actions & Legal Support:** Features one-tap access to fake calls, emergency contacts, and an online FIR registration portal for streamlined legal support.

---

## 🛠️ Tech Stack & Architecture

| Layer | Technology |
|---|---|
| **Frontend** | Flutter (Mobile App) — cross-platform user experience |
| **Backend** | Spring Boot (REST API) — route handling & Google Maps API integration |
| **ML / Data Processing** | FastAPI + ML Engines (XGBoost, Logistic Regression, Random Forest) |

---

## ⚙️ Installation & Setup (Local Development)

1. **Clone the repository:**
   ```bash
   git clone https://github.com/your-username/livesafe.git
   cd livesafe
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Configure environment variables:**
   - Add your **Google Maps API Key** to the respective Android/iOS configuration files.
   - Set up backend API endpoints in your `.env` file.

4. **Run the app:**
   ```bash
   flutter run
   ```

---

## 🌍 Impact & Vision

LiveSafe is built for the urban reality, incorporating local crime patterns, FIR trends, and time-of-day risks. Starting with a pilot in **Kolkata**, the goal is to scale this blueprint to metros nationwide — turning community intelligence into actionable civic improvements.

---

## 🤝 Contributing

Contributions are welcome! If you'd like to improve LiveSafe, please:

1. Fork the repository
2. Create a new branch (`git checkout -b feature/your-feature`)
3. Commit your changes (`git commit -m 'Add your feature'`)
4. Push to the branch (`git push origin feature/your-feature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.



