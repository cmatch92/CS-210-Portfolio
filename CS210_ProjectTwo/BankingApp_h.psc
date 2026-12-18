FILENAME: BankingApp_h.psc
DATE: December 10, 2026
NAME: Christopher Matchett
DESCRIPTION: Defines the BankingApp class interface, private investment data, and method contracts in BankingApp.h.

MODULE BankingApp.h
    // Keep investment data private so callers use the class methods.
    DEFINE CLASS BankingApp
        PRIVATE ATTRIBUTE m_initialInvestment AS decimal
        PRIVATE ATTRIBUTE m_monthlyDeposit AS decimal
        PRIVATE ATTRIBUTE m_annualInterestRate AS decimal
        PRIVATE ATTRIBUTE m_numberOfYears AS whole number
        // The class constant represents the twelve months in a year.
        PRIVATE ATTRIBUTE MONTHS_PER_YEAR SET TO twelve

        PUBLIC CONSTRUCTOR BankingApp
        END CONSTRUCTOR

        PUBLIC METHOD run RETURNS nothing

        PRIVATE CLASS FUNCTION readPositiveAmount
            PASS IN: t_prompt
            RETURNS decimal
        END FUNCTION

        PRIVATE CLASS FUNCTION readPositiveYears
            PASS IN: t_prompt
            RETURNS whole number
        END FUNCTION

        PRIVATE CLASS METHOD waitForContinue
            RETURNS nothing
        END METHOD

        PRIVATE METHOD displayInputValues
            RETURNS nothing
        END METHOD

        PRIVATE METHOD displayReportHeader
            PASS IN: t_title
            RETURNS nothing
        END METHOD

        PRIVATE METHOD printDetails
            PASS IN: t_year, t_yearEndBalance, t_interestEarned
            RETURNS nothing
        END METHOD

        PRIVATE METHOD calculateBalanceWithoutMonthlyDeposit
            PASS IN: t_initialInvestment, t_interestRate, t_numberOfYears
            RETURNS decimal
        END METHOD

        PRIVATE METHOD balanceWithMonthlyDeposit
            PASS IN: t_initialInvestment, t_monthlyDeposit, t_interestRate, t_numberOfYears
            RETURNS decimal
        END METHOD
    END CLASS
END MODULE
