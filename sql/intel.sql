-- Query 1
SELECT *
FROM intel.device_data d
LEFT JOIN intel.impact_data i
  ON d.device_id = i.device_id;

-- Query 2
SELECT *,
  2024 - d.model_year AS device_age
FROM intel.device_data d
LEFT JOIN intel.impact_data i
  ON d.device_id = i.device_id;

-- Query 3
SELECT *,
  2024 - d.model_year AS device_age,
  CASE
    WHEN 2024 - d.model_year <= 3 THEN 'newer'
    WHEN 2024 - d.model_year > 3 AND 2024 - d.model_year <= 6 THEN 'mid-age'
    WHEN 2024 - d.model_year > 6 THEN 'older'
  END AS device_age_bucket
FROM intel.device_data d
LEFT JOIN intel.impact_data i
  ON d.device_id = i.device_id;

-- Query 4
WITH base AS (
  SELECT d.device_id, d.device_type, d.model_year,
    i.usage_purpose, i.power_consumption, i.energy_savings_yr,
    i.co2_saved_kg_yr, i.recycling_rate, i.region,
    2024 - d.model_year AS device_age,
    CASE
      WHEN 2024 - d.model_year <= 3 THEN 'newer'
      WHEN 2024 - d.model_year <= 6 THEN 'mid-age'
      ELSE 'older'
    END AS device_age_bucket
  FROM intel.device_data d
  LEFT JOIN intel.impact_data i ON d.device_id = i.device_id
)
SELECT COUNT(*) AS total_devices,
  AVG(device_age) AS avg_device_age,
  AVG(energy_savings_yr) AS avg_energy_savings_kwh,
  SUM(co2_saved_kg_yr) / 1000 AS total_co2_saved_tons
FROM base;

-- Query 5
WITH base AS (
  SELECT d.device_id, d.device_type, d.model_year,
    i.usage_purpose, i.power_consumption, i.energy_savings_yr,
    i.co2_saved_kg_yr, i.recycling_rate, i.region,
    2024 - d.model_year AS device_age,
    CASE
      WHEN 2024 - d.model_year <= 3 THEN 'newer'
      WHEN 2024 - d.model_year <= 6 THEN 'mid-age'
      ELSE 'older'
    END AS device_age_bucket
  FROM intel.device_data d
  LEFT JOIN intel.impact_data i ON d.device_id = i.device_id
)
SELECT device_type,
  COUNT(*) AS total_devices,
  AVG(energy_savings_yr) AS avg_energy_savings_kwh,
  AVG(co2_saved_kg_yr) / 1000 AS avg_co2_saved_tons
FROM base
GROUP BY device_type;

-- Query 6
WITH base AS (
  SELECT d.device_id, d.device_type, d.model_year,
    i.usage_purpose, i.power_consumption, i.energy_savings_yr,
    i.co2_saved_kg_yr, i.recycling_rate, i.region,
    2024 - d.model_year AS device_age,
    CASE
      WHEN 2024 - d.model_year <= 3 THEN 'newer'
      WHEN 2024 - d.model_year <= 6 THEN 'mid-age'
      ELSE 'older'
    END AS device_age_bucket
  FROM intel.device_data d
  LEFT JOIN intel.impact_data i ON d.device_id = i.device_id
)
SELECT device_age_bucket,
  COUNT(*) AS total_devices,
  AVG(energy_savings_yr) AS avg_energy_savings_kwh,
  AVG(co2_saved_kg_yr) / 1000 AS avg_co2_saved_tons
FROM base
GROUP BY device_age_bucket;

-- Query 7
WITH base AS (
  SELECT d.device_id, d.device_type, d.model_year,
    i.usage_purpose, i.power_consumption, i.energy_savings_yr,
    i.co2_saved_kg_yr, i.recycling_rate, i.region,
    2024 - d.model_year AS device_age,
    CASE
      WHEN 2024 - d.model_year <= 3 THEN 'newer'
      WHEN 2024 - d.model_year <= 6 THEN 'mid-age'
      ELSE 'older'
    END AS device_age_bucket
  FROM intel.device_data d
  LEFT JOIN intel.impact_data i ON d.device_id = i.device_id
)
SELECT region,
  COUNT(*) AS total_devices,
  AVG(energy_savings_yr) AS avg_energy_savings_kwh,
  AVG(co2_saved_kg_yr) / 1000 AS avg_co2_saved_tons
FROM base
GROUP BY region;

-- Query 8
WITH base AS (
  SELECT d.device_id, d.device_type, d.model_year,
    i.usage_purpose, i.power_consumption, i.energy_savings_yr,
    i.co2_saved_kg_yr, i.recycling_rate, i.region,
    2024 - d.model_year AS device_age,
    CASE
      WHEN 2024 - d.model_year <= 3 THEN 'newer'
      WHEN 2024 - d.model_year <= 6 THEN 'mid-age'
      ELSE 'older'
    END AS device_age_bucket
  FROM intel.device_data d
  LEFT JOIN intel.impact_data i ON d.device_id = i.device_id
)
SELECT region, device_type,
  COUNT(*) AS total_devices,
  AVG(energy_savings_yr) AS avg_energy_savings_kwh,
  AVG(co2_saved_kg_yr) / 1000 AS avg_co2_saved_tons,
  SUM(energy_savings_yr) * 100.0
    / SUM(SUM(energy_savings_yr)) OVER (PARTITION BY region) AS pct_region_energy_savings,
  SUM(co2_saved_kg_yr) * 100.0
    / SUM(SUM(co2_saved_kg_yr)) OVER (PARTITION BY region) AS pct_region_co2_saved,
  COUNT(*) * 100.0
    / SUM(COUNT(*)) OVER (PARTITION BY region) AS pct_region_devices
FROM base
GROUP BY region, device_type
ORDER BY region, device_type;
