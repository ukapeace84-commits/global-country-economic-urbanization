# FADAQA TECH SCHOLARSHIP 2.0  
| DATA ANALYSIS TRACK    
 ## Group 4 Capstone
 ### Theme 1:Global Economic Performance | Theme 2: Population & Urbanization
 ## Overview 
This writeup summarizes global economic performance across 195 countries
from Global_Country_Information_Dataset_Clean_EXCEL.xlsx (193 with GDP figures; 176 with unemployment figures). 
It highlights wide gaps in economic scale, high-unemployment hotspots,
and how labor and tax patterns shape national economies ahead of Theme 2 (Population & Urbanization).
 ## Key Findings
GDP Extremes & The $1 Trillion Club: The United States leads with the highest GDP ($21,427,700,000,000),
while Tuvalu has the lowest ($47,271,463). Only 16 countries exceed US$1 trillion,
led by the United States ($21.428T) and China ($19.910T), followed by Japan ($5.082T),
Germany ($3.846T), United Kingdom ($2.827T), France ($2.716T), India ($2.611T), 
South Korea ($2.029T), Italy ($2.001T), Brazil ($1.840T), Canada ($1.736T), Russia ($1.700T),
Spain ($1.394T), Australia ($1.393T), Mexico ($1.258T), and Indonesia ($1.119T).
Highest Unemployment & GDP Link: South Africa (28.18%) and Lesotho (23.41%) post the highest unemployment rates,
followed by Saint Lucia (20.71%), Namibia (20.27%), Gabon (20.00%), Saint Vincent and the Grenadines (18.88%), Libya (18.56%),
Bosnia and Herzegovina (18.42%), Botswana (18.19%), and Greece (17.24%). Across 176 countries with both metrics, 
the Pearson correlation between GDP and unemployment is 0.0312—showing virtually no linear relationship, 
especially given right-skewed GDP values and non-linear or regional/demographic factors.
Top 5 Economies (Labor & Tax): Labour force participation spans 60.8% to 68.0%.
The United Kingdom has the highest tax revenue share (25.5%), while China (9.4%) and the United States (9.6%) sit below 10%, 
and China records the highest total tax rate (59.2%).
Country
GDP (USD)
Labour Participation
Tax Revenue
Total Tax Rate
United States
$21,427,700,000,000
62.0%
9.6%
36.6%
China
$19,910,000,000,000
68.0%
9.4%
59.2%
Japan
$5,081,769,542,380
61.7%
11.9%
46.7%
Germany
$3,845,630,030,824
60.8%
11.5%
48.8%
United Kingdom
$2,827,113,184,696
62.8%
25.5%
30.6%

Top-Five Across Multiple Indicators: Ranking countries descending (including fifth-place ties) across GDP,
unemployment rate, labour force participation, tax revenue, and total tax rate highlights two countries in the top five for at least two indicators:
Lesotho (Unemployment, Tax revenue) and Solomon Islands (Labour force participation, Tax revenue
Missing values were excluded per metric (193 for GDP; 176 for unemployment and paired correlation),
GDP is measured in US dollars with the US1 trillion threshold strictly above US1,000,000,000,000, 
fractional workbook rates are shown as percentages, and tax revenue differs from total tax rate.
Connecting these economic findings to Theme 2 (Population & Urbanization) shows how population size and urban growth shape labor markets and fiscal outcomes.
 ## Group Members & Contributions
### Project Write-Up & Report (README.md) — Peace Uka
(Lead): Organizes the GitHub repository, writes the project report, 
connects all parts of the project into one clear story, and keeps information consistent across the team.
### Excel (Data cleaning/) — Odunwole Ogunmuiwa: Handles data cleaning, formula engineering, and dataset standardization.
###SQL Queries (sql/) — Abulliahi Muhammad Soliu, Nuwaherza Peter, Sarah Tarek: Writes and runs queries to pull, filter, 
sort, and calculate results for all 20 questions from the dataset.
### Dashboard & Data Analysis (dashboard/) — [SarahTarek, Musoki Brendaly, Rachael Sylivia Namugga,: 
Builds visual dashboards, analyzes trends, and presents detailed chart findings.
### PowerPoint Presentation (presentation/) — Gideon Silas, Basirat Oloba:
Prepares defense slides walking the panel through project purpose, visual findings, and conclusions.

![Dashboard preview](eco.png)
![Second Dashboard](72550c45-ec1f-4eba-b02e-6160f9996571.jfif)
