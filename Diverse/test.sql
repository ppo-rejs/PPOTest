SELECT 'PAYG' AS Domain, 'CleanJourneyData' AS DataProduct, 'Journeys' AS DataSet, x.filepath(1) AS Version,  *
FROM OPENROWSET(BULK 'Silver/CleanJourneyData/2026-04-01T*/Journeys/*.parquet', DATA_SOURCE = 'EDS_Core_PAYG', FORMAT = 'parquet') AS x
