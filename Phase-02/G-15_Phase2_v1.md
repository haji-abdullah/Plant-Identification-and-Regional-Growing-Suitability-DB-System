# Phase 2: Requirements Document (SRS-lite)

## Plant Identification and Regional Growing Suitability Database System

| | |
|---|---|
| **Group** | G-15 (team name: Queries Crew) |
| **Members** | Subhan Zahoor (BCSF25M003), Haji Abdullah (BCSF25M004) |
| **DBMS** | PostgreSQL |
| **GitHub repository** | https://github.com/haji-abdullah/Plant-Identification-and-Regional-Growing-Suitability-DB-System |
| **Version** | v1 |

> Items marked **[OPEN]** are not decided yet. Items marked **[PROPOSED]** are our current suggestion and may change in later phases. This document focuses on data, not on screens.

---

## 1. Introduction

### 1.1 Purpose
This document lists what our database must store, what it must do, and which rules it must enforce. It is the base for the later phases: entities, ERD, schema, SQL, testing.

### 1.2 Scope
The system is a PostgreSQL database for plants of **Pakistan**. It lets users search plants by visible features, see growing needs, care tasks, toxicity and regional suitability, and keeps a checking process for the reliability of plant records. It does not use AI or photo recognition. A website or app is not required.

### 1.3 Definitions

| Term | Meaning |
|---|---|
| Trait | A visible feature of a plant, like "blue flower" or "needle-shaped leaf" |
| Taxon | A group in the plant classification (kingdom, family, genus, species) |
| Contributor | A user who adds plant information |
| Verifier | A user who checks plant records |
| VERIFIED / UNVERIFIED / REJECTED | The three checking statuses of a plant record **[PROPOSED]** |
| Regional suitability | A recorded statement that a plant suits, or has been recorded in, a region **[OPEN: exact meaning]** |
| SRS-lite | A short requirements document |

### 1.4 Intended audience
The TA, and both team members.

### 1.5 Problem statement
People find it hard to identify a plant from how it looks, and to know if it can grow in their area. Information about classification, appearance, sunlight, water, soil, care, toxicity and regions is spread across many sources, and it is often unclear who checked it.

### 1.6 Objectives
1. Let users find possible plant matches by selecting visible traits, ranked by SQL.
2. Store classification, growing needs, care tasks, toxicity and conservation information.
3. Record which regions of Pakistan suit which plants.
4. Keep the source of each record and a separate checking process.
5. Enforce important rules inside the database.
6. Answer useful analytical questions about plants, regions and data quality.

---

## 2. Stakeholders and User Classes

| Stakeholder | Role | How they work with the data | Access level **[PROPOSED]** |
|---|---|---|---|
| Home gardener | Searches plants | Searches by traits, reads plant details, views own search history | Read only on plant data. Can add own searches and read them |
| Nursery user | Explores plants | Searches by traits and region | Same as home gardener |
| Contributor | Adds data | Adds plants, traits, requirements, care tasks, toxicity and sources | Can insert and edit own UNVERIFIED records. Cannot verify |
| Verifier | Checks data | Reviews records and marks them VERIFIED or REJECTED, with notes | Can read all plant records and add verification records. Cannot verify own submissions |
| Administrator | Manages system | Manages users, roles and reference data (regions, traits, sources). Can run reports | Full control of reference data and users. Can verify records of other people |
| TA / evaluator | Reviews project | Reads documents and scripts | Not a system user |

Exact database permissions will be designed in Phase 8. **[OPEN]**

---

## 3. Data Collection and Sources

### 3.1 Where the data will come from (planned, not yet confirmed)

| Source | Planned use | Notes |
|---|---|---|
| Flora of Pakistan | Taxonomy, descriptions, distribution in Pakistan | Coverage and format to be checked |
| GBIF | Taxonomy and recorded occurrences | An occurrence record is evidence that a plant was seen, not proof that it can be cultivated |
| Plants of the World Online (Kew) | Taxonomy, accepted names, distribution | Coverage to be checked |
| Pakistan Meteorological Department | Regional climate information | Climate alone is not proof that a plant suits a region |
| Other reliable plant, gardening and safety references | Growing needs, care tasks, toxicity | To be chosen |

