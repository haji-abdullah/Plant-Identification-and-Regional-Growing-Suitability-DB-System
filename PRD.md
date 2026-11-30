# Product Requirements Document (PRD)

## Plant Identification and Regional Growing Suitability Database System

**Group:** G-15 (QUERIES CREW)  
**Course:** Database Systems  
**DBMS:** PostgreSQL  
**Team members:**  
- Haji Abdullah (BCSF25M004) — Project Management and Requirements Analysis  
- Subhan Zahoor (BCSF25M003) — DB Architecture and DB Development  

**Document status:** Consolidated project requirements baseline  
**Version:** 1.0  
**Date:** 30 November 2026

## 1. Purpose

This Product Requirements Document (PRD) describes the purpose, scope, users, expected system behaviour, data requirements, business rules and quality expectations for the Plant Identification and Regional Growing Suitability Database System. It consolidates the project proposal and the requirements documented in Phase 02, while preserving the data model and ERD established in Phases 03 and 04.

The PRD is intended to act as a product-level reference for the project team. The TA's official semester-project instructions remain the authority for academic deliverables and phase-specific submission requirements.

## 2. Product Overview

The system is a PostgreSQL-based database system for organizing information about selected plant species and selected geographical regions of Pakistan. It is intended to help users find possible plant matches from selected observable characteristics and explore available botanical, growing, care, safety and regional suitability information.

The system also maintains supporting information sources and a submission-review process so that proposed information can be distinguished from reviewed and approved information. It supports plant comparison, search-history retrieval for registered users, and analytical reports about the records held in the database.

The system is a structured information and database project. It does not claim to identify every plant in Pakistan or provide complete growing suitability coverage for every Pakistani region.

## 3. Problem Statement

Information about plant characteristics, botanical classification, growing requirements, care and safety is often spread across different references. Users may also find it difficult to determine whether documented growing information is relevant to a particular region of Pakistan.

The project addresses this problem by maintaining related plant, characteristic, region, suitability and source information in a structured relational database. Users can search the recorded data and inspect the evidence and review status available for relevant information.

## 4. Goals and Objectives

1. Maintain structured records for selected plant species.
2. Maintain botanical taxonomy and observable plant characteristics.
3. Support searches for possible plant matches using one or more selected characteristics.
4. Store and display available plant growing requirements and care guidance.
5. Maintain selected geographical regions of Pakistan and recorded plant-region suitability assessments.
6. Store documented safety information when reliable supporting information is available.
7. Maintain traceable information-source records.
8. Support contributor submissions and authorized review decisions.
9. Distinguish unreviewed submissions from reviewed and approved information.
10. Support plant comparison, personal search-history retrieval and analytical database queries.
11. Enforce data integrity, access control and consistency through PostgreSQL database mechanisms.

## 5. Scope

### 5.1 In Scope

- Plant identity and botanical descriptions for the selected dataset.
- Taxonomic classifications and their hierarchy.
- Defined characteristic types, characteristic values and plant-characteristic associations.
- Characteristic-based search, including searches combining multiple characteristics.
- Retrieval of available botanical and growing information.
- Growing requirements and care guidelines.
- Region records for selected coverage areas in Pakistan.
- Plant-to-region suitability assessments with a distinct unknown status.
- Documented plant safety information supported by a traceable source.
- Information-source records.
- User accounts and role-based access distinctions.
- Information submissions, supporting sources and review records.
- Plant comparison using available characteristics and growing information.
- Search-history recording and retrieval for registered users, subject to access rules.
- Reports and analytical SQL queries about plant characteristics and recorded regional suitability.
- Authorized correction and updating of records while retaining applicable source and review information.

### 5.2 Out of Scope

- AI-based image recognition.
- Photo-based plant identification.
- A claim of complete coverage of all plant species in Pakistan.
- A claim of complete coverage of all regions of Pakistan.
- Inventing missing botanical, growing, regional suitability or safety information.
- Treating absence of a safety record as proof that a plant is safe.
- Treating unknown regional suitability as either suitable or unsuitable.
- Confirmed partnerships with institutions or experts unless separately established and documented.

## 6. Stakeholders and User Classes

