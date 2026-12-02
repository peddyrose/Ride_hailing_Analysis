# Ride-Hailing Operations Analysis

An analysis of 100,000 ride-hailing trips covering trips, drivers, riders, zones and revenue, using SQL for aggregation and ranking and Power BI for an interactive dashboard. The goal is to surface patterns that support decisions on fleet allocation, pricing and driver performance.

![Dashboard overview](images/dashboard.png)

## Headline Metrics

| Total Revenue | Total Trips | Cancellation Rate | Average Driver Rating |
|:---:|:---:|:---:|:---:|
| NGN 306M | 100,000 | 11.91% | 4.37 |

## Tools Used

- **SQL**: trip, driver, rider and zone-level aggregation, ranking and time-based analysis
- **Power BI**: interactive dashboard with slicers for Car Type, Pickup Zone, Year and Month, plus a drill-through tooltip page for zone-level detail

## Dashboard

The dashboard contains:

- KPI cards for revenue, trips, cancellation rate and average driver rating
- Top 20 drivers by revenue, with average rating alongside
- Trip status breakdown (completed, cancelled, no-show)
- Trips by pickup zone
- Trips by day of month
- A hover tooltip that shows zone cancellation rate, zone trips, zone revenue and trip status by car type

![Zone tooltip](images/dashboard_tooltip.png)

## Key Findings

### Car type
- Economy leads on both total trips and total revenue. Ranking by volume and revenue: Economy, Premium, XL, Comfort, Moto.
- Premium has the highest average fare per trip. Ranking by average fare: Premium, Economy, Moto, Comfort, XL.
- Moto outranks Comfort and XL on fare despite trailing them on volume, which suggests a different use case worth investigating separately.

### Zones
- Top pickup zones by trips: Yaba (6,809), Ikoyi (6,746), Ikeja (6,723).
- Top zones by cancelled trip count: Yaba (863), Agege (810), Lekki (808).
- Top zones by cancellation rate: Ajah (12.31%), Yaba (12.28%), Agege (12.12%). Ajah has lower volume but a disproportionately high share of cancellations.
- Most frequent routes: Ikeja to Festac, Apapa to Victoria Island, Yaba to Ajah.

### Timing
- Busiest pickup hours: 18:00, 08:00, 17:00, 19:00, 09:00, a clear commuter pattern with morning and evening peaks.
- Trips trend upward over the year, with December recording the highest monthly trip count. January to February shows a dip of roughly 900 trips. Revenue follows the same pattern.
- The drop in trips on the 31st of the month is a data artifact, since not every month has 31 days.
- The week of 25 April 2022 was the strongest on record, with 601 trips and NGN 1,868,910 in revenue.
- The week of 11 December 2023 had the highest average fare (NGN 3,245.35), pointing to a short-term pricing or demand spike rather than high volume.

### Surge pricing

| Trip type | Trips | Average fare |
|---|---:|---:|
| Surge | 39,964 | NGN 3,709.81 |
| Non-surge | 60,036 | NGN 2,624.84 |

Surge trips carry a 41% fare premium and make up the smaller share of volume, which is consistent with surge being applied during periods of excess demand.

### Drivers and riders
- DRV-00034 leads on completed trips and total revenue (NGN 139,570).
- DRV-03509 has the highest average rating (4.60). The top-revenue driver and the top-rated driver are different people, so volume and satisfaction do not necessarily move together.
- DRV-01691 generated the highest revenue within 2024.
- About 23 drivers completed 10 or more trips.
- Rider activity is low and tightly clustered: RDR-11423 and RDR-04490 are the most active with 12 trips each.

### Trip status
- 85.13% completed, 11.91% cancelled, 2.97% no-show. Roughly 1 in 7 requested trips does not end in a completed ride.

## Recommendations

1. **Fleet mix:** weigh Economy (growth) and Premium (margin) separately rather than optimising for one at the expense of the other.
2. **Cancellations:** use separate interventions by zone. Focus on capacity in Yaba (high on both count and rate) and on reliability in Ajah (highest rate).
3. **Peak hours:** target driver incentives and surge calibration at 08:00 to 09:00 and 17:00 to 19:00.
4. **Driver quality:** examine whether high-volume drivers sacrifice service quality, and whether top-rated drivers are an underused source of capacity.
5. **Year-end planning:** plan driver availability ahead of the December peak and the steady second-half growth.

## Repository Structure

```
.
├── README.md
├── images/
│   ├── dashboard.png
│   └── dashboard_tooltip.png
├── sql/                  # SQL queries (add your files here)
├── powerbi/              # .pbix report file (add here)
└── docs/
    └── RideHailing_Analysis_Summary.docx
```

Adjust the folders above to match what you commit.

## Author

**Babatunde Fathia Oyindamola**
Data Analyst | SQL, Power BI
Portfolio: [datascienceportfol.io/bfathia333](https://www.datascienceportfol.io/bfathia333)
