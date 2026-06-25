# Relational Database - Number Guessing Game

An interactive, database-driven command-line guessing game built using **Bash** and **PostgreSQL**. This application serves as the final capstone project to earn the **freeCodeCamp Relational Database Certification**.

## 🚀 Project Overview

The script tracks user play histories across multiple sessions. When a user logs in with their username:
- **New Users:** Are greeted warmly and automatically provisioned a unique user profile in the database.
- **Returning Users:** The script queries historical game data to calculate and display their total games played along with their personal best score (fewest number of guesses).
- **Gameplay:** The system generates a random secret number between `1` and `1000`. The user receives dynamic lower/higher hints. Bad or non-integer inputs are instantly caught via custom Regex validation without penalizing the player's score count. 

Once guessed successfully, the engine records the performance stats directly to the relational database tables before safely exiting the process.

## 🛠️ Tech Stack & Concepts Used

- **Shell Scripting:** Bash (`#!/bin/bash`)
- **Database Management System:** PostgreSQL 
- **Data Querying & Manipulation:** Advanced SQL (`INSERT`, `SELECT`, Aggregation using `COUNT()` & `MIN()`, filtering via `WHERE` clauses)
- **Data Validation:** POSIX Regular Expressions (`^[0-9]+$`)
- **Version Control:** Git

## 🗄️ Database Architecture

The application relies on a two-table relational structure with a `1:M` (One-to-Many) relationship linked through a strict Foreign Key constraint.

### `users` Table

| Column | Type | Constraints |
| :--- | :--- | :--- |
| `user_id` | `SERIAL` | `PRIMARY KEY` |
| `username` | `VARCHAR(22)` | `UNIQUE`, `NOT NULL` |

### `games` Table

| Column | Type | Constraints |
| :--- | :--- | :--- |
| `game_id` | `SERIAL` | `PRIMARY KEY` |
| `no_trials` | `INT` | `NOT NULL` |
| `user_id` | `INT` | `FOREIGN KEY REFERENCES users(user_id)` |

---

## ⚙️ Local Setup Instructions

Follow these instructions to clone, run, and experiment with the database profile locally:

### 1. Prerequisites
Ensure you have **PostgreSQL** and a **Linux/Unix-like shell tool environment** installed on your system.

### 2. Initialize the Database
Log in to your local PostgreSQL terminal interface and instantiate the required schema layout:

```sql
-- Create the project database
CREATE DATABASE number_guess;

-- Connect to the database
\c number_guess;

-- Create the users dimension table
CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(22) UNIQUE NOT NULL
);

-- Create the games fact log table
CREATE TABLE games (
  game_id SERIAL PRIMARY KEY,
  no_trials INT NOT NULL,
  user_id INT REFERENCES users(user_id)
);
```

### 3. Clone and Configure the Application Script
Download your repository tracking file locally and apply file execution rights permissions:

```bash
# Set file execution permissions
chmod +x number_guess.sh

# Run the project
./number_guess.sh
```

*(Note: If you run this outside of the freeCodeCamp virtual environment environment, remember to edit the top configuration string line variable `PSQL="..."` to use your local PostgreSQL server database credentials).*

## 📝 Example Output Demonstration

```text
Enter your username:
CodeCamper
Welcome back, CodeCamper! You have played 5 games, and your best game took 7 guesses.
Guess the secret number between 1 and 1000:
500
It's lower than that, guess again:
250
It's higher than that, guess again:
abc
That is not an integer, guess again:
375
You guessed it in 3 tries. The secret number was 375. Nice job!
```