| Stakeholder / User Class | Main Needs and Responsibilities | Proposed Access |
|---|---|---|
| Home Gardeners | Search plants, view growing requirements and explore regional suitability. | Read/search approved information; view own search history. |
| Plant Enthusiasts | Explore botanical characteristics, taxonomy and care information. | Read/search approved information; view own search history. |
| Nursery Owners and Growers | Explore plant requirements and regional suitability records. | Read/search approved information. |
| Agricultural and Horticultural Experts | Provide domain knowledge and help assess information quality. | May contribute information or review it if authorized. |
| Data Contributors | Submit plant information and supporting references. | Create and view own submissions; cannot approve own submissions. |
| Information Reviewers | Examine submissions, sources and proposed changes. | Review submissions and record review decisions. |
| System Administrators | Manage user access and system-level records and permissions. | Administrative access according to assigned database privileges. |

Access levels are requirements-level proposals. Their exact PostgreSQL implementation will be specified in the relevant implementation phase.

## 7. Functional Requirements

Priorities are retained from the Phase 02 SRS-lite: **Must**, **Should** and **Could**. No Could-priority functional requirement was specified in Phase 02.

| ID | Requirement | Priority |
|---|---|---|
| FR-01 | The system shall store general information for each plant species included in the dataset. | Must |
| FR-02 | The system shall maintain botanical taxonomy information for recorded plants. | Must |
| FR-03 | The system shall maintain defined types of observable plant characteristics. | Must |
| FR-04 | The system shall associate plants with one or more recorded characteristics where information is available. | Must |
| FR-05 | The system shall allow users to search for possible plant matches using selected characteristics. | Must |
| FR-06 | The system shall allow users to combine multiple selected characteristics in a plant search. | Must |
| FR-07 | The system shall display available botanical information for a selected plant. | Must |
| FR-08 | The system shall store growing requirements for selected plants where reliable information is available. | Must |
| FR-09 | The system shall maintain geographical region records for the selected coverage areas in Pakistan. | Must |
| FR-10 | The system shall store regional suitability records linking plants with selected regions. | Must |
| FR-11 | The system shall allow users to explore recorded plant suitability for a selected region. | Must |
| FR-12 | The system shall display available care guidelines for a selected plant. | Should |
| FR-13 | The system shall store documented safety information for plants where reliable information is available. | Must |
| FR-14 | The system shall maintain source records for supporting botanical, growing, care and safety information. | Must |
| FR-15 | The system shall allow authorized contributors to submit plant-related information with supporting source details. | Should |
| FR-16 | The system shall record the status of each information submission. | Must |
| FR-17 | The system shall allow authorized reviewers to examine submissions and record review decisions. | Must |
| FR-18 | The system shall distinguish submitted information from information that has been reviewed and approved. | Must |
| FR-19 | The system shall allow users to compare selected plants using available characteristics and growing information. | Should |
| FR-20 | The system shall record a user's plant search activity for later retrieval, subject to the system's access and privacy rules. | Should |
| FR-21 | The system shall allow a user to view their own search history. | Should |
| FR-22 | The system shall support reports and analytical queries about plant characteristics and recorded regional suitability. | Must |
| FR-23 | The system shall restrict administrative and review operations to authorized users. | Must |
| FR-24 | The system shall allow authorized users to correct or update records while preserving applicable source and review information. | Should |

## 8. Main Use Cases

| ID | Use Case | Primary Actor |
|---|---|---|
| UC-01 | Search plants by selected characteristics | General User |
| UC-02 | View botanical and growing information | General User |
| UC-03 | Explore regional growing suitability | General User |
| UC-04 | Compare selected plant information | General User |
| UC-05 | View personal search history | General User |
| UC-06 | Submit plant information with supporting sources | Contributor |
| UC-07 | Review submitted information and record a decision | Reviewer |
| UC-08 | Manage user access and system permissions | System Administrator |

### 8.1 Characteristic-Based Search Flow

1. The user opens the plant search function.
2. The system presents available characteristic categories and values.
3. The user selects one or more characteristics.
4. The system searches the recorded plant-characteristic associations.
5. The system displays possible matches and available basic details.
6. If no match is found, the system displays an appropriate no-results outcome and allows the user to revise the search.
7. The search may be recorded in the registered user's search history according to authentication and privacy rules.

### 8.2 Regional Suitability Exploration Flow

1. The user selects a region.
2. The system retrieves recorded plant suitability assessments for that region.
3. The system displays the recorded status and available assessment details.
4. Unknown or unrecorded suitability is not presented as confirmed suitability or unsuitability.

### 8.3 Submission and Review Flow

