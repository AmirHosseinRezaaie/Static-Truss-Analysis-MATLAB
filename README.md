<div align="center">

<h1>🏗️ تحلیل خرپای پل تحت بار متحرک</h1>

<h3>
تحلیل کامل یک خرپای ساده تحت عبور کامیون ۱۲ کیلونیوتنی
<br>
با استفاده از روش مفصلی و پیاده‌سازی در MATLAB
</h3>

<br>

<img src="https://img.shields.io/badge/MATLAB-R2020a+-orange?style=for-the-badge&logo=mathworks">
<img src="https://img.shields.io/badge/Structural%20Analysis-Statics-blue?style=for-the-badge">
<img src="https://img.shields.io/badge/Method-Joints-green?style=for-the-badge">
<img src="https://img.shields.io/badge/University-IUST-red?style=for-the-badge">

<br>

<img src="Result.jpg" width="750"/>

</div>

---

# 🇮🇷 معرفی پروژه

این پروژه به **تحلیل یک خرپای پل** تحت عبور **کامیون ۱۲ کیلونیوتنی** با فاصله‌ی محوری **۲.۲۵ متر** می‌پردازد. تحلیل با استفاده از **روش مفصلی (Method of Joints)** انجام شده و تمرکز ویژه‌ای بر روی اعضای بحرانی **GH** و **BH** دارد.

### ویژگی‌های پروژه

✔ تحلیل دستی کامل در ۷ موقعیت کلیدی

✔ کدنویسی در MATLAB برای شبیه‌سازی پیوسته

✔ تحلیل دینامیکی بار متحرک با گام ۰.۲۵ متری

✔ شناسایی حداکثر نیروی کششی و فشاری

✔ رسم نمودار تغییرات نیرو در اعضای بحرانی

✔ ذخیره‌سازی نتایج در فایل Excel

✔ مستندسازی کامل در قالب گزارش PDF و DOCX

---

## 🧮 مشخصات مسئله

| پارامتر | مقدار |
|---------|-------|
| **طول پل** | ۱۵ متر |
| **ارتفاع خرپا** | ۵ متر |
| **تعداد بخش‌ها** | ۴ بخش ۳.۷۵ متری |
| **وزن کامیون** | ۱۲ کیلونیوتن |
| **فاصله محورها** | ۲.۲۵ متر |
| **بار هر محور** | ۶ کیلونیوتن |
| **تعداد اعضای خرپا** | ۱۷ عضو |

---

## 📊 نتایج کلیدی

| عضو | نوع نیرو | مقدار | موقعیت |
|-----|---------|-------|--------|
| **GH** | حداکثر کشش | **۳.۰۳۷۵ kN** | x = ۶ متر |
| **BH** | حداکثر کشش | **۳.۰۳۷۵ kN** | x = ۳.۷۵ متر |
| **BH** | حداکثر فشار | **۳.۰۳۷۵ kN-** | x = ۹.۷۵ متر |

> ✅ بیشترین نیروی کششی در عضو **GH** و بیشترین نیروی فشاری در عضو **BH** رخ می‌دهد.

---

## 📂 ساختار پروژه

```
Truss-Analysis-Moving-Load/
│
├── Rezaee_FinalProject.m          # کد اصلی MATLAB
├── A_Rezaee403541474_ManualSolution.pdf  # حل دستی کامل
├── Rezaee_FP_Report.pdf           # گزارش نهایی (PDF)
├── Rezaee_FP_Report.docx          # گزارش نهایی (Word)
├── natayej_kharpa.xlsx            # خروجی اعداد در Excel
├── Result.jpg                     # نمودار نتایج
└── README.md                      # این فایل
```

---

## ⚙️ نحوه اجرا

### 1. کلون کردن ریپازیتوری

```bash
git clone https://github.com/AmirHosseinRezaaie/Static-Truss-Analysis-MATLAB.git
cd Static-Truss-Analysis-MATLAB
```

### 2. اجرای کد متلب

فایل `Rezaee_FinalProject.m` را در MATLAB باز کرده و اجرا کنید.

### 3. مشاهده نتایج

- نمودار تغییرات نیرو در اعضای GH و BH
- فایل Excel با تمامی مقادیر
- مقادیر بیشینه در Command Window چاپ می‌شوند

---

## 🔬 جزئیات تحلیل

### تحلیل دستی
- انجام شده در ۷ موقعیت کلیدی
- محاسبه عکس‌العمل تکیه‌گاه‌ها
- نوشتن معادلات تعادل در هر گره
- حل دستگاه معادلات خطی

### تحلیل عددی (MATLAB)
- شبیه‌سازی پیوسته در بازه ۰ تا ۱۷.۲۵ متر
- گام ۰.۲۵ متری
- استفاده از روش حل نمادین (Symbolic)
- استخراج خودکار نیروهای داخلی

### خروجی‌ها
- نمودار نیرو بر حسب موقعیت کامیون
- جدول کامل اعداد در Excel
- شناسایی نقاط بحرانی

---

## 🧠 مفاهیم آموزشی

- روش تحلیل خرپا به روش مفصلی
- تأثیر بار متحرک بر سازه‌ها
- برنامه‌نویسی در MATLAB برای مسائل مهندسی
- تحلیل استاتیکی سازه‌ها
- مستندسازی پروژه‌های مهندسی

