#ifndef CS210_PROJECT_TWO_BANKINGAPP_H_
#define CS210_PROJECT_TWO_BANKINGAPP_H_

#include <string>

// This class stores the user's investment information and creates the reports.
class BankingApp {
public:
    BankingApp();
    void run(); // Runs the program's input and report steps.

private:
    // Interest is compounded 12 times during each year.
    static const int MONTHS_PER_YEAR = 12;

    // Keep these values inside the class and use member functions to work with them.
    double m_initialInvestment;
    double m_monthlyDeposit;
    double m_annualInterestRate;
    int m_numberOfYears;

    // Ask again until the user enters a valid positive amount.
    static double readPositiveAmount(const std::string& t_prompt);
    // Read a positive whole number that fits in an int.
    static int readPositiveYears(const std::string& t_prompt);
    static void waitForContinue();

    // These functions display the input values and yearly results.
    void displayInputValues() const;
    void displayReportHeader(const std::string& t_title) const;
    void printDetails(int t_year, double t_yearEndBalance,
                      double t_interestEarned) const;

    // Calculate balances and print the results for each year.
    double calculateBalanceWithoutMonthlyDeposit(
        double t_initialInvestment, double t_interestRate,
        int t_numberOfYears) const;
    double balanceWithMonthlyDeposit(
        double t_initialInvestment, double t_monthlyDeposit,
        double t_interestRate, int t_numberOfYears) const;
};

#endif // CS210_PROJECT_TWO_BANKINGAPP_H_
