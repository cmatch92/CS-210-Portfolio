/*
 * Author: Christopher Matchett
 * Class: CS-210-11678-M01 Programming Languages 2026
 * Assignment: Project Two - Airgead Banking
 * Date: December 10, 2026
 * Description: Calculates investment balances and interest using monthly compounding,
 *              with and without monthly deposits.
 *
 * AI assistance: GitHub Copilot helped develop and refine this program.
 * I reviewed, built, and tested the final code in Visual Studio.
 *
 * APA reference:
 * GitHub. (2026, December 10). GitHub Copilot [Large language model].
 * https://github.com/features/copilot
 */

#include "BankingApp.h"

#include <cmath>
#include <iomanip>
#include <iostream>
#include <limits>
#include <sstream>
#include <stdexcept>
#include <string>

BankingApp::BankingApp()
    : m_initialInvestment(0.0),
      m_monthlyDeposit(0.0),
      m_annualInterestRate(0.0),
      m_numberOfYears(0) {
}

// Ask again after invalid input so only valid amounts are used in the calculations.
double BankingApp::readPositiveAmount(const std::string& t_prompt) {
    std::string input;

    while (true) {
        std::cout << t_prompt;
        if (!std::getline(std::cin, input)) {
            throw std::runtime_error("Input ended before all values were entered.");
        }

        try {
            std::size_t charactersRead = 0;
            const double value = std::stod(input, &charactersRead);
            const std::size_t extraCharacters =
                input.find_first_not_of(" \t\r\n", charactersRead);

            // Reject extra text after the number so entries like 5abc are not accepted.
            if (extraCharacters != std::string::npos ||
                !std::isfinite(value) || value <= 0.0) {
                throw std::invalid_argument("Enter a positive finite number.");
            }

            return value;
        } catch (const std::invalid_argument&) {
            std::cout << "Invalid input. Enter a number greater than zero.\n";
        } catch (const std::out_of_range&) {
            std::cout << "That value is outside the supported range. Try again.\n";
        }
    }
}

// Read the number of years as a whole number that fits in an int.
int BankingApp::readPositiveYears(const std::string& t_prompt) {
    std::string input;

    while (true) {
        std::cout << t_prompt;
        if (!std::getline(std::cin, input)) {
            throw std::runtime_error("Input ended before all values were entered.");
        }

        try {
            std::size_t charactersRead = 0;
            const long value = std::stol(input, &charactersRead);
            const std::size_t extraCharacters =
                input.find_first_not_of(" \t\r\n", charactersRead);

            // Reject extra text after the number so entries like 5abc are not accepted.
            if (extraCharacters != std::string::npos || value <= 0 ||
                value > std::numeric_limits<int>::max()) {
                throw std::invalid_argument(
                    "Enter a positive whole number of years.");
            }

            return static_cast<int>(value);
        } catch (const std::invalid_argument&) {
            std::cout << "Invalid input. Enter a positive whole number of years.\n";
        } catch (const std::out_of_range&) {
            std::cout << "That number of years is outside the supported range. Try again.\n";
        }
    }
}

void BankingApp::waitForContinue() {
    std::string continueInput;
    std::cout << "Press Enter to continue...";
    if (!std::getline(std::cin, continueInput)) {
        throw std::runtime_error("Input ended before the reports could be displayed.");
    }
}

// Show the entered values so the user can check them before viewing the reports.
void BankingApp::displayInputValues() const {
    std::cout << "\nInvestment Details\n"
              << "------------------\n"
              << std::left << std::setw(30) << "Initial Investment Amount:"
              << "$ " << std::fixed << std::setprecision(2)
              << m_initialInvestment << '\n'
              << std::left << std::setw(30) << "Monthly Deposit:"
              << "$ " << m_monthlyDeposit << '\n'
              << std::left << std::setw(30) << "Annual Interest:"
              << m_annualInterestRate << "%\n"
              << std::left << std::setw(30) << "Number of Years:"
              << m_numberOfYears << "\n\n";
}

// Use the same column headings for both reports so the results are easy to compare.
void BankingApp::displayReportHeader(const std::string& t_title) const {
    std::cout << '\n' << t_title << '\n'
              << std::string(64, '=') << '\n'
              << std::left << std::setw(10) << "Year"
              << std::setw(24) << "Year End Balance"
              << std::setw(30) << "Year End Earned Interest" << '\n'
              << std::string(64, '-') << '\n';
}

