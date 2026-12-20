-- G-15 | Phase 07 | Queries, views and indexes
-- Plant Identification and Regional Growing Suitability Database System

-- ======================== PART A: the 21 queries ========================

-- Q01 (JOIN)
-- Show every plant with its scientific name, common name and growth habit.
SELECT p.plant_id, t.scientific_name, t.taxonomic_rank, c.common_name, c.language_code, p.growth_habit
FROM Plant p
JOIN TaxonomicClassification t ON t.taxon_id = p.taxon_id
JOIN PlantCommonName c ON c.plant_id = p.plant_id
ORDER BY p.plant_id
LIMIT 5;

-- Q02 (JOIN (outer))
-- For each plant, show its region, the suitability status and how many sources back it up. LEFT JOIN is used so plants with no record still show up.
SELECT p.plant_id, t.scientific_name, r.region_name, rs.suitability_status,
       COUNT(rss.source_id) AS supporting_sources
FROM Plant p
JOIN TaxonomicClassification t ON t.taxon_id = p.taxon_id
LEFT JOIN RegionalSuitability rs ON rs.plant_id = p.plant_id
LEFT JOIN Region r ON r.region_id = rs.region_id
LEFT JOIN RegionalSuitabilitySource rss ON rss.suitability_id = rs.suitability_id
GROUP BY p.plant_id, t.scientific_name, r.region_name, rs.suitability_status
ORDER BY p.plant_id
LIMIT 5;

-- Q03 (JOIN (outer))
-- How many safety records does each plant have? Plants with none show 0 (no record means unknown, not safe).
SELECT p.plant_id, t.scientific_name, COUNT(s.safety_info_id) AS safety_records
FROM Plant p
JOIN TaxonomicClassification t ON t.taxon_id = p.taxon_id
LEFT JOIN SafetyInformation s ON s.plant_id = p.plant_id
GROUP BY p.plant_id, t.scientific_name
ORDER BY safety_records, p.plant_id
LIMIT 5;

-- Q04 (JOIN)
-- Who submitted each submission, who reviewed it and what was the decision? The UserAccount table is joined two times.
SELECT s.submission_id,
       sub.first_name || ' ' || sub.last_name AS submitted_by,
       sub.user_role AS submitter_role,
       rev.first_name || ' ' || rev.last_name AS reviewed_by,
       r.review_decision, s.submission_status
FROM InformationSubmission s
JOIN UserAccount sub ON sub.user_id = s.submitted_by_user_id
JOIN ReviewRecord r ON r.submission_id = s.submission_id
JOIN UserAccount rev ON rev.user_id = r.reviewer_user_id
ORDER BY s.submission_id
LIMIT 5;

-- Q05 (JOIN)
-- Show the growing requirements of each plant and the source behind each one.
SELECT p.plant_id, t.scientific_name, g.requirement_type,
       g.minimum_value, g.maximum_value, g.unit, i.title AS source_title
FROM PlantGrowingRequirement g
JOIN Plant p ON p.plant_id = g.plant_id
JOIN TaxonomicClassification t ON t.taxon_id = p.taxon_id
LEFT JOIN InformationSource i ON i.source_id = g.source_id
ORDER BY p.plant_id
LIMIT 5;

-- Q06 (JOIN (outer))
-- For each characteristic type, how many values does it have and how many plants use it? Types that nobody uses still show up.
SELECT ct.characteristic_type_id, ct.type_name,
       COUNT(DISTINCT cv.characteristic_value_id) AS values_defined,
       COUNT(DISTINCT pc.plant_id) AS plants_using
FROM CharacteristicType ct
LEFT JOIN CharacteristicValue cv ON cv.characteristic_type_id = ct.characteristic_type_id
LEFT JOIN PlantCharacteristic pc ON pc.characteristic_value_id = cv.characteristic_value_id
GROUP BY ct.characteristic_type_id, ct.type_name
ORDER BY ct.characteristic_type_id
LIMIT 4;