---

## 🚀 بهبودهای آینده

- افزودن تحلیل المان محدود (FEM)
- بررسی تنش در اعضا با در نظر گرفتن سطح مقطع
- تحلیل خستگی برای بارهای تکراری
- افزودن رابط کاربری گرافیکی (GUI)
- توسعه برای خرپاهای با هندسه‌های مختلف

---

<div align="center">
  <hr style="width: 80%;">
</div>

<div align="center">

<h1>🏗️ Bridge Truss Analysis Under Moving Load</h1>

<h3>
Complete Analysis of a Simple Truss Under a 12 kN Truck Passage
<br>
Using Joint Method and MATLAB Implementation
</h3>

<br>

<img src="https://img.shields.io/badge/MATLAB-R2020a+-orange?style=for-the-badge&logo=mathworks">
<img src="https://img.shields.io/badge/Structural%20Analysis-Statics-blue?style=for-the-badge">
<img src="https://img.shields.io/badge/Method-Joints-green?style=for-the-badge">
<img src="https://img.shields.io/badge/University-IUST-red?style=for-the-badge">

<br>

<img src="Result.jpg" width="750"/>

</div>

---

# 🇬🇧 Project Overview

This project focuses on the **analysis of a bridge truss** subjected to a **12 kN moving truck load** with an axle spacing of **2.25 meters**. The analysis is performed using the **Method of Joints**, with particular emphasis on the critical members **GH** and **BH**.

### Key Features

✔ Complete manual analysis at 7 key positions

✔ MATLAB coding for continuous simulation

✔ Dynamic moving load analysis with 0.25m step

✔ Identification of maximum tensile and compressive forces

✔ Force variation plots for critical members

✔ Results export to Excel file

✔ Full documentation in PDF and DOCX reports

---

## 📊 Problem Specifications

| Parameter | Value |
|-----------|-------|
| **Bridge Span** | 15 meters |
| **Truss Height** | 5 meters |
| **Number of Panels** | 4 panels of 3.75m |
| **Truck Weight** | 12 kN |
| **Axle Spacing** | 2.25 meters |
| **Load per Axle** | 6 kN |
| **Number of Truss Members** | 17 members |

---

## 📊 Key Results

| Member | Force Type | Magnitude | Position |
|--------|------------|-----------|----------|
| **GH** | Max Tension | **3.0375 kN** | x = 6 m |
| **BH** | Max Tension | **3.0375 kN** | x = 3.75 m |
| **BH** | Max Compression | **-3.0375 kN** | x = 9.75 m |

> ✅ Maximum tensile force occurs in member **GH** and maximum compressive force occurs in member **BH**.

---

## 📂 Project Structure

```
Truss-Analysis-Moving-Load/
│
├── Rezaee_FinalProject.m          # Main MATLAB code
├── A_Rezaee403541474_ManualSolution.pdf  # Complete manual solution
├── Rezaee_FP_Report.pdf           # Final report (PDF)
├── Rezaee_FP_Report.docx          # Final report (Word)
├── natayej_kharpa.xlsx            # Excel output data
├── Result.jpg                     # Results plot
└── README.md                      # This file
```

---

## ⚙️ How to Run

### 1. Clone the Repository

```bash
git clone https://github.com/AmirHosseinRezaaie/Static-Truss-Analysis-MATLAB.git
cd Static-Truss-Analysis-MATLAB
```

### 2. Run the MATLAB Code

Open `Rezaee_FinalProject.m` in MATLAB and run it.

### 3. View Results

- Force variation plots for GH and BH members
- Excel file with all numerical values
- Maximum values printed in Command Window

---

## 🔬 Analysis Details

### Manual Analysis
- Performed at 7 key positions
- Support reaction calculations
- Equilibrium equations at each joint
- Solving system of linear equations

### Numerical Analysis (MATLAB)
- Continuous simulation from 0 to 17.25 meters
- Step size of 0.25 meters
- Symbolic solving method
- Automatic internal force extraction

### Outputs
- Force vs. truck position plots
- Complete numerical table in Excel
- Critical position identification

---

## 🧠 Educational Concepts

- Truss analysis using Method of Joints
- Effect of moving loads on structures
- MATLAB programming for engineering problems
- Static structural analysis
- Engineering project documentation

---

## 🚀 Future Improvements

- Finite Element Method (FEM) analysis
- Stress analysis considering cross-sections
- Fatigue analysis for repeated loads
- Graphical User Interface (GUI) development
- Extension to different truss geometries

---

<div align="center">

## 👤 Author

**AmirHossein Rezaaie**

[![GitHub](https://img.shields.io/badge/GitHub-AmirHosseinRezaaie-181717?style=for-the-badge&logo=github)](https://github.com/AmirHosseinRezaaie)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Profile-0A66C2?style=for-the-badge&logo=linkedin)](https://www.linkedin.com/in/amirhoseinrezaaie)

---

**Iran University of Science and Technology**  
**Mechanical Engineering** · **Statics Course** · **Second Semester 2025**  
Instructor: **Dr. Kazemirad**

---

### ⭐ If you found this project useful, please consider giving it a Star.

Made with ❤️ for Structural Engineering and Numerical Analysis

</div>