We have **not** confirmed that these sources provide every field we need, or what their licenses allow. We will check this before using them and will not invent missing data. **[OPEN]**

### 3.2 Interview or survey
An interview with a real person from the domain is strongly encouraged. **[OPEN: not done yet]**

- **Planned interviewee:** a gardener, nursery worker, or botany student/teacher. To be decided.
- **Questions we plan to ask:**
  1. How do you currently find the name of a plant you do not know?
  2. Which visible features do you use first (flower colour, leaf shape, size, other)?
  3. What do you need to know before growing a plant (sun, water, soil, region)?
  4. Do you check if a plant is poisonous for pets or children? Where do you look?
  5. How do you decide that plant information from the internet can be trusted?
  6. Which regions or climates in Pakistan matter most for your plants?
- **Summary of findings:** will be added here after the interview is done. We will not write findings before it happens.

---

## 4. Functional Requirements

Priority: **M** = Must, **S** = Should, **C** = Could.

### 4.1 Search and matching

| ID | Requirement | Priority |
|---|---|---|
| FR-01 | The system shall let a user select one or more visible traits to search for plants. | M |
| FR-02 | The system shall rank plants by the number of selected traits they match, with the best match first. | M |
| FR-03 | The system shall also show partial matches when no plant matches every selected trait. | M |
| FR-04 | The system shall show how many of the selected traits each result matched. | S |
| FR-05 | The system shall allow growing needs (for example sunlight, water level) to be used in the same search. | M |
| FR-06 | The system shall return an empty result with a clear message when no plant matches, and shall not invent results. | M |
| FR-07 | The system shall not treat a missing value as a match or as a mismatch automatically. How it affects ranking is decided later. | S |

### 4.2 Plant information

| ID | Requirement | Priority |
|---|---|---|
| FR-08 | The system shall store one scientific name for each plant, and allow many common or local names (including Urdu and regional names). | M |
| FR-09 | The system shall allow searching for a plant by any of its common or local names. | S |
| FR-10 | The system shall store the classification hierarchy (kingdom, family, genus, species) and link each plant to its species. | M |
| FR-11 | The system shall let users browse a family, its genera, and its plants, with counts of recorded plants. | S |
| FR-12 | The system shall store the minimum and maximum height of each plant. | M |
| FR-13 | The system shall store one growing requirement profile for each plant: sunlight, water level, soil type, minimum and maximum pH. | M |
| FR-14 | The system shall store care tasks for a plant (task name, how often in days, season). | M |
| FR-15 | The system shall store toxicity information separately for pets and children, with severity and symptoms. | M |
| FR-16 | The system shall show unknown toxicity as "unknown", and never as "safe". | S |
| FR-17 | The system shall store conservation information where reliable data exists. | C |

### 4.3 Regions

| ID | Requirement | Priority |
|---|---|---|
| FR-18 | The system shall store a list of regions of Pakistan. | M |
| FR-19 | The system shall record which plants are suitable for, or recorded in, which regions, with a status and supporting notes. | M |
| FR-20 | The system shall let a user find plants for a region, optionally with extra conditions such as low water need. | M |
| FR-21 | The system shall let a user find plants recorded for more than one region. | S |

### 4.4 Sources and verification

| ID | Requirement | Priority |
|---|---|---|
| FR-22 | The system shall store the sources of plant information (name, type, link, access date) and link records to them. | M |
| FR-23 | The system shall let contributors add plants. A new or imported plant shall start as UNVERIFIED. | M |
| FR-24 | The system shall let a verifier mark a plant VERIFIED or REJECTED, with a date and a note. | M |
| FR-25 | The system shall refuse verification of a plant by the same user who added it. | M |
| FR-26 | The system shall allow only verifiers and administrators to verify plants. | M |
| FR-27 | The system shall show the verification status of every plant record, and shall never show UNVERIFIED or REJECTED information as verified. | M |

