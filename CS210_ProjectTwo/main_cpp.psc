FILENAME: main_cpp.psc
DATE: December 10, 2026
NAME: Christopher Matchett
DESCRIPTION: Starts the application, creates the BankingApp object, calls its run method, and reports unexpected errors in main.cpp.

MODULE main.cpp
    BEGIN
        // The driver creates the application and delegates work to its class.
        CREATE bankingApp AS CLASS BankingApp
        CALL bankingApp.run
    EXCEPTION
        WHEN standard exception t_exception
            DISPLAY an error message with t_exception description
            RETURN failure status
    END
    RETURN success status
END MODULE
