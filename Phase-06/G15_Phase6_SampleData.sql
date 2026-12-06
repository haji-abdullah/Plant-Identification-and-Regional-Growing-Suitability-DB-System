-- G-15 | Phase 06 | Corrected PostgreSQL sample data
-- Run AFTER G15_Phase6_DDL.sql on G15_PlantDB. 
BEGIN;

INSERT INTO TaxonomicClassification
(taxon_id, scientific_name, taxonomic_rank, parent_taxon_id, description)
SELECT i, 'DemoGenus' || i || ' demoepithet' || i, 'species', NULL,
       'Synthetic taxonomic placeholder for database testing; not a verified taxon.'
FROM generate_series(1,30) AS g(i);

INSERT INTO Plant (plant_id, taxon_id, botanical_description, growth_habit)
SELECT i, i,
       'Synthetic demonstration description; verify botanical facts before publication.',
       CASE WHEN i % 3 = 0 THEN 'Shrub (demo)'
            WHEN i % 3 = 1 THEN 'Herb (demo)' ELSE 'Tree (demo)' END
FROM generate_series(1,30) AS g(i);

INSERT INTO PlantCommonName (common_name_id, plant_id, common_name, language_code)
SELECT i, i, 'Demo plant name ' || i, 'en'
FROM generate_series(1,30) AS g(i);

INSERT INTO CharacteristicType (characteristic_type_id, type_name, description)
SELECT i, 'Demo characteristic type ' || i,
       'Synthetic category used to test characteristic search.'
FROM generate_series(1,10) AS g(i);

INSERT INTO CharacteristicValue
(characteristic_value_id, characteristic_type_id, value_label, description)
SELECT ((t.characteristic_type_id - 1) * 20 + v.n),
       t.characteristic_type_id, 'Demo value ' || v.n,
       'Synthetic controlled value; not a verified plant observation.'
FROM CharacteristicType t
CROSS JOIN generate_series(1,20) AS v(n);

-- 600 rows: 30 plants x 20 values in characteristic category 1.
INSERT INTO PlantCharacteristic (plant_id, characteristic_value_id, observation_notes)
SELECT p.plant_id, v.characteristic_value_id,
       'Synthetic test association; replace with reviewed observations before use.'
FROM Plant p
CROSS JOIN CharacteristicValue v
WHERE v.characteristic_type_id = 1;

INSERT INTO InformationSource
(source_id, source_type, title, author_or_organization, publisher,
 publication_year, source_url, accessed_on)
SELECT i, 'Synthetic demonstration', 'Synthetic test source ' || i,
       'G-15 demonstration dataset', 'Not a published botanical source',
       2026, NULL, DATE '2026-12-06'
FROM generate_series(1,30) AS g(i);

-- 40 users. Reviewers are 1..5; submitters are 11..40.
INSERT INTO UserAccount (user_id, first_name, last_name, email, user_role)
SELECT i,
       CASE WHEN i BETWEEN 11 AND 40 THEN 'DemoContributor' ELSE 'DemoUser' END,
       'Member' || i, 'demo.user' || i || '@example.test',
       CASE WHEN i BETWEEN 1 AND 5 THEN 'Reviewer'
            WHEN i BETWEEN 11 AND 40 THEN 'Contributor' ELSE 'User' END
FROM generate_series(1,40) AS g(i);

INSERT INTO Region (region_id, parent_region_id, region_name, region_type, country_code)
VALUES
(1,NULL,'Punjab (demo parent)','Province','PK'),
(2,NULL,'Sindh (demo parent)','Province','PK'),
(3,NULL,'Khyber Pakhtunkhwa (demo parent)','Province','PK'),
(4,NULL,'Balochistan (demo parent)','Province','PK'),
(5,NULL,'Islamabad Capital Territory (demo parent)','Territory','PK'),
(6,NULL,'Gilgit-Baltistan (demo parent)','Region','PK'),
(7,NULL,'Azad Jammu and Kashmir (demo parent)','Region','PK');

INSERT INTO Region (region_id, parent_region_id, region_name, region_type, country_code)
SELECT i, ((i - 8) % 7) + 1, 'Synthetic subregion ' || (i - 7),
       'Demo Subregion', 'PK'
FROM generate_series(8,30) AS g(i);