### 4.5 Users, search history and rules

| ID | Requirement | Priority |
|---|---|---|
| FR-28 | The system shall store users, each with one role. | M |
| FR-29 | The system shall let an administrator manage users and roles. | M |
| FR-30 | The system shall record each search with the user, the time, and the traits selected. | M |
| FR-31 | The system shall not let ordinary users change or delete saved search records. | M |
| FR-32 | The system shall let a user see their own search history. | S |
| FR-33 | The system shall refuse invalid data: minimum height above maximum height, minimum pH above maximum pH, care frequency of zero or less. | M |
| FR-34 | The system shall refuse a plant whose scientific name already exists. | M |

### 4.6 Reports and security

| ID | Requirement | Priority |
|---|---|---|
| FR-35 | The system shall be able to answer the analytical questions listed in section 5.4. | M |
| FR-36 | The system shall provide views that show only the information a given role is allowed to see. | M |
| FR-37 | The system shall provide a summary report of data quality (records waiting for verification, plants with missing requirements, plants with no care tasks). | S |

---

## 5. Data Requirements

### 5.1 What must be stored
- Users and their roles
- Classification groups (kingdom, family, genus, species)
- Plants with scientific names, heights, status and who added them
- Common and local names
- Visible traits, and which plants have which traits
- Growing requirements
- Regions and plant-region suitability
- Care tasks
- Toxicity for pets and children
- Conservation status
- Sources
- Verification records
- Search history and the traits selected in each search

The detailed list of entities, attributes and relationships will be finished in Phase 3.

### 5.2 How long data is kept
**[PROPOSED]**
- Plant records stay until an administrator removes them.
- REJECTED records stay so that the history of checking is kept.
- Search history is append-only and is not deleted by ordinary users. How long it is kept is **[OPEN]**.

### 5.3 Expected volume and growth
These are **targets**, not promises, because we have not confirmed what the data sources can give.

| Data | Target for the project |
|---|---|
| Plants | about 50 to 100 carefully chosen plants |
| Plant-trait links | 500 or more (this is expected to be our largest table) |
| Common names | about 100 to 200 |
| Classification groups | about 100 to 150 |
| Regions of Pakistan | around 10 **[OPEN: depends on the chosen classification]** |
| Care tasks | about 100 to 200 |
| Search history | generated realistic sample data for testing |

The data may grow slowly as contributors add plants. Real data will be used wherever possible. Generated data will only be used to reach the required volume, and it will be clearly labelled.

### 5.4 Questions the data must answer

1. Which plants best match selected visible traits?
2. Which plants suit a region and need low water?
3. Which plant families contain the most recorded plants?
4. Which genera contain the most species?
5. Which plants have no care tasks recorded?
6. Which plants are recorded for more than one region?
7. Which plants have severe toxicity warnings for pets?
8. Which plants have severe toxicity warnings for children?
9. Which contributors have the most verified records?
10. Which traits are searched most often?
11. Which plant records are waiting for verification?
12. Which plants have incomplete growing requirements?
13. Which regions have the most suitable plants?
14. Which sources give the most verified information?

### 5.5 Data quality rules
- **Validity:** heights, pH values and care frequencies must be sensible (see the business rules).
- **Uniqueness:** a scientific name appears only once. Duplicates and synonyms are checked before import.
- **Completeness:** missing information is stored as unknown. It is never guessed.
- **Source:** the source of information is recorded wherever possible.
- **Status:** imported plants start as UNVERIFIED.
- **Independence:** nobody verifies their own record.

---

## 6. Business Rules

