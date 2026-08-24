# ATM Project

A simple Java console application that simulates an ATM system. The project is organized around an `ATM` controller class and an `Account` data model, with a command-line menu for account registration, login, deposits, withdrawals, transfers, password management, and account cancellation.

## Features

- Register a new account with username, gender, password, withdrawal limit, and generated card number.
- Log in with username and password.
- Deposit and withdraw money with balance and withdrawal-limit checks.
- Transfer money between accounts.
- Change account password.
- Delete an account from the in-memory account list.

## Project Structure

```text
src/
  Main.java              # Program entry point
  MainSrc/
    ATM.java             # Main ATM menu and business logic
    Account.java         # Account data class
```

The dependency direction is intentionally small and explicit:

```text
Main (entry point) -> ATM (application/controller) -> Account (domain model)
```

## Requirements

- JDK 21, as configured in the IntelliJ project files
- IntelliJ IDEA or any Java compiler/runtime

## How to Run

From the repository root:

```bash
make run
```

Use `make check` for a compilation-only verification. GitHub Actions runs the
same command for every push and pull request.

Or open the project in IntelliJ IDEA and run `src/Main.java`.

## Notes

This project stores account data in memory. Data is reset when the program exits, so it is best treated as a Java OOP and console-interaction practice project rather than a production banking system.

## License

This project is licensed under the [MIT License](LICENSE).