1. An authorized contributor submits plant-related information and supporting source details.
2. The system records the submitter, submission content, timestamp and status.
3. An authorized reviewer examines the submission and its sources.
4. The reviewer records a decision and any applicable comments.
5. Information is not presented as approved until the required review process has been completed successfully.
6. A contributor must not approve their own submission.

## 9. Data Requirements

The database is expected to maintain the following categories:

- Plant identity and general botanical descriptions.
- Taxonomic classifications and their hierarchical relationships.
- Characteristic types, characteristic values and plant-characteristic associations.
- Plant growing requirements and care guidelines.
- Geographical regions and regional growing suitability records.
- Documented plant safety information.
- Information sources and references supporting stored information.
- User accounts, contributor submissions and review records.
- Search history for registered users.

### 9.1 Data Quality

- Plant records must have distinguishable identities and must not be unintentionally duplicated.
- Required identifying fields must not be empty.
- Taxonomic and characteristic values must use consistent terminology.
- Suitability records must refer to existing plant and region records.
- Factual botanical, growing and safety information should be traceable to supporting sources.
- Unverified submissions must not be represented as reviewed or approved information.
- Unknown information must remain unknown rather than being replaced with invented values.
- Referential relationships must remain valid through database integrity constraints.

### 9.2 Data Retention and Volume

Approved plant information and its source records are intended to be retained for the life of the project database. Submission and review records should be retained to preserve review history. Search-history retention should be limited to the period required for the system's purpose and applicable privacy rules. Exact retention periods and deletion policy remain unresolved.

The initial dataset will cover a limited selection of plants and selected regions of Pakistan. Exact record counts and annual growth estimates have not been established. They will be documented when the initial dataset and data-collection approach are finalized.

## 10. Source and Evidence Requirements

Potential source categories include published botanical references and plant identification guides, relevant government or institutional agricultural and horticultural publications, research papers, credible publications, documented regional climate and environmental information, expert input, and contributor submissions accompanied by references.

These are potential source categories, not confirmed partnerships or verified datasets. Each source must be evaluated before information is entered as approved data. Source details should be recorded sufficiently to identify and trace the reference.

A safety-information record must have a supporting source. If no safety information is available, the system must not imply that the plant is safe. Regional suitability must also distinguish unknown status from documented suitable, conditionally suitable or unsuitable assessments.

## 11. Business Rules

The following 13 rules are carried forward from Phase 02 and Phase 03.

| ID | Business Rule |
|---|---|
| BR-01 | Each plant record must have a unique identifier. |
| BR-02 | A plant-characteristic association must refer to an existing plant and an existing characteristic value. |
| BR-03 | The same plant-characteristic association must not be stored more than once for the same characteristic value. |
| BR-04 | Each regional suitability record must refer to an existing plant and an existing region. |
| BR-05 | A regional suitability record must not be treated as established when its required supporting assessment or evidence is missing; unknown suitability must remain distinguishable from suitable or unsuitable. |
| BR-06 | A source record must have a unique identifier and sufficient reference information to identify the source. |
| BR-07 | A submission must have a recorded submitter and an identifiable submission status. |
| BR-08 | Only an authorized reviewer may record a review decision for a submission. |
| BR-09 | A contributor must not approve their own submission. |
| BR-10 | Information must not be presented as approved until the required review process has been completed successfully. |
| BR-11 | A search-history record must be associated with the user whose search it records, where the user is authenticated. |
| BR-12 | A user may view their own search history but must not access another user's private search history without appropriate authorization. |
| BR-13 | Plant safety information must only be stored as documented information supported by a traceable source; missing information must not be interpreted as proof of safety. |

Database enforcement is to be implemented using the appropriate combination of primary keys, foreign keys, unique constraints, NOT NULL and CHECK constraints, controlled functions/triggers, database privileges and row-level security where applicable. The exact implementation belongs to the later design and implementation phases.

## 12. Non-Functional Requirements