INSERT INTO PlantGrowingRequirement
(requirement_id, plant_id, requirement_type, minimum_value, maximum_value,
 text_value, unit, requirement_notes, source_id)
SELECT i, i, 'Demo numeric range', 10.00, 20.00, NULL, 'demo-units',
       'Synthetic test values only; not growing recommendations.', i
FROM generate_series(1,30) AS g(i);

INSERT INTO RegionalSuitability
(suitability_id, plant_id, region_id, suitability_status, assessment_notes, assessed_on)
SELECT i, i, i, 'Unknown',
       'No verified suitability assessment supplied; Unknown does not mean unsuitable.',
       NULL
FROM generate_series(1,30) AS g(i);

INSERT INTO CareGuideline
(care_guideline_id, plant_id, guideline_title, instructions, frequency, source_id)
SELECT i, i, 'Demonstration placeholder ' || i,
       'Synthetic placeholder only. Replace with reviewed, source-supported care guidance.',
       NULL, i
FROM generate_series(1,30) AS g(i);

-- Corrected FK: i + 10 gives submitter IDs 11..40, all inserted above.
INSERT INTO InformationSubmission
(submission_id, submitted_by_user_id, plant_id, submission_type,
 proposed_information, submission_status)
SELECT i, i + 10, i, 'Demonstration',
       'Synthetic test submission ' || i || '; not a factual botanical claim.',
       'Pending Review'
FROM generate_series(1,30) AS g(i);

INSERT INTO SubmissionSource (submission_id, source_id)
SELECT i, i FROM generate_series(1,30) AS g(i);

-- Reviewer IDs 1..5 are distinct from submitters 11..40.
INSERT INTO ReviewRecord
(review_id, submission_id, reviewer_user_id, review_decision, review_comments)
SELECT i, i, ((i - 1) % 5) + 1, 'Needs Correction',
       'Demonstration review only; workflow enforcement is addressed in Phase 08.'
FROM generate_series(1,30) AS g(i);

INSERT INTO SearchHistory (search_id, user_id, search_criteria_summary, result_count)
SELECT i, i, 'Synthetic demo search criteria ' || i, (i * 3) % 18
FROM generate_series(1,30) AS g(i);

INSERT INTO RegionalSuitabilitySource (suitability_id, source_id)
SELECT i, i FROM generate_series(1,30) AS g(i);

COMMIT;

-- Row-count verification for all 18 project tables.
SELECT 'TaxonomicClassification' AS table_name, COUNT(*) AS row_count FROM TaxonomicClassification
UNION ALL SELECT 'Plant', COUNT(*) FROM Plant
UNION ALL SELECT 'PlantCommonName', COUNT(*) FROM PlantCommonName
UNION ALL SELECT 'CharacteristicType', COUNT(*) FROM CharacteristicType
UNION ALL SELECT 'CharacteristicValue', COUNT(*) FROM CharacteristicValue
UNION ALL SELECT 'PlantCharacteristic', COUNT(*) FROM PlantCharacteristic
UNION ALL SELECT 'PlantGrowingRequirement', COUNT(*) FROM PlantGrowingRequirement
UNION ALL SELECT 'Region', COUNT(*) FROM Region
UNION ALL SELECT 'RegionalSuitability', COUNT(*) FROM RegionalSuitability
UNION ALL SELECT 'CareGuideline', COUNT(*) FROM CareGuideline
UNION ALL SELECT 'SafetyInformation', COUNT(*) FROM SafetyInformation
UNION ALL SELECT 'InformationSource', COUNT(*) FROM InformationSource
UNION ALL SELECT 'UserAccount', COUNT(*) FROM UserAccount
UNION ALL SELECT 'InformationSubmission', COUNT(*) FROM InformationSubmission
UNION ALL SELECT 'SubmissionSource', COUNT(*) FROM SubmissionSource
UNION ALL SELECT 'ReviewRecord', COUNT(*) FROM ReviewRecord
UNION ALL SELECT 'SearchHistory', COUNT(*) FROM SearchHistory
UNION ALL SELECT 'RegionalSuitabilitySource', COUNT(*) FROM RegionalSuitabilitySource
ORDER BY table_name;

SELECT COUNT(*) AS plant_characteristic_rows FROM PlantCharacteristic;
