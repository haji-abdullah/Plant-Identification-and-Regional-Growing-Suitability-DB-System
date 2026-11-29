# Phase 1: Group and Proposal

## Plant Identification and Regional Growing Suitability Database System

---

## 1. Group Information

| | |
|---|---|
| **Group name** | G-15 (team name: Queries Crew) |
| **Course** | Database Systems Semester Project |
| **DBMS** | PostgreSQL |
| **GitHub repository** | https://github.com/haji-abdullah/Plant-Identification-and-Regional-Growing-Suitability-DB-System |
| **Repository access** | Both members are contributors. The repository is shared with the TA. |

| Member | Roll number | Assigned role (Phase 1) |
|---|---|---|
| Subhan Zahoor | BCSF25M003 | Project Manager and Data Architect |
| Haji Abdullah | BCSF25M004 | Requirements Analyst and Database Developer |

Roles will rotate in at least one later phase. Both members will understand and be able to explain the whole system.

## 2. Project Title

Plant Identification and Regional Growing Suitability Database System

## 3. Problem Statement

Gardeners, home growers and nursery customers often find it hard to identify a plant from how it looks, and to know if it will grow in their area. The information about plant classification, appearance, sunlight, water, soil, care, safety and region is spread across many sources.

Our project is a PostgreSQL database that puts this information in one place. Users pick visible features such as flower colour, leaf type and plant size. The database counts how many features each plant matches and ranks the plants using SQL. It does not use AI or photo recognition. The database also keeps growing needs, care schedules, toxicity warnings and regional suitability for Pakistan. A separate checking process makes sure that records are verified by someone other than the person who added them.

## 4. Stakeholders (Who Will Use the System)

| Who | How they use the system |
|---|---|
| Home gardeners | Search for plants by features and check growing needs and safety |
| Nursery users | Look through plants by features and by region |
| Contributors | Add plant information with its source |
| Verifiers | Check records and mark them verified or rejected |
| Administrators | Manage users, roles and reference information |

## 5. Why the Project Is Important and Unique

**Why it is important**
- People can find out what a plant might be, and whether it suits their region of Pakistan, in one place.
- Toxicity warnings help keep pets and children safe.
- The checking process helps people trust the data.

**Why it is unique**
- It is not a simple plant catalogue that only stores names and descriptions.
- It combines feature-based search, a classification hierarchy, regional suitability, care schedules, toxicity and independent checking in one carefully designed relational database.
- Search is done with SQL ranking, not with AI.
- Important rules are enforced inside the database. For example, a contributor cannot verify their own record, and search history can only be added to.
- It is focused on Pakistan.

We do not claim that plant databases are a new idea. Our work is in how the data is designed and connected.

## 6. Three Sample Questions the Database Should Answer

1. Which plants best match the features "blue flower, small size, full sun"?
2. Which plants are suitable for a given region of Pakistan and need little water?
3. Which plant families have the most plants, and which plant records are still waiting to be verified?

## 7. Initial List of Entities (17)

1. App_User
2. Role
3. Taxon
4. Plant
5. Common_Name
6. Trait
7. Plant_Trait
8. Region
9. Plant_Region
10. Growing_Requirement
11. Care_Task
12. Toxicity
13. Conservation_Status
14. Plant_Source
15. Plant_Verification
16. Search_Log
17. Search_Log_Trait

This is the starting list. Attributes, keys and relationships will be reviewed in Phase 3.

It already includes the relationship types the TA asks for:
- **One-to-one:** Plant and Growing_Requirement
- **One-to-many with a dependent entity:** Plant and Care_Task
- **Many-to-many:** Plant and Trait (through Plant_Trait)
- **Self-referencing hierarchy:** Taxon and its parent Taxon

## 8. Optional AI-Built Application Track

We are **not** planning to use the AI application track for now. Our focus is the PostgreSQL database. We may build a basic application later only if time allows. If we do, we will follow the track rules, including keeping an AI Usage Log.

## 9. Supporting Document

A separate Project Requirements Document (PRD) explains in detail what the system will and will not do. It is stored in the repository together with this proposal.

## 10. Status

The project idea has been approved by the TA.