| ID | Requirement |
|---|---|
| NFR-01 Performance | Common plant searches using indexed characteristics should return results efficiently. A measurable response-time target will be established after the initial dataset size and test environment are defined. |
| NFR-02 Integrity | The database shall use appropriate primary keys, foreign keys, unique constraints, NOT NULL constraints and CHECK constraints to protect data integrity. |
| NFR-03 Consistency | Related records shall use consistent identifiers and controlled values to avoid contradictory or duplicate information. |
| NFR-04 Security | Access to submissions, review operations, user information and administrative functions shall be restricted according to assigned permissions. |
| NFR-05 Privacy | Personal user information and private search history shall only be accessible to authorized users for legitimate system purposes. |
| NFR-06 Reliability | The database shall preserve committed data and prevent invalid relationships through database constraints and transaction handling. |
| NFR-07 Maintainability | Database objects, requirements and documentation shall use consistent names and be maintained in the shared version-control repository. |
| NFR-08 Backup and Recovery | A backup approach shall be documented so that the database can be restored after data loss or system failure. |
| NFR-09 Scalability | The schema should support adding further plant species, characteristics, sources and regions without requiring fundamental redesign. |
| NFR-10 Data Traceability | Stored factual information should be traceable to its supporting source and, where applicable, its submission and review history. |

## 13. System Data Model Baseline

The following 18 entities are the Phase 03/Phase 04 project baseline. Their names and relationships must remain consistent in subsequent relational mapping, DDL, queries, reports and implementation documents unless a change is formally reviewed and recorded.

1. **TaxonomicClassification** — taxonomic name, rank, optional parent taxon and description.
2. **Plant** — plant record, linked to one taxonomic classification, with botanical description, growth habit and creation timestamp.
3. **PlantCommonName** — common names and language codes associated with a plant.
4. **CharacteristicType** — controlled categories of observable characteristics.
5. **CharacteristicValue** — defined values belonging to a characteristic type.
6. **PlantCharacteristic** — associative/dependent entity connecting plants and characteristic values; composite primary key.
7. **PlantGrowingRequirement** — plant growing requirement values, units, notes and optional source.
8. **Region** — geographical region with optional parent region and country code defaulting to PK.
9. **RegionalSuitability** — plant-region assessment, status, notes and assessment date; one record per plant-region pair in the current model.
10. **CareGuideline** — plant care instructions, title, optional frequency and optional source.
11. **SafetyInformation** — documented plant safety information with required source and optional risk level.
12. **InformationSource** — source type, title, author/organization, publisher, publication year, URL and access date where available.
13. **UserAccount** — user identity and role.
14. **InformationSubmission** — information submitted by a user, optionally associated with an existing plant, with content, type, status and timestamp.
15. **SubmissionSource** — associative/dependent entity connecting submissions and sources; composite primary key.
16. **ReviewRecord** — review decision, reviewer, comments and timestamp for a submission.
17. **SearchHistory** — registered user's search summary, result count and timestamp.
18. **RegionalSuitabilitySource** — associative/dependent entity connecting suitability assessments and sources; composite primary key.

### 13.1 Relationship Baseline

The Phase 03/04 model contains 23 documented relationships, including:

- Recursive parent-child relationships in TaxonomicClassification and Region.
- A one-to-one TaxonomicClassification-to-Plant relationship in the current model.
- One-to-many relationships from Plant to PlantCommonName, PlantGrowingRequirement, CareGuideline and SafetyInformation.
- CharacteristicType-to-CharacteristicValue one-to-many, with Plant-to-CharacteristicValue many-to-many resolved by PlantCharacteristic.
- Plant-to-Region many-to-many resolved by RegionalSuitability.
- InformationSource links to growing requirements, care guidelines and safety information.
- UserAccount-to-InformationSubmission, UserAccount-to-ReviewRecord and UserAccount-to-SearchHistory relationships.
- InformationSubmission-to-InformationSource many-to-many resolved by SubmissionSource.
- RegionalSuitability-to-InformationSource many-to-many resolved by RegionalSuitabilitySource.
- InformationSubmission-to-ReviewRecord one-to-many.

### 13.2 Existing Design Constraints to Preserve

- Plant.taxon_id is unique, making the current Plant-to-TaxonomicClassification relationship one-to-one. This is carried forward from Phase 03 and Phase 04; it is not to be silently changed.
- RegionalSuitability has a unique constraint on (plant_id, region_id), so the current model permits one current suitability record per plant-region pair, not a history of multiple assessments.
- SearchHistory is scoped to registered users in the current model.
- SafetyInformation requires a source.
- PlantCharacteristic, SubmissionSource and RegionalSuitabilitySource are associative/dependent entities with composite primary keys.
- UserAccount uses a user_role attribute; no role subtype hierarchy is currently included.

## 14. Assumptions, Constraints and Risks

### 14.1 Assumptions

