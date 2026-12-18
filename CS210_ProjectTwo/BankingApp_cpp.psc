FILENAME: BankingApp_cpp.psc
DATE: December 10, 2026
NAME: Christopher Matchett
DESCRIPTION: Specifies every constructor and method implemented in BankingApp.cpp, including validation, display, calculations, and error paths.

MODULE BankingApp.cpp
    CONSTRUCTOR BankingApp
        // Initialize stored values before the application runs.
        SET m_initialInvestment TO zero
        SET m_monthlyDeposit TO zero
        SET m_annualInterestRate TO zero
        SET m_numberOfYears TO zero
    END CONSTRUCTOR

    CLASS FUNCTION readPositiveAmount PASS IN: t_prompt RETURNS decimal
        DECLARE input AS text
        DECLARE charactersRead AS whole number
        DECLARE extraCharacters AS text position
        DECLARE value AS decimal
        WHILE amount input is invalid
            PROMPT t_prompt
            INPUT input
            IF input cannot be read THEN
                THROW RuntimeError because input ended unexpectedly
            ENDIF
            CONVERT input TO value
            RECORD number of characters converted IN charactersRead
            DETERMINE whether non-whitespace characters remain after charactersRead
            IF extraCharacters remain OR value is not finite OR value is zero or less THEN
                THROW InvalidArgument because a positive finite amount is required
            ENDIF
            RETURN value
            EXCEPTION
                WHEN InvalidArgument
                    DISPLAY an error explaining that the amount must be greater than zero
                WHEN OutOfRange
                    DISPLAY an error explaining that the amount is outside the supported range
            END
        ENDWHILE
    END FUNCTION

    CLASS FUNCTION readPositiveYears PASS IN: t_prompt RETURNS whole number
        DECLARE input AS text
        DECLARE charactersRead AS whole number
        DECLARE extraCharacters AS text position
        DECLARE value AS whole number
        WHILE year input is invalid
            PROMPT t_prompt
            INPUT input
            IF input cannot be read THEN
                THROW RuntimeError because input ended unexpectedly
            ENDIF
            CONVERT input TO value
            RECORD number of characters converted IN charactersRead
            DETERMINE whether non-whitespace characters remain after charactersRead
            IF extraCharacters remain OR value is not positive OR value exceeds the supported whole number range THEN
                THROW InvalidArgument because a positive whole number of years is required
            ENDIF
            RETURN value converted to the supported whole number type
            EXCEPTION
                WHEN InvalidArgument
                    DISPLAY an error explaining that years must be a positive whole number
                WHEN OutOfRange
                    DISPLAY an error explaining that the year value is outside the supported range
            END
        ENDWHILE
    END FUNCTION

    CLASS METHOD waitForContinue RETURNS nothing
        DECLARE continueInput AS text
        DISPLAY a prompt asking the user to press Enter
        INPUT continueInput
        IF input cannot be read THEN
            THROW RuntimeError because the reports cannot continue without input
        ENDIF
    END METHOD

    METHOD displayInputValues RETURNS nothing
        DISPLAY the Investment Details heading
        DISPLAY m_initialInvestment with a dollar sign and two decimal places
        DISPLAY m_monthlyDeposit with a dollar sign and two decimal places
        DISPLAY m_annualInterestRate with a percent sign
        DISPLAY m_numberOfYears
    END METHOD

    METHOD displayReportHeader PASS IN: t_title RETURNS nothing
        DISPLAY t_title
        DISPLAY a separator line
        DISPLAY the Year, Year End Balance, and Year End Earned Interest headings
        DISPLAY a column separator line
    END METHOD

    METHOD printDetails PASS IN: t_year, t_yearEndBalance, t_interestEarned RETURNS nothing
        DECLARE balanceOutput AS text
        DECLARE interestOutput AS text
        FORMAT t_yearEndBalance as dollars with two decimal places
        SET balanceOutput TO formatted t_yearEndBalance
        FORMAT t_interestEarned as dollars with two decimal places
        SET interestOutput TO formatted t_interestEarned
        DISPLAY t_year, balanceOutput, and interestOutput in aligned columns
    END METHOD

    METHOD calculateBalanceWithoutMonthlyDeposit
        PASS IN: t_initialInvestment, t_interestRate, t_numberOfYears
        RETURNS decimal
        DECLARE balance AS decimal INITIALIZED TO t_initialInvestment
        DECLARE interestEarnedThisYear AS decimal INITIALIZED TO zero
        DECLARE monthlyInterest AS decimal INITIALIZED TO zero
        DECLARE monthlyInterestRate AS decimal
        DECLARE year AS whole number INITIALIZED TO zero
        DECLARE month AS whole number INITIALIZED TO zero
        // Convert the annual percentage to a monthly decimal rate for monthly compounding.
        COMPUTE monthlyInterestRate AS t_interestRate divided by one hundred divided by MONTHS_PER_YEAR
        FOR each year from one through t_numberOfYears
            SET interestEarnedThisYear TO zero
            FOR each month from one through MONTHS_PER_YEAR
                CALCULATE monthlyInterest AS balance multiplied by monthlyInterestRate
                ADD monthlyInterest TO balance
                ADD monthlyInterest TO interestEarnedThisYear
            ENDFOR
            CALL printDetails PASS IN: year, balance, interestEarnedThisYear
        ENDFOR
        RETURN balance
    END METHOD

    METHOD balanceWithMonthlyDeposit
        PASS IN: t_initialInvestment, t_monthlyDeposit, t_interestRate, t_numberOfYears
        RETURNS decimal
        DECLARE balance AS decimal INITIALIZED TO t_initialInvestment
        DECLARE total AS decimal INITIALIZED TO zero
        DECLARE interestEarnedThisYear AS decimal INITIALIZED TO zero
        DECLARE monthlyInterest AS decimal INITIALIZED TO zero
        DECLARE monthlyInterestRate AS decimal
        DECLARE year AS whole number INITIALIZED TO zero
        DECLARE month AS whole number INITIALIZED TO zero
        // The official requirements include each month's deposit in that month's interest calculation.
        COMPUTE monthlyInterestRate AS t_interestRate divided by one hundred divided by MONTHS_PER_YEAR
        FOR each year from one through t_numberOfYears
            SET interestEarnedThisYear TO zero
            FOR each month from one through MONTHS_PER_YEAR
                CALCULATE total AS balance plus t_monthlyDeposit
                CALCULATE monthlyInterest AS total multiplied by monthlyInterestRate
                SET balance TO total plus monthlyInterest
                ADD monthlyInterest TO interestEarnedThisYear
            ENDFOR
            CALL printDetails PASS IN: year, balance, interestEarnedThisYear
        ENDFOR
        RETURN balance
    END METHOD

    METHOD run RETURNS nothing
        DISPLAY the Airgead Banking App title
        CALL readPositiveAmount PASS IN: initial investment prompt RETURNING m_initialInvestment
        CALL readPositiveAmount PASS IN: monthly deposit prompt RETURNING m_monthlyDeposit
        CALL readPositiveAmount PASS IN: annual interest prompt RETURNING m_annualInterestRate
        CALL readPositiveYears PASS IN: number of years prompt RETURNING m_numberOfYears
        CALL displayInputValues
        CALL waitForContinue
        CALL displayReportHeader PASS IN: without-deposit report title
        CALL calculateBalanceWithoutMonthlyDeposit PASS IN: m_initialInvestment, m_annualInterestRate, and m_numberOfYears
        CALL displayReportHeader PASS IN: with-deposit report title
        CALL balanceWithMonthlyDeposit PASS IN: m_initialInvestment, m_monthlyDeposit, m_annualInterestRate, and m_numberOfYears
        DISPLAY a completion message
    END METHOD
END MODULE
