# Multivariate Comparative Analysis on Satisfaction toward the Performance of the Yogyakarta City Education Office

## 📌 Overview
This project analyzes the satisfaction levels of teachers and staff regarding the performance of the **Yogyakarta City Education Office**.  
Using **multivariate statistical techniques**, it compares satisfaction across demographic and institutional groups to identify key factors influencing perceptions and highlight areas for improvement.

---

## 📂 Project Structure
The project includes the following main components:

1. **Data Collection & Preprocessing**
   - Collects questionnaire responses from teachers and staff.
   - Cleans, encodes, and prepares data for statistical analysis.

2. **Reliability & Validity Testing**
   - Uses **Cronbach’s Alpha** to assess internal consistency of survey items.
   - Conducts correlation analysis between items and total score.

3. **Multivariate Assumption Testing**
   - Tests for **multivariate normality** (Henze-Zirkler test).
   - Applies **Box’s M test** for homogeneity of covariance matrices.

4. **Comparative Analysis**
   - Conducts **PERMANOVA** to examine satisfaction differences based on:
     - Gender  
     - Age  
     - Educational background  
     - Work unit (OPD)

5. **Reporting & Visualization**
   - Summarizes test results and significant findings.
   - Provides tables and charts to support interpretation.

---

## 🚀 Technologies & Frameworks
- **Microsoft Excel**
  - Questionnaire design and raw data entry  
  - Preliminary data cleaning before statistical analysis in R 
- **R Programming**  
  - `psych` (Cronbach’s Alpha, reliability analysis)  
  - `MVN`, `MVTests` (assumption testing)  
  - `vegan` (PERMANOVA)  
  - `dplyr` (data cleaning)  

---

## 📊 Expected Outcomes
- Identification of satisfaction dimensions (service, staff performance).  
- Statistical evidence of whether satisfaction differs across demographic and institutional factors.  
- Recommendations for the Yogyakarta City Education Office to improve performance and service quality.  
