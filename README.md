# CS 210 Portfolio

## Project Two: Airgead Banking

[View the complete project](CS210_ProjectTwo/), including the C++ files, Visual Studio solution, and pseudocode.

### Project summary

For Project Two, I created an investment calculator for Airgead Banking. The program asks for an initial investment, monthly deposit, annual interest rate, and number of years. It then displays yearly balances and interest earned so a user can compare growth with and without monthly deposits.

### What I did well

I organized the program around a `BankingApp` class and separated the input, calculations, and report formatting into methods. I also added input validation so the program asks again when a user enters an invalid value.

### Where I could improve

I could separate the calculations from the report output and add automated tests for different interest rates, deposits, and invalid inputs. That would make the calculations easier to test and change. I could also add checks for extremely large inputs and calculation results to prevent numeric overflow from producing misleading reports.

### Challenges and resources

One challenge was figuring out when to add the monthly deposit in the interest calculation. I worked through the official requirements and used the formula that adds each deposit before calculating that month's interest. Visual Studio, GitHub Copilot, and the official requirements are resources I can continue to use when working through programming problems.

### Transferable skills

This project helped me practice using classes, breaking a problem into methods, validating user input, and translating requirements into code. These skills will be useful in other courses and projects where a program needs to accept data and produce understandable results.

### Maintainability and readability

I used descriptive names, comments, and separate header and implementation files to make the code easier to follow. The methods give each part of the program a specific responsibility, which should make future changes easier. The pseudocode also documents the design alongside the source files.
