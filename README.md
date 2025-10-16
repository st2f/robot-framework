# Robot Framework Mini Project

This repository contains a small **Robot Framework project** demonstrating both **UI and API testing** using Docker.

## Project Structure

```
tests/
├── api/
│   └── reqres_users.robot       # API test using RequestsLibrary
├── ui/
│   └── saucedemo_login.robot    # UI test using Playwright (Browser library)
├── resources/
│   └── variables.robot          # Shared variables for tests
```

## Features

* **UI Test**: Automates login and adding items to cart on [Sauce Demo](https://www.saucedemo.com) using Playwright.
* **API Test**: Retrieves a list of users from [Reqres](https://reqres.in) using RequestsLibrary.
* **Docker Ready**: Tests can be run in a Docker container without installing dependencies locally.
* **Headless Browser**: UI tests run in headless mode for CI/CD compatibility.

## How to Run

Make sure you have **Docker** installed, then run:

```bash
# Individual tests
docker run --rm -v $(pwd)/tests:/tests robot-browser api/reqres_users.robot
docker run --rm -v $(pwd)/tests:/tests robot-browser ui/saucedemo_login.robot
# All tests
docker run --rm -v $(pwd)/tests:/tests robot-browser /tests
```

## Reporting

<img width="1111" height="893" alt="rf-report" src="https://github.com/user-attachments/assets/b3578b7a-d23b-4460-b4e7-291280b013c4" />

<img width="1111" height="893" alt="rf-log" src="https://github.com/user-attachments/assets/0267e42b-fd43-4c77-b57a-5432a8f7a504" />