| ID | Rule | Related requirements |
|---|---|---|
| BR-01 | Minimum plant height must be less than or equal to maximum plant height. | FR-12, FR-33 |
| BR-02 | A user who adds a plant cannot verify that same plant. | FR-24, FR-25 |
| BR-03 | A plant cannot be marked VERIFIED without an authorized verifier and a verification date. | FR-24, FR-26, FR-27 |
| BR-04 | The scientific name of a plant must be unique. | FR-08, FR-34 |
| BR-05 | Search logs must not be updated or deleted by ordinary users. | FR-30, FR-31 |
| BR-06 | Every plant must be linked to a species-level classification group. | FR-10 |
| BR-07 | A classification group cannot be its own parent, and the hierarchy must not contain loops. | FR-10, FR-11 |
| BR-08 | Care task frequency must be greater than zero. | FR-14, FR-33 |
| BR-09 | Every toxicity record must state its target (pet or child) and its severity. | FR-15, FR-16 |
| BR-10 | Minimum pH must be less than or equal to maximum pH. | FR-13, FR-33 |
| BR-11 | Only authorized verifiers or administrators can verify plant records. | FR-26 |
| BR-12 | A plant can have at most one toxicity record for each target. | FR-15 |
| BR-13 | New and imported plant records start as UNVERIFIED. | FR-23, FR-27 |

Each rule will be matched with a database mechanism (key, UNIQUE, NOT NULL, CHECK, trigger, function or permission) in Phase 3. Rules that involve more than one table will not rely on a CHECK constraint alone.

---

## 7. Non-Functional Requirements (Data-Focused)

| Area | Requirement |
|---|---|
| **Performance** | A trait search on the demo data (at least 1,000 plant-trait rows) shall return in under 1 second. We will show this with indexes and EXPLAIN output. |
| **Integrity** | Important rules are enforced by the database itself (keys, constraints, triggers), not only by an application. |
| **Consistency** | Multi-step changes, such as adding a plant with its traits and requirements, shall succeed completely or not at all (transactions). |
| **Security** | Users get only the permissions of their role. Search history cannot be changed by ordinary users. Views limit what each role can see. |
| **Privacy** | User emails and search history are personal data. Only the owner and administrators can read them **[PROPOSED]**. |
| **Backup and recovery** | A written backup and recovery plan will be prepared (Phase 8). |
| **Availability** | This is a course project, so no high-availability target is promised. |
| **Scalability** | The design should allow more plants and regions to be added without changing the structure of the tables. |
| **Maintainability** | Scripts run on a clean database without manual fixes. Naming is consistent across all documents. |

---

## 8. Use Cases

### 8.1 Use case diagram

![Use case diagram](G-15_UseCaseDiagram.png)

### 8.2 List of use cases

| ID | Use case | Main actor |
|---|---|---|
| UC-01 | Search plants by traits | Gardener / Nursery user |
| UC-02 | View plant details (names, classification, growing needs, care, toxicity) | Gardener / Nursery user |
| UC-03 | Find plants for a region | Gardener / Nursery user |
| UC-04 | Submit a plant with a source | Contributor |
| UC-05 | Verify or reject a plant | Verifier, Administrator |
| UC-06 | View own search history | Gardener / Nursery user |
| UC-07 | Manage users and roles | Administrator |
| UC-08 | View reports | Administrator |

### 8.3 Detailed use cases

#### UC-01: Search plants by traits

| | |
|---|---|
| **Actor** | Gardener / Nursery user |
| **Precondition** | The user has an account and plants with traits are stored. |
| **Main flow** | 1. The user selects one or more traits (for example blue flower, small size) and optionally a growing need (full sun). <br>2. The system saves the search and the selected traits in the search history. <br>3. The system counts how many selected traits each plant matches. <br>4. The system returns plants ranked from the most matches to the fewest. <br>5. Each result shows its names, the number of matches, its growing needs and any toxicity warning. |
| **Alternate flow** | A1. No plant matches every trait: partial matches are shown in lower positions. <br>A2. No plant matches any trait: the system says that no plants were found. <br>A3. A plant has an unknown value: it is shown as unknown and is not counted as a match. |
| **Postcondition** | The search is stored in the search history. No plant data is changed. |

