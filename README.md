## Overview
This project implements a **Labs Scheduling System** using **Prolog**.
The system assigns weekly laboratory sessions of a course to available Teaching Assistants (TAs)
while satisfying a set of logical and resource constraints.

The project was developed as part of the **Concepts of Programming Languages** course and focuses
on declarative problem solving using **logic programming**, backtracking, and constraint satisfaction.

## Problem Description
Given:
- A weekly description of lab slots
- A list of TAs with predefined weekly teaching loads
- A maximum number of labs a TA can teach per day

The system generates a valid weekly schedule such that:
- Each lab slot is assigned exactly one TA
- No TA exceeds their total weekly teaching load
- No TA exceeds the maximum allowed labs per day

## Key Concepts Used
- Logic programming
- Backtracking and search
- Unification
- Constraint satisfaction
- Declarative problem modeling in Prolog

## Core Predicates

### week_schedule/4
```
week_schedule(WeekSlots, TAs, DayMax, WeekSched)
```
Generates a full weekly schedule from Saturday to Thursday.

- `WeekSlots`: list of 6 lists, each describing the number of parallel labs per slot per day
- `TAs`: list of `ta(Name, Load)` structures
- `DayMax`: maximum labs per TA per day
- `WeekSched`: resulting weekly schedule

### day_schedule/4
```
day_schedule(DaySlots, TAs, RemTAs, Assignment)
```
Assigns TAs to a single day while updating remaining weekly loads.

### max_slots_per_day/2
```
max_slots_per_day(DaySched, Max)
```
Ensures no TA exceeds the maximum number of labs per day.

### slot_assignment/4
```
slot_assignment(LabsNum, TAs, RemTAs, Assignment)
```
Assigns TAs to a single time slot based on the number of parallel labs.

### ta_slot_assignment/3
```
ta_slot_assignment(TAs, RemTAs, Name)
```
Updates the remaining teaching load of a TA after assignment.

## Example Usage

```prolog
?- week_schedule(WeekSlots, TAs, DayMax, WeekSched).
```

Returns a valid weekly assignment of TAs to lab slots that satisfies all constraints.

## Constraints Enforced
- Each lab slot is fully assigned
- Weekly TA load limits are respected
- Daily TA assignment limits are respected
- Assignments are derived purely through logical inference

## How to Run

1. Install a Prolog interpreter (e.g., SWI-Prolog)
2. Load the project file:
```prolog
?- [Team98].
```
3. Run queries directly using the provided predicates

## Academic Context
Developed for:
Concepts of Programming Languages – Spring 2022  
German University in Cairo  
Department of Computer Science

## Notes
- No use of `assert` or `retract`
- The solution relies entirely on pure logical inference
- Helper predicates are allowed and used where necessary

