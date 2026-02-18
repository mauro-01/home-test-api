# Pizza inventory API automation

This project contains an automated test suite for the Pizza inventory API using the Karate Framework and Java. 

## Pre-conditions
* Java JDK 25 installed.
* Maven installed.
* Local API: The server must be running at `http://localhost:3100` before executing tests.

## Project structure
The project follows the standard Maven directory structure:
* `src/test/java`: Contains the `TestRunner.java` with tests.
* `src/test/resources`: Contains 6 Gherkin (`.feature`) files.
* `pom.xml`: Project dependencies and build configuration.

## How to run the tests
### 1. Suite execution
* Run the following command in the root directory to execute all tests in the required sequence: `mvn clean test`

### 2. View report
* When execution ends Karate will generate an HTML report located in: `target/karate-reports/karate-summary.html`
