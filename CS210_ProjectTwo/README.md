# CS 210 Project Two - Airgead Banking

This Visual Studio console application compares annual investment growth with and without monthly deposits. It includes the required pseudocode and uses monthly compounding, input validation, and two year-end reports.

## Files

- `BankingApp.h` declares the application class and its methods.
- `BankingApp.cpp` implements input validation, reports, and balance calculations.
- `main.cpp` creates the application and handles unexpected runtime errors.
- `BankingApp_h.psc`, `BankingApp_cpp.psc`, and `main_cpp.psc` are separate pseudocode design files matching each source file, as required by the course cheat sheet.
- `CS210ProjectTwo.sln` and `CS210ProjectTwo.vcxproj` are the Visual Studio solution and project.

## Build and run

1. Open `CS210ProjectTwo.sln` in Visual Studio 2026 (the project uses the v145 toolset installed on this PC).
2. Select the `CS210ProjectTwo` project as the startup project if prompted.
3. Build the solution, then run it without debugging.
4. Enter positive values for the initial investment, monthly deposit, annual interest rate, and number of years.
5. Press Enter when prompted to display both reports.

The monthly-deposit report follows the official functional requirements: each month's deposit is included in that month's interest calculation. Calculations retain full precision and monetary values are displayed to two decimal places.