// Format each dollar amount separately so both display two decimal places.
void BankingApp::printDetails(int t_year, double t_yearEndBalance,
                              double t_interestEarned) const {
    std::ostringstream balanceOutput;
    std::ostringstream interestOutput;
    balanceOutput << "$ " << std::fixed << std::setprecision(2)
                  << t_yearEndBalance;
    interestOutput << "$ " << std::fixed << std::setprecision(2)
                   << t_interestEarned;

    std::cout << std::right << std::setw(10) << t_year
              << std::setw(24) << balanceOutput.str()
              << std::setw(30) << interestOutput.str() << '\n';
}

// Calculate monthly compound interest without adding monthly deposits.
double BankingApp::calculateBalanceWithoutMonthlyDeposit(
    double t_initialInvestment, double t_interestRate,
    int t_numberOfYears) const {
    double balance = t_initialInvestment;
    double interestEarnedThisYear = 0.0;
    double monthlyInterest = 0.0;
    // Divide the annual rate by 100 and 12 to get the monthly decimal rate.
    const double monthlyInterestRate =
        t_interestRate / 100.0 / static_cast<double>(MONTHS_PER_YEAR);
    int year = 0;
    int month = 0;

    for (year = 1; year <= t_numberOfYears; ++year) {
        // Start a new yearly interest total, but keep the balance from the prior year.
        interestEarnedThisYear = 0.0;

        for (month = 1; month <= MONTHS_PER_YEAR; ++month) {
            // Add each month's interest to the balance before calculating the next month.
            monthlyInterest = balance * monthlyInterestRate;
            balance += monthlyInterest;
            interestEarnedThisYear += monthlyInterest;
        }

        printDetails(year, balance, interestEarnedThisYear);
    }

    return balance;
}

// Calculate the balance and yearly interest when deposits are added each month.
double BankingApp::balanceWithMonthlyDeposit(
    double t_initialInvestment, double t_monthlyDeposit,
    double t_interestRate, int t_numberOfYears) const {
    double balance = t_initialInvestment;
    double total = 0.0;
    double interestEarnedThisYear = 0.0;
    double monthlyInterest = 0.0;
    // Divide the annual rate by 100 and 12 to get the monthly decimal rate.
    const double monthlyInterestRate =
        t_interestRate / 100.0 / static_cast<double>(MONTHS_PER_YEAR);
    int year = 0;
    int month = 0;

    for (year = 1; year <= t_numberOfYears; ++year) {
        // Start a new yearly interest total, but keep the balance from the prior year.
        interestEarnedThisYear = 0.0;

        for (month = 1; month <= MONTHS_PER_YEAR; ++month) {
            // Add the deposit first so it earns interest during this month.
            total = balance + t_monthlyDeposit;
            monthlyInterest = total * monthlyInterestRate;
            balance = total + monthlyInterest;
            interestEarnedThisYear += monthlyInterest;
        }

        printDetails(year, balance, interestEarnedThisYear);
    }

    return balance;
}

// Get the user's investment details, then show both balance reports.
void BankingApp::run() {
    std::cout << "========================================\n"
              << "          Airgead Banking App           \n"
              << "========================================\n\n";

    m_initialInvestment = readPositiveAmount("Initial Investment Amount: $");
    m_monthlyDeposit = readPositiveAmount("Monthly Deposit Amount: $");
    m_annualInterestRate = readPositiveAmount("Annual Interest Rate (%): ");
    m_numberOfYears = readPositiveYears("Number of Years: ");

    displayInputValues();
    waitForContinue();

    displayReportHeader("Balance and Interest Without Additional Monthly Deposits");
    calculateBalanceWithoutMonthlyDeposit(
        m_initialInvestment, m_annualInterestRate, m_numberOfYears);

    displayReportHeader("Balance and Interest With Additional Monthly Deposits");
    balanceWithMonthlyDeposit(m_initialInvestment, m_monthlyDeposit,
                              m_annualInterestRate, m_numberOfYears);

    std::cout << '\n' << "Reports complete. Thank you for using Airgead Banking.\n";
}