#### UC-03: Find plants for a region

| | |
|---|---|
| **Actor** | Gardener / Nursery user |
| **Precondition** | Regions and plant-region records are stored. |
| **Main flow** | 1. The user selects a region of Pakistan. <br>2. The user optionally adds a condition, such as low water need. <br>3. The system finds plants recorded as suitable for that region and matching the condition. <br>4. The system shows the plants with their suitability notes and verification status. |
| **Alternate flow** | A1. No plant is recorded for the region: the system shows an empty result. <br>A2. A plant has no water information: it is not shown as a low-water plant, and is listed as unknown if the user asks for it. |
| **Postcondition** | No data is changed. |

#### UC-04: Submit a plant with a source

| | |
|---|---|
| **Actor** | Contributor |
| **Precondition** | The contributor is logged in with the contributor role. |
| **Main flow** | 1. The contributor enters the scientific name, the classification, heights and other available information. <br>2. The contributor adds at least one source. <br>3. The system checks the values (heights, pH, care frequency, unique scientific name). <br>4. The system saves the plant with status UNVERIFIED and the contributor as the person who added it. |
| **Alternate flow** | A1. The scientific name already exists: the system refuses the plant. <br>A2. A value is invalid (for example minimum height above maximum): the system refuses it with a message. <br>A3. Some information is not available: it is saved as unknown and not guessed. |
| **Postcondition** | A new UNVERIFIED plant exists and is waiting for a verifier. |

#### UC-05: Verify or reject a plant

| | |
|---|---|
| **Actor** | Verifier or Administrator |
| **Precondition** | An UNVERIFIED plant exists. The actor has the verifier or administrator role. |
| **Main flow** | 1. The verifier opens a plant that is waiting for verification. <br>2. The verifier compares the plant with its sources. <br>3. The verifier chooses VERIFIED or REJECTED and writes a note. <br>4. The system saves the verification with the verifier and the date. <br>5. The system updates the plant status. |
| **Alternate flow** | A1. The verifier is the same person who added the plant: the system refuses. <br>A2. The user does not have the verifier or administrator role: the system refuses. <br>A3. The sources are not enough: the verifier rejects the plant or leaves it UNVERIFIED with a note. |
| **Postcondition** | The plant is VERIFIED or REJECTED, and the verification record keeps who, when and why. |

---

## 9. Assumptions, Constraints and Risks

### 9.1 Assumptions
- Users can recognise simple visible features such as colour, size and leaf shape.
- Enough reliable data can be found for a limited set of plants and regions.
- Search quality depends on the quality and completeness of the stored data.
- The database is the main work. An application is optional.

### 9.2 Constraints
- Two team members, and a fixed phase schedule.
- PostgreSQL is the DBMS.
- The design, SQL and documents must be our own work and must be explained in the viva.
- All scripts must run on a clean database without manual fixes.

### 9.3 Risks and mitigation (top 5)

| # | Risk | Mitigation |
|---|---|---|
| 1 | Data for Pakistan is hard to find or the sources do not allow reuse. | Check sources early. Keep the plant set small. Mark generated data clearly. |
| 2 | Data for growing needs and toxicity is missing for some plants. | Store unknown values. Do not invent data. Use only plants with enough information. |
| 3 | The scope becomes too big for two people. | Keep to the agreed scope. Skip bonus features unless the main work is finished. |
| 4 | Documents, ERD, schema and SQL become inconsistent. | Use one shared terminology list. Review each other's work before every commit. |
| 5 | One member cannot explain the other's work in the viva. | Each member reviews and explains all parts. Roles rotate. Commit history is kept for both. |

---

## 10. Traceability Matrix

This matrix links each requirement to the planned entity (table). **The "Test / Query" column will be filled in Phases 7 and 9.** Entities are **[PROPOSED]** until Phase 3.