-- Q07 (GROUP BY / HAVING)
-- Which plants match the selected characteristic values (3, 7 and 12) best? Show plants with at least 2 matches and rank them by the number of matches.
SELECT p.plant_id, t.scientific_name,
       COUNT(*) AS matched_values,
       ROUND(100.0 * COUNT(*) / 3, 0) AS match_percent
FROM Plant p
JOIN TaxonomicClassification t ON t.taxon_id = p.taxon_id
JOIN PlantCharacteristic pc ON pc.plant_id = p.plant_id
WHERE pc.characteristic_value_id IN (3, 7, 12)
GROUP BY p.plant_id, t.scientific_name
HAVING COUNT(*) >= 2
ORDER BY matched_values DESC, p.plant_id
LIMIT 5;

-- Q08 (GROUP BY / HAVING)
-- Which user roles have more than 5 accounts?
SELECT user_role, COUNT(*) AS accounts
FROM UserAccount
GROUP BY user_role
HAVING COUNT(*) > 5
ORDER BY accounts DESC;

-- Q09 (GROUP BY / HAVING)
-- Which top-level regions have at least 4 subregions?
SELECT parent.region_name AS top_level_region, COUNT(*) AS subregions
FROM Region child
JOIN Region parent ON parent.region_id = child.parent_region_id
GROUP BY parent.region_name
HAVING COUNT(*) >= 4
ORDER BY subregions DESC, top_level_region;

-- Q10 (GROUP BY / HAVING)
-- Which user roles have an average search result count above 6?
SELECT u.user_role, COUNT(*) AS searches, ROUND(AVG(s.result_count), 2) AS avg_results
FROM SearchHistory s
JOIN UserAccount u ON u.user_id = s.user_id
GROUP BY u.user_role
HAVING AVG(s.result_count) > 6
ORDER BY avg_results DESC;

-- Q11 (GROUP BY / HAVING)
-- Count the suitability records by region type and status. Only show groups with more than 10 records.
SELECT r.region_type, rs.suitability_status, COUNT(*) AS assessments
FROM RegionalSuitability rs
JOIN Region r ON r.region_id = rs.region_id
GROUP BY r.region_type, rs.suitability_status
HAVING COUNT(*) > 10
ORDER BY assessments DESC;

-- Q12 (Subquery)
-- Which searches gave more results than the average?
SELECT search_id, user_id, result_count
FROM SearchHistory
WHERE result_count > (SELECT AVG(result_count) FROM SearchHistory)
ORDER BY result_count DESC, search_id
LIMIT 5;

-- Q13 (Subquery)
-- Which users never made a submission?
SELECT user_id, first_name, last_name, user_role
FROM UserAccount
WHERE user_id NOT IN (SELECT submitted_by_user_id FROM InformationSubmission)
ORDER BY user_id
LIMIT 5;

-- Q14 (Subquery (correlated))
-- Which searches gave more results than the average of users with the same role? (correlated subquery)
SELECT s.search_id, u.user_id, u.user_role, s.result_count
FROM SearchHistory s
JOIN UserAccount u ON u.user_id = s.user_id
WHERE s.result_count > (
        SELECT AVG(s2.result_count)
        FROM SearchHistory s2
        JOIN UserAccount u2 ON u2.user_id = s2.user_id
        WHERE u2.user_role = u.user_role)
ORDER BY u.user_role, s.result_count DESC, s.search_id
LIMIT 6;

-- Q15 (Subquery (correlated))
-- Which plants have no safety information? (NOT EXISTS)
SELECT p.plant_id, t.scientific_name
FROM Plant p
JOIN TaxonomicClassification t ON t.taxon_id = p.taxon_id
WHERE NOT EXISTS (SELECT 1 FROM SafetyInformation s WHERE s.plant_id = p.plant_id)
ORDER BY p.plant_id
LIMIT 3;

-- Q16 (Recursive CTE)
-- Show the region tree from top-level regions down to subregions (recursive CTE).
WITH RECURSIVE region_tree AS (
    SELECT region_id, region_name, 1 AS level, region_name::text AS path
    FROM Region
    WHERE parent_region_id IS NULL
    UNION ALL
    SELECT c.region_id, c.region_name, t.level + 1, t.path || ' > ' || c.region_name
    FROM Region c
    JOIN region_tree t ON c.parent_region_id = t.region_id
)
SELECT level, path
FROM region_tree
ORDER BY path
LIMIT 6;

-- Q17 (Window function + CTE)
-- What are the top two searches by result count for each user role? (RANK)
WITH ranked AS (
    SELECT u.user_role, s.search_id, s.result_count,
           RANK() OVER (PARTITION BY u.user_role ORDER BY s.result_count DESC) AS rnk
    FROM SearchHistory s
    JOIN UserAccount u ON u.user_id = s.user_id
)
SELECT user_role, search_id, result_count, rnk
FROM ranked
WHERE rnk <= 2
ORDER BY user_role, rnk, search_id
LIMIT 8;

-- Q18 (Window function)
-- Compare the result count of each search with the search before it. (LAG)
SELECT search_id, result_count,
       LAG(result_count) OVER (ORDER BY search_id) AS previous_result_count,
       result_count - LAG(result_count) OVER (ORDER BY search_id) AS change
FROM SearchHistory
ORDER BY search_id
LIMIT 5;

-- Q19 (JOIN)
-- Did anyone review their own submission? This should return nothing (check for rule BR-09).
SELECT s.submission_id, s.submitted_by_user_id
FROM InformationSubmission s
JOIN ReviewRecord r ON r.submission_id = s.submission_id
WHERE r.reviewer_user_id = s.submitted_by_user_id;

-- Q20 (Set operation (EXCEPT))
-- Which characteristic types are not used by any plant?
SELECT characteristic_type_id FROM CharacteristicType
EXCEPT
SELECT cv.characteristic_type_id
FROM PlantCharacteristic pc
JOIN CharacteristicValue cv ON cv.characteristic_value_id = pc.characteristic_value_id
ORDER BY characteristic_type_id;

-- Q21 (Set operation (UNION))
-- How many users take part in submissions and reviews, for each role?
SELECT u.user_role, COUNT(*) AS users_in_workflow
FROM (
    SELECT submitted_by_user_id AS user_id FROM InformationSubmission
    UNION
    SELECT reviewer_user_id FROM ReviewRecord
) w
JOIN UserAccount u ON u.user_id = w.user_id
GROUP BY u.user_role
ORDER BY u.user_role;

-- ======================== PART B: the 5 views ========================

-- v_plant_overview (Reporting)
-- One row per plant: names, growth habit and how many characteristics, care guidelines, suitability records and safety records it has.
CREATE OR REPLACE VIEW v_plant_overview AS
SELECT p.plant_id,
       t.scientific_name,
       t.taxonomic_rank,
       p.growth_habit,
       (SELECT string_agg(c.common_name || ' (' || c.language_code || ')', ', ' ORDER BY c.common_name)
          FROM PlantCommonName c WHERE c.plant_id = p.plant_id)            AS common_names,
       (SELECT COUNT(*) FROM PlantCharacteristic pc WHERE pc.plant_id = p.plant_id) AS characteristic_count,
       (SELECT COUNT(*) FROM CareGuideline cg WHERE cg.plant_id = p.plant_id)       AS care_guideline_count,
       (SELECT COUNT(*) FROM RegionalSuitability rs WHERE rs.plant_id = p.plant_id) AS suitability_records,
       (SELECT COUNT(*) FROM SafetyInformation s WHERE s.plant_id = p.plant_id)     AS safety_records
FROM Plant p
JOIN TaxonomicClassification t ON t.taxon_id = p.taxon_id;

-- quick check of the view
SELECT * FROM v_plant_overview ORDER BY plant_id LIMIT 3;

