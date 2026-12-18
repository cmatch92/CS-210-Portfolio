#include "BankingApp.h"

#include <exception>
#include <iostream>

// Start the banking app and show an error message if an unexpected problem occurs.
int main() {
    try {
        BankingApp bankingApp;
        bankingApp.run();
    } catch (const std::exception& t_exception) {
        std::cerr << "The application could not continue: "
                  << t_exception.what() << '\n';
        return 1;
    }

    return 0;
}
