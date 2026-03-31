# Robot Framework - ReqRes API Tests

Automated API tests for [ReqRes](https://reqres.in) Legacy endpoints using [Robot Framework](https://robotframework.org/) and [RequestsLibrary](https://marketsquare.github.io/robotframework-requests/).

## APIs Covered

| Method | Endpoint           | Description          |
|--------|--------------------|----------------------|
| POST   | `/api/users`       | Create user (legacy) |
| GET    | `/api/users/{id}`  | Get user by id       |
| PUT    | `/api/users/{id}`  | Update user (legacy) |

## Project Structure

```
robot-reqres/
├── resources/
│   ├── variables.robot   # Base URL, endpoints, test data, status codes
│   └── keywords.robot    # Reusable keywords for API calls and assertions
├── tests/
│   └── usersTest.robot   # Test cases for POST, GET, PUT
├── .gitignore
└── README.md
```

## Prerequisites

- Python 3.8+
- A free API key from [reqres.in](https://reqres.in)

## Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/robot-reqres.git
   cd robot-reqres
   ```

2. **Create a virtual environment and install dependencies**
   ```bash
   python -m venv .venv
   source .venv/bin/activate
   pip install robotframework robotframework-requests
   ```

3. **Set your API key**
   ```bash
   export REQRES_API_KEY=your_api_key_here
   ```

## Run Tests

```bash
robot tests/usersTest.robot
```

## Test Cases

| # | Test Case                              | API              | Validates                                      |
|---|----------------------------------------|------------------|-------------------------------------------------|
| 1 | Create User With Valid Data             | POST /api/users  | 201 status, name, job, id, createdAt             |
| 2 | Get User Data Should Have Required Fields | GET /api/users/{id} | 200 status, id, email, first_name, last_name, avatar |
| 3 | Get User With Invalid Id Should Return 404 | GET /api/users/{id} | 404 for non-existent user                     |
| 4 | Update User Should Reflect New Values   | PUT /api/users/{id} | 200 status, updated name and job               |

## Reports

After execution, Robot Framework generates reports in the project root:

- `report.html` — Summary report
- `log.html` — Detailed execution log
