
/*
A comparison of CTEs vs table subqueries vs temp tables
*/

-- Temp tables

drop table if exists #patientbydate
SELECT
    ps.AdmittedDate    
            , COUNT(*) AS NumberOfPatientsEachDay
            , SUM(ps.Tariff) AS TotalTariffEachDay
into #patientbydate
FROM PatientStay ps
GROUP BY ps.AdmittedDate;

-- Select*
-- from #patientbydate;

SELECT
    pbd.AdmittedDate
    , pbd.NumberOfPatientsEachDay
    , pbd.TotalTariffEachDay
    , SUM(pbd.TotalTariffEachDay) OVER (ORDER BY pbd.AdmittedDate) AS RunningTariff
    , SUM(pbd.NumberOfPatientsEachDay) OVER (ORDER BY pbd.AdmittedDate) AS CumulativePatients
FROM #patientbydate pbd
ORDER BY pbd.AdmittedDate;


-- Table subqueries

Select
    pbd.AdmittedDate
    , pbd.NumberOfPatientsEachDay
    , pbd.TotalTariffEachDay
    , SUM(pbd.TotalTariffEachDay) OVER (ORDER BY pbd.AdmittedDate) AS RunningTariff
    , SUM(pbd.NumberOfPatientsEachDay) OVER (ORDER BY pbd.AdmittedDate) AS CumulativePatients
from
    (SELECT
        ps.AdmittedDate    
            , COUNT(*) AS NumberOfPatientsEachDay
            , SUM(ps.Tariff) AS TotalTariffEachDay

    FROM PatientStay ps
    GROUP BY ps.AdmittedDate
  ) as pbd



-- CTEs

;WITH
    cte
    AS
    (
        SELECT
            ps.AdmittedDate    
            , COUNT(*) AS NumberOfPatientsEachDay
            , SUM(ps.Tariff) AS TotalTariffEachDay
        FROM PatientStay ps
        GROUP BY ps.AdmittedDate

    )
SELECT
    cte.AdmittedDate
    , cte.NumberOfPatientsEachDay
    , cte.TotalTariffEachDay
    , SUM(cte.TotalTariffEachDay) OVER (ORDER BY cte.AdmittedDate) AS RunningTariff
    , SUM(cte.NumberOfPatientsEachDay) OVER (ORDER BY cte.AdmittedDate) AS CumulativePatients
FROM cte
ORDER BY cte.AdmittedDate;


---cte2


;WITH
    cte (admitteddate, numberofpatientseachday, totaltariffeachday)
    as

    (
        SELECT
            ps.AdmittedDate    
            , COUNT(*) ---AS NumberOfPatientsEachDay
            , SUM(ps.Tariff)
        ----AS TotalTariffEachDay
        FROM PatientStay ps
        GROUP BY ps.AdmittedDate

    )
SELECT
    cte.AdmittedDate
    , cte.NumberOfPatientsEachDay
    , cte.TotalTariffEachDay
    , SUM(cte.TotalTariffEachDay) OVER (ORDER BY cte.AdmittedDate) AS RunningTariff
    , SUM(cte.NumberOfPatientsEachDay) OVER (ORDER BY cte.AdmittedDate) AS CumulativePatients
FROM cte
ORDER BY cte.AdmittedDate;