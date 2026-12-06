-- G-15 | Phase 06 | PostgreSQL DDL
-- Project: Plant Identification and Regional Growing Suitability Database System

BEGIN;

CREATE TABLE TaxonomicClassification (
    taxon_id BIGINT PRIMARY KEY,
    scientific_name VARCHAR(200) NOT NULL UNIQUE,
    taxonomic_rank VARCHAR(30) NOT NULL,
    parent_taxon_id BIGINT NULL,
    description TEXT NULL,
    CONSTRAINT fk_taxon_parent
        FOREIGN KEY (parent_taxon_id)
        REFERENCES TaxonomicClassification(taxon_id)
        ON DELETE SET NULL
);

CREATE TABLE CharacteristicType (
    characteristic_type_id BIGINT PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NULL
);

CREATE TABLE InformationSource (
    source_id BIGINT PRIMARY KEY,
    source_type VARCHAR(40) NOT NULL,
    title VARCHAR(250) NOT NULL,
    author_or_organization VARCHAR(200) NULL,
    publisher VARCHAR(180) NULL,
    publication_year SMALLINT NULL,
    source_url TEXT NULL UNIQUE,
    accessed_on DATE NULL
);

CREATE TABLE UserAccount (
    user_id BIGINT PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(254) NOT NULL UNIQUE,
    -- IMPLEMENTATION CHOICE: Phase 05 did not enumerate role values.
    user_role VARCHAR(30) NOT NULL
        CHECK (user_role IN ('User', 'Contributor', 'Reviewer', 'Administrator')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Region (
    region_id BIGINT PRIMARY KEY,
    parent_region_id BIGINT NULL,
    region_name VARCHAR(120) NOT NULL,
    region_type VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL DEFAULT 'PK',
    CONSTRAINT fk_region_parent
        FOREIGN KEY (parent_region_id)
        REFERENCES Region(region_id)
        ON DELETE SET NULL
);

CREATE TABLE Plant (
    plant_id BIGINT PRIMARY KEY,
    taxon_id BIGINT NOT NULL UNIQUE,
    botanical_description TEXT NULL,
    growth_habit VARCHAR(80) NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_plant_taxon
        FOREIGN KEY (taxon_id)
        REFERENCES TaxonomicClassification(taxon_id)
        ON DELETE RESTRICT
);

CREATE TABLE PlantCommonName (
    common_name_id BIGINT PRIMARY KEY,
    plant_id BIGINT NOT NULL,
    common_name VARCHAR(150) NOT NULL,
    language_code VARCHAR(10) NOT NULL,
    CONSTRAINT uq_plant_common_name
        UNIQUE (plant_id, common_name, language_code),
    CONSTRAINT fk_common_name_plant
        FOREIGN KEY (plant_id)
        REFERENCES Plant(plant_id)
        ON DELETE CASCADE
);

CREATE TABLE CharacteristicValue (
    characteristic_value_id BIGINT PRIMARY KEY,
    characteristic_type_id BIGINT NOT NULL,
    value_label VARCHAR(120) NOT NULL,
    description TEXT NULL,
    CONSTRAINT uq_characteristic_value
        UNIQUE (characteristic_type_id, value_label),
    CONSTRAINT fk_value_type
        FOREIGN KEY (characteristic_type_id)
        REFERENCES CharacteristicType(characteristic_type_id)
        ON DELETE RESTRICT
);

CREATE TABLE PlantCharacteristic (
    plant_id BIGINT NOT NULL,
    characteristic_value_id BIGINT NOT NULL,
    observation_notes TEXT NULL,
    PRIMARY KEY (plant_id, characteristic_value_id),
    CONSTRAINT fk_plant_characteristic_plant
        FOREIGN KEY (plant_id)
        REFERENCES Plant(plant_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_plant_characteristic_value
        FOREIGN KEY (characteristic_value_id)
        REFERENCES CharacteristicValue(characteristic_value_id)
        ON DELETE RESTRICT
);

CREATE TABLE PlantGrowingRequirement (
    requirement_id BIGINT PRIMARY KEY,
    plant_id BIGINT NOT NULL,
    requirement_type VARCHAR(60) NOT NULL,
    minimum_value NUMERIC(10,2) NULL,
    maximum_value NUMERIC(10,2) NULL,
    text_value TEXT NULL,
    unit VARCHAR(30) NULL,
    requirement_notes TEXT NULL,
    source_id BIGINT NULL,
    CONSTRAINT fk_requirement_plant
        FOREIGN KEY (plant_id)
        REFERENCES Plant(plant_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_requirement_source
        FOREIGN KEY (source_id)
        REFERENCES InformationSource(source_id)
        ON DELETE SET NULL
);

CREATE TABLE RegionalSuitability (
    suitability_id BIGINT PRIMARY KEY,
    plant_id BIGINT NOT NULL,
    region_id BIGINT NOT NULL,
    -- IMPLEMENTATION CHOICE: Phase 05 required a CHECK but omitted its value list.
    suitability_status VARCHAR(30) NOT NULL
        CHECK (suitability_status IN ('Suitable', 'Conditionally Suitable', 'Unsuitable', 'Unknown')),
    assessment_notes TEXT NULL,
    assessed_on DATE NULL,
    CONSTRAINT uq_plant_region_suitability UNIQUE (plant_id, region_id),
    CONSTRAINT fk_suitability_plant
        FOREIGN KEY (plant_id)
        REFERENCES Plant(plant_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_suitability_region
        FOREIGN KEY (region_id)
        REFERENCES Region(region_id)
        ON DELETE RESTRICT
);

CREATE TABLE CareGuideline (
    care_guideline_id BIGINT PRIMARY KEY,
    plant_id BIGINT NOT NULL,
    guideline_title VARCHAR(150) NOT NULL,
    instructions TEXT NOT NULL,
    frequency VARCHAR(80) NULL,
    source_id BIGINT NULL,
    CONSTRAINT fk_care_plant
        FOREIGN KEY (plant_id)
        REFERENCES Plant(plant_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_care_source
        FOREIGN KEY (source_id)
        REFERENCES InformationSource(source_id)
        ON DELETE SET NULL
);

CREATE TABLE SafetyInformation (
    safety_info_id BIGINT PRIMARY KEY,
    plant_id BIGINT NOT NULL,
    safety_topic VARCHAR(120) NOT NULL,
    safety_description TEXT NOT NULL,
    -- IMPLEMENTATION CHOICE: illustrative controlled vocabulary pending team/TA confirmation.
    risk_level VARCHAR(30) NULL
        CHECK (risk_level IN ('Low', 'Moderate', 'High', 'Unknown')),
    source_id BIGINT NOT NULL,
    CONSTRAINT uq_plant_safety_topic UNIQUE (plant_id, safety_topic),
    CONSTRAINT fk_safety_plant
        FOREIGN KEY (plant_id)
        REFERENCES Plant(plant_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_safety_source
        FOREIGN KEY (source_id)
        REFERENCES InformationSource(source_id)
        ON DELETE RESTRICT
);

CREATE TABLE InformationSubmission (
    submission_id BIGINT PRIMARY KEY,
    submitted_by_user_id BIGINT NOT NULL,
    plant_id BIGINT NULL,
    submission_type VARCHAR(40) NOT NULL,
    proposed_information TEXT NOT NULL,
    -- IMPLEMENTATION CHOICE: Phase 05 did not enumerate status values.
    submission_status VARCHAR(30) NOT NULL
        CHECK (submission_status IN ('Pending Review', 'Approved', 'Rejected', 'Needs Correction')),
    submitted_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_submission_user
        FOREIGN KEY (submitted_by_user_id)
        REFERENCES UserAccount(user_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_submission_plant
        FOREIGN KEY (plant_id)
        REFERENCES Plant(plant_id)
        ON DELETE SET NULL
);

CREATE TABLE SubmissionSource (
    submission_id BIGINT NOT NULL,
    source_id BIGINT NOT NULL,
    PRIMARY KEY (submission_id, source_id),
    CONSTRAINT fk_submission_source_submission
        FOREIGN KEY (submission_id)
        REFERENCES InformationSubmission(submission_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_submission_source_source
        FOREIGN KEY (source_id)
        REFERENCES InformationSource(source_id)
        ON DELETE RESTRICT
);

CREATE TABLE ReviewRecord (
    review_id BIGINT PRIMARY KEY,
    submission_id BIGINT NOT NULL,
    reviewer_user_id BIGINT NOT NULL,
    -- IMPLEMENTATION CHOICE: review decision vocabulary.
    review_decision VARCHAR(30) NOT NULL
        CHECK (review_decision IN ('Approved', 'Rejected', 'Needs Correction')),
    review_comments TEXT NULL,
    reviewed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_review_submission
        FOREIGN KEY (submission_id)
        REFERENCES InformationSubmission(submission_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_review_user
        FOREIGN KEY (reviewer_user_id)
        REFERENCES UserAccount(user_id)
        ON DELETE RESTRICT
);

CREATE TABLE SearchHistory (
    search_id BIGINT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    search_criteria_summary TEXT NOT NULL,
    result_count INTEGER NOT NULL CHECK (result_count >= 0),
    searched_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_search_user
        FOREIGN KEY (user_id)
        REFERENCES UserAccount(user_id)
        ON DELETE RESTRICT
);

CREATE TABLE RegionalSuitabilitySource (
    suitability_id BIGINT NOT NULL,
    source_id BIGINT NOT NULL,
    PRIMARY KEY (suitability_id, source_id),
    CONSTRAINT fk_suitability_source_suitability
        FOREIGN KEY (suitability_id)
        REFERENCES RegionalSuitability(suitability_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_suitability_source_source
        FOREIGN KEY (source_id)
        REFERENCES InformationSource(source_id)
        ON DELETE RESTRICT
);

COMMIT;

-- Verification query: expected 18 rows, one for each project table.
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public' AND table_type = 'BASE TABLE'
ORDER BY table_name;