-- v_regional_suitability_summary (Reporting)
-- Counts the suitability records by top-level region, region type and status.
CREATE OR REPLACE VIEW v_regional_suitability_summary AS
SELECT COALESCE(par.region_name, r.region_name) AS top_level_region,
       r.region_type,
       rs.suitability_status,
       COUNT(*) AS plant_records
FROM RegionalSuitability rs
JOIN Region r ON r.region_id = rs.region_id
LEFT JOIN Region par ON par.region_id = r.parent_region_id
GROUP BY COALESCE(par.region_name, r.region_name), r.region_type, rs.suitability_status;

-- quick check of the view
SELECT * FROM v_regional_suitability_summary ORDER BY plant_records DESC, top_level_region LIMIT 4;

-- v_user_directory_public (Security / access restriction)
-- Lets ordinary users see other users' names and roles without their emails or account dates.
CREATE OR REPLACE VIEW v_user_directory_public AS
SELECT user_id, first_name, last_name, user_role
FROM UserAccount;

-- quick check of the view
SELECT * FROM v_user_directory_public ORDER BY user_id LIMIT 3;

-- v_pending_review_queue (Security / access restriction)
-- What a reviewer needs: only the submissions with the status Pending Review, with the submitter's name but no email.
CREATE OR REPLACE VIEW v_pending_review_queue AS
SELECT s.submission_id,
       s.submission_type,
       s.submission_status,
       s.submitted_at,
       u.first_name || ' ' || u.last_name AS submitted_by,
       t.scientific_name AS plant,
       (SELECT COUNT(*) FROM SubmissionSource ss WHERE ss.submission_id = s.submission_id) AS source_count
FROM InformationSubmission s
JOIN UserAccount u ON u.user_id = s.submitted_by_user_id
LEFT JOIN Plant p ON p.plant_id = s.plant_id
LEFT JOIN TaxonomicClassification t ON t.taxon_id = p.taxon_id
WHERE s.submission_status = 'Pending Review';

-- quick check of the view
SELECT submission_id, submission_status, submitted_by, plant, source_count FROM v_pending_review_queue ORDER BY submission_id LIMIT 3;

-- v_approved_submissions (Reporting (reviewed information only))
-- Shows only approved submissions, so unreviewed information is never shown as approved (FR-18, BR-10).
CREATE OR REPLACE VIEW v_approved_submissions AS
SELECT s.submission_id, s.submission_type, s.proposed_information, s.submitted_at
FROM InformationSubmission s
WHERE s.submission_status = 'Approved';

-- quick check of the view
SELECT COUNT(*) AS approved_submissions FROM v_approved_submissions;

-- ======================== PART C: the 3 indexes ========================
-- These are the permanent indexes. The before/after EXPLAIN test for them is in
-- Part D below.

-- finds the latest searches of one user quickly
CREATE INDEX IF NOT EXISTS idx_searchhistory_user_time
    ON SearchHistory (user_id, searched_at DESC);

-- finds the plants that have a given characteristic value
CREATE INDEX IF NOT EXISTS idx_plantcharacteristic_value
    ON PlantCharacteristic (characteristic_value_id);

-- finds the plants of one region with a given suitability status
CREATE INDEX IF NOT EXISTS idx_regionalsuitability_region_status
    ON RegionalSuitability (region_id, suitability_status);

-- ======================== PART D: index test (EXPLAIN ANALYZE before and after) ========================
-- The fake rows are only for the test. ROLLBACK removes them at the end.

BEGIN;

-- drop the real indexes inside this transaction so the "before" test is honest
-- (ROLLBACK brings them back)
DROP INDEX IF EXISTS idx_searchhistory_user_time;
DROP INDEX IF EXISTS idx_plantcharacteristic_value;
DROP INDEX IF EXISTS idx_regionalsuitability_region_status;

-- fake rows for the test: 20,000 plants, 200,000 searches, and so on
INSERT INTO TaxonomicClassification (taxon_id, scientific_name, taxonomic_rank, parent_taxon_id, description)
SELECT i, 'BenchGenus' || i || ' benchsp' || i, 'species', NULL, 'Benchmark row; rolled back'
FROM generate_series(100001, 120000) AS g(i);