| Requirement | Planned entity / table | Business rule | Query / Test |
|---|---|---|---|
| FR-01 to FR-07 | Plant, Trait, Plant_Trait, Growing_Requirement | | Phase 7 (search query), Phase 9 |
| FR-08, FR-09 | Plant, Common_Name | BR-04 | Phase 7, Phase 9 |
| FR-10, FR-11 | Taxon, Plant | BR-06, BR-07 | Phase 7 (recursive query), Phase 9 |
| FR-12 | Plant | BR-01 | Phase 9 |
| FR-13 | Growing_Requirement | BR-10 | Phase 9 |
| FR-14 | Care_Task | BR-08 | Phase 7, Phase 9 |
| FR-15, FR-16 | Toxicity | BR-09, BR-12 | Phase 7, Phase 9 |
| FR-17 | Conservation_Status | | Phase 7 |
| FR-18 to FR-21 | Region, Plant_Region | | Phase 7, Phase 9 |
| FR-22 | Plant_Source | | Phase 7 |
| FR-23 | Plant, App_User | BR-13 | Phase 9 |
| FR-24 to FR-27 | Plant_Verification, Plant, App_User, Role | BR-02, BR-03, BR-11 | Phase 8 (trigger), Phase 9 |
| FR-28, FR-29 | App_User, Role | | Phase 8 (roles), Phase 9 |
| FR-30 to FR-32 | Search_Log, Search_Log_Trait | BR-05 | Phase 8 (permissions / trigger), Phase 9 |
| FR-33, FR-34 | Plant, Growing_Requirement, Care_Task | BR-01, BR-04, BR-08, BR-10 | Phase 9 |
| FR-35 | Many tables | | Phase 7 (20+ queries) |
| FR-36 | Views | | Phase 7 |
| FR-37 | Views, Plant, Growing_Requirement, Care_Task | | Phase 7 |

---

## 11. Supporting Artifacts

### 11.1 Project plan (high level)

| Week | Phase | Main work |
|---|---|---|
| 1 | Phase 1 | Group and proposal |
| 2 | Phase 2 | This requirements document |
| 3 | Phase 3 | Entities, attributes and relationships |
| 4 | Phase 4 | ERD |
| 5 | Phase 5 | Relational schema and normalization |
| 6 | Phase 6 | DDL and sample data |
| 7 | Phase 7 | Queries, views, indexes |
| 8 | Phase 8 | Functions, triggers, transactions, security |
| 9 | Phase 9 | Testing (and optional application) |
| 10 | Phase 10 | Final report, demo, viva |

Each member will take a main role, and roles will rotate in at least one phase. Detailed weekly tasks will be tracked on the team's task board **[OPEN]**.

### 11.2 Version control
All documents and scripts are kept in the shared GitHub repository, in folders named Phase-01, Phase-02 and so on. Both members commit their own work with clear commit messages.

### 11.3 Change log

| Date | Change | Reason |
|---|---|---|
| 29-Nov-2026 | Project scope fixed to Pakistan | Local focus makes the project more specific and the data requirements clearer |
| 29-Nov-2026 | Old repository name dropped | It belonged to the rejected Lost and Found idea |
| 29-Nov-2026 | Checking statuses named VERIFIED, UNVERIFIED, REJECTED **[PROPOSED]** | Keep one set of terms in all phases |

### 11.4 Open decisions

1. How Pakistan is divided into regions (provinces, climate zones, or both).
2. Native plants only, or native and introduced plants grown in Pakistan.
3. Which visible traits are supported.
4. Which source provides which data, and how many real plants we can collect.
5. The exact meaning of "suitable" for a region.
6. The matching score formula and how unknown values are treated.
7. Whether a plant can have several verification attempts, and whether verification covers a whole plant record **[PROPOSED: whole plant record]**.
8. Which conservation system and source to use.
9. Exact roles and permissions.
10. Whether a basic application is built.
11. Who we interview for requirements.