- PostgreSQL is the selected DBMS.
- The initial dataset will be limited and populated from traceable information sources.
- Access distinctions will be implemented through database permissions and related mechanisms.
- The project will be evaluated against the TA's phase-specific requirements.

### 14.2 Constraints

- The project is an academic Database Systems semester project.
- The scope is limited to selected plants and selected regions of Pakistan.
- The system must use relational database design and PostgreSQL.
- The design must remain consistent across the project phases and repository deliverables.

### 14.3 Risks and Mitigations

| Risk | Mitigation |
|---|---|
| Limited reliable plant data | Use traceable sources, document gaps and avoid inventing missing information. |
| Conflicting information between sources | Record source details and use review before approving information. |
| Incomplete regional suitability evidence | Represent unknown or unavailable suitability separately from confirmed suitability. |
| Scope becoming too large | Limit the initial dataset to selected plants and selected regions. |
| Unauthorized or incorrect submissions | Use role-based permissions, validation and reviewer approval. |
| Inconsistent design across phases | Maintain this PRD, the phase documents and a design-decision log; record and propagate approved changes. |

## 15. Open Decisions and Items Requiring Confirmation

The following items are not treated as finalized requirements because the existing phase documents leave them open or because the current model carries a design choice that may need team confirmation.

1. **Taxonomy cardinality:** The current model restricts each taxonomic classification to at most one Plant record. Confirm that TaxonomicClassification records in this project are intended to represent only the taxonomic level used for individual plant records. Any change to one-to-many cardinality requires an approved change to Phase 03 and Phase 04 before Phase 05 mapping.
2. **Suitability assessment history:** The current unique plant-region pair permits one current record only. Confirm whether historical reassessments are outside the required scope.
3. **User authentication:** The data model includes UserAccount, but authentication mechanism and password/security handling are not yet specified in the phase baseline.
4. **Search history retention:** Exact retention period and deletion policy remain undecided.
5. **Performance target:** A measurable response-time target requires a defined dataset size and test environment.
6. **Interview/survey:** Phase 02 planned an interview with a relevant domain participant, but it had not yet been conducted when that document was prepared. Update this item only after the interview is actually completed.
7. **Data-source selection:** Potential source categories are identified, but specific sources and actual dataset coverage must be verified and recorded during data collection.
8. **Repository URL:** The Phase 01 proposal and later phase documents contain different spellings of the GitHub repository URL. Verify the actual repository address and standardize it in all project documents.

## 16. Traceability to Project Phases

- **Phase 01 — Proposal:** Project identity, problem statement, stakeholders, objectives, sample questions, initial entity ideas and decision not to include the optional AI track.
- **Phase 02 — SRS-lite:** Stakeholder classes, 24 functional requirements, 13 business rules, 10 non-functional requirements, use cases, data needs, source categories and risks.
- **Phase 03 — Structured Data Model:** 18 entities, attributes, keys, constraints, 23 relationships, participation/cardinality, weak entities and business-rule enforcement proposals.
- **Phase 04 — ERD:** Crow's Foot ERD using the Phase 03 model, including keys, cardinalities, participation, associative weak entities and design justifications.
- **Phase 05 onward:** Relational mapping, functional dependencies, normalization, DDL, sample data, SQL queries, views, indexes, functions, triggers, transactions, security, testing and final documentation must be consistent with this PRD and the approved ERD.

## 17. Change-Control and Consistency Policy

1. Do not silently replace an existing requirement, entity, attribute, relationship, business rule or design decision.
2. Classify project items as **DECIDED**, **PROPOSED** or **UNRESOLVED**.
3. Before changing an existing decision, document the reason, alternatives, consequences and affected deliverables.
4. A proposed change to the data model must be reviewed by both team members before it is treated as finalized.
5. Once approved, update this PRD, the relevant earlier phase document, the design-decision log, the ERD and all affected later-phase artifacts.
6. Keep naming, identifiers, constraints and relationship semantics consistent across documentation and PostgreSQL implementation.
7. Never claim TA approval unless it has actually been received.

## 18. Project Repository

The repository URL recorded in the Phase 01 proposal is:

`https://github.com/haji-abdullah/Plant-Identification-and-RegionalGrowing-Suitability-DB-System`

**Verification required:** The Phase 02 and Phase 03 documents contain a slightly different URL spelling. Confirm the actual repository URL before final submission and update all documents consistently.

---

**End of PRD**
