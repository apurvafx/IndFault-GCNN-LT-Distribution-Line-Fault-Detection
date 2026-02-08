# ⚡ IndFault — GCNN LT Distribution Line Fault Detection

AI-powered smart monitoring system for detecting faults in low-tension (LT) distribution lines using MATLAB simulation and Graph Convolutional Neural Networks (GCNN).

---

## 🧠 Problem Statement

Low-tension distribution lines frequently suffer from:

- Single line-to-ground faults
- Line-to-line faults
- Three-phase faults
- Open-circuit conductor breaks
- Measurement noise and disturbances

Traditional protection systems mainly detect short circuits and often miss conductor snapping or abnormal low-current patterns.

This leads to:

- Safety hazards
- Power outages
- Equipment damage
- Delayed fault localization
- Manual inspection overhead

A smart AI-driven monitoring system is required.

---

## 💡 Proposed Solution

We built an end-to-end intelligent platform that:

✅ Simulates LT line behavior in MATLAB/Simulink  
✅ Generates healthy + faulty datasets  
✅ Trains a GCNN fault classifier  
✅ Deploys a prediction backend  
✅ Visualizes results through a dashboard  

The system merges electrical simulation + AI + software engineering.

---

## ⚙️ Technical Workflow

```mermaid
flowchart TD
A[Simulink Simulation] --> B[Dataset Generation CSV/JSON]
B --> C[GCNN Training PyTorch]
C --> D[FastAPI Backend]
D --> E[Frontend Dashboard]
E --> F[PostGIS Database]
```

## 📊 Simulation Results

The following plots compare healthy vs faulty line behavior.

From these images we can clearly conclude:

👉 Healthy signals remain stable  
👉 Faulty signals show strong deviation  
👉 There is a significant measurable gap between healthy and faulty states  
👉 This separation enables GCNN models to classify faults reliably

### PMU Frequency Comparison

![PMU Frequency Comparison](Asset/pmuvfrequency.png)

### Reactive Power Comparison

![Reactive Power Comparison](Asset/qout.png)

These differences form the foundation of automated fault detection.

---

## 🧪 Dataset Features

Each simulation sample contains 10 electrical features:

- Voltage output (vout)
- Current output (iout)
- Active power (pout)
- Reactive power (qout)
- PMU current magnitude (pmuimagnitude)
- PMU current angle (pmuiangle)
- PMU current frequency (pmuifrequency)
- PMU voltage magnitude (pmuvmagnitude)
- PMU voltage angle (pmuvangle)
- PMU voltage frequency (pmuvfrequency)

Exported as:

- CSV
- JSON

---

## 🧰 Tech Stack
## Frontend
<p align="center"> <img src="https://upload.wikimedia.org/wikipedia/commons/6/62/CSS3_logo.svg" height="50"/> <img src="https://upload.wikimedia.org/wikipedia/commons/6/61/HTML5_logo_and_wordmark.svg" height="50"/> <img src="https://upload.wikimedia.org/wikipedia/commons/d/d5/Tailwind_CSS_Logo.svg" height="50"/> <img src="https://upload.wikimedia.org/wikipedia/commons/f/f5/Typescript.svg" height="50"/> <img src="https://vitejs.dev/logo.svg" height="50"/> </p>

- CSS 
- HTML 
- Tailwind 
- TypeScript
- Vite

## Backend
<p align="center"> <img src="https://upload.wikimedia.org/wikipedia/commons/2/21/Matlab_Logo.png" height="60"/> <img src="https://upload.wikimedia.org/wikipedia/commons/1/10/PyTorch_logo_icon.svg" height="60"/> <img src="https://fastapi.tiangolo.com/img/logo-margin/logo-teal.png" height="60"/> </p>

- MATLAB
- PyTorch
- FastAPI
- GCNN

## Database
<p align="center">
<img src="https://raw.githubusercontent.com/devicons/devicon/master/icons/postgresql/postgresql-original.svg" height="60"/>
</p>


- PostGIS (PostgreSQL spatial database)

---

## 🌍 Impact

This system enables:

- Faster fault detection
- Reduced downtime
- Increased electrical safety
- Automated monitoring
- Smart grid readiness
- Scalable deployment

Transforms passive LT lines into intelligent infrastructure.

---

## 🔮 Future Scope

- Advanced GCNN architectures
- Real IoT sensor integration
- Live PMU data streaming
- GIS-based fault localization
- Mobile alert system
- Utility-scale deployment

---

## 🏁 Conclusion

This project demonstrates how AI + power systems + modern software architecture can modernize electrical infrastructure.

✔ Real LT fault simulation  
✔ AI-based classification  
✔ Deployable smart-grid architecture  
✔ End-to-end intelligent monitoring

---