INSERT INTO Plant (plant_id, taxon_id) SELECT i, i FROM generate_series(100001, 120000) AS g(i);

INSERT INTO PlantCharacteristic (plant_id, characteristic_value_id)
SELECT p, ((p * 7 + k * 13) % 200) + 1
FROM generate_series(100001, 120000) AS a(p), generate_series(1, 10) AS b(k);

INSERT INTO RegionalSuitability (suitability_id, plant_id, region_id, suitability_status)
SELECT 100000 + (p - 100001) * 3 + k, p, ((p + k * 7) % 30) + 1,
       (ARRAY['Suitable','Conditionally Suitable','Unsuitable','Unknown'])[1 + (p + k) % 4]
FROM generate_series(100001, 120000) AS a(p), generate_series(1, 3) AS b(k);

INSERT INTO SearchHistory (search_id, user_id, search_criteria_summary, result_count, searched_at)
SELECT 1000 + i, (i % 40) + 1, 'benchmark search ' || i, i % 25,
       TIMESTAMPTZ '2026-12-01 00:00:00+00' - (i || ' minutes')::interval
FROM generate_series(1, 200000) AS g(i);

ANALYZE;

-- how many rows we have now
SELECT 'SearchHistory' AS tbl, COUNT(*) AS rows FROM SearchHistory
UNION ALL SELECT 'PlantCharacteristic', COUNT(*) FROM PlantCharacteristic
UNION ALL SELECT 'RegionalSuitability', COUNT(*) FROM RegionalSuitability;

-- ---------- index 1: latest searches of one user ----------
SELECT '===== INDEX 1 BEFORE =====' AS step;
EXPLAIN (ANALYZE, COSTS OFF) SELECT search_id, searched_at, result_count FROM SearchHistory WHERE user_id = 7 ORDER BY searched_at DESC LIMIT 10;
CREATE INDEX idx_searchhistory_user_time ON SearchHistory (user_id, searched_at DESC);
ANALYZE SearchHistory;
SELECT '===== INDEX 1 AFTER =====' AS step;
EXPLAIN (ANALYZE, COSTS OFF) SELECT search_id, searched_at, result_count FROM SearchHistory WHERE user_id = 7 ORDER BY searched_at DESC LIMIT 10;

-- ---------- index 2: plants with a characteristic value ----------
SELECT '===== INDEX 2 BEFORE =====' AS step;
EXPLAIN (ANALYZE, COSTS OFF) SELECT plant_id FROM PlantCharacteristic WHERE characteristic_value_id = 42;
CREATE INDEX idx_plantcharacteristic_value ON PlantCharacteristic (characteristic_value_id);
ANALYZE PlantCharacteristic;
SELECT '===== INDEX 2 AFTER =====' AS step;
EXPLAIN (ANALYZE, COSTS OFF) SELECT plant_id FROM PlantCharacteristic WHERE characteristic_value_id = 42;

-- ---------- index 3: suitable plants of a region ----------
SELECT '===== INDEX 3 BEFORE =====' AS step;
EXPLAIN (ANALYZE, COSTS OFF) SELECT plant_id FROM RegionalSuitability WHERE region_id = 5 AND suitability_status = 'Suitable';
CREATE INDEX idx_regionalsuitability_region_status ON RegionalSuitability (region_id, suitability_status);
ANALYZE RegionalSuitability;
SELECT '===== INDEX 3 AFTER =====' AS step;
EXPLAIN (ANALYZE, COSTS OFF) SELECT plant_id FROM RegionalSuitability WHERE region_id = 5 AND suitability_status = 'Suitable';

-- undo everything from this test
ROLLBACK;

-- check: our real data is back and the 3 real indexes are still there
SELECT COUNT(*) AS searchhistory_rows_now FROM SearchHistory;
SELECT indexname FROM pg_indexes WHERE schemaname = 'public' AND indexname LIKE 'idx_%';
