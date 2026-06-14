# \# Library Application

# 

# \## Project Overview

# 

# This project involves building a simple, user-friendly mobile application that provides essential library information.

# 

# The app allows users to:

# 

# \- Register

# \- Log in

# \- View available books

# \- Open detailed information about each book

# 

# The system is designed with clear navigation flow and modular code structure, making it suitable for demonstrating practical skills in mobile app development.

# 

# \---

# 

# \# Project Requirements

# 

# The application should have \*\*4 main pages\*\*:

# 

# 1\. Registration Page

# 2\. Login Page

# 3\. Library Page

# 4\. Book Details Page

# 

# Each page should have a functional and aesthetically pleasing UI, with a clear structure and modular code.

# 

# \---

# 

# \# Technical Requirements

# 

# \## UI Design

# 

# The app should have a clean and intuitive UI with:

# 

# \- Consistent fonts

# \- Consistent colors

# \- Consistent button styling across all pages

# 

# \## Functionality

# 

# \- Each button and navigation link should work as intended.

# \- Navigation between pages should be seamless.

# 

# \## Modular Programming

# 

# \- Split the code into separate files (e.g., each page in its own Dart file).

# \- Create reusable widgets for components such as:

# &#x20; - TextFields

# &#x20; - Buttons

# &#x20; - Custom Widgets

# 

# Follow \*\*DRY (Don't Repeat Yourself)\*\* principles.

# 

# \## State Management

# 

# Use \*\*Provider\*\* for state management to:

# 

# \- Handle data flow across the app

# \- Maintain user authentication status

# \- Manage API responses

# \- Update the UI efficiently based on API data changes

# 

# \---

# 

# \# Page Structure and Functionalities

# 

# \## 1. Registration Page

# 

# \### AppBar

# 

# \- Title: \*\*"Sign Up"\*\*

# 

# \### Body

# 

# Four TextFields for user input:

# 

# \- Name

# \- Phone

# \- Email

# \- Password

# 

# \### Buttons

# 

# \#### Sign Up Button

# 

# \- Validates and registers the user using the provided API.

# \- If registration succeeds, navigate to the Login Page.

# 

# \#### TextButton (Login)

# 

# \- Redirects users to the Login Page if they already have an account.

# 

# \### API for Registration

# 

# The registration data must be sent to the API endpoint.

# 

# \#### Example JSON Request

# 

# ```json

# {

# &#x20; "name": "Admin",

# &#x20; "email": "Admin@gmail.com",

# &#x20; "password": "admin",

# &#x20; "phoneNumber": "201020000061"

# }

# ```

# 

# \---

# 

# \## 2. Login Page

# 

# \### AppBar

# 

# \- Title: \*\*"Login"\*\*

# 

# \### Body

# 

# Two TextFields for user input:

# 

# \- Email

# \- Password

# 

# \### Buttons

# 

# \#### Login Button

# 

# \- Validates and authenticates the user using the provided API.

# \- If login succeeds, navigate to the Books Page.

# 

# \#### TextButton (Register)

# 

# \- Redirects users to the Registration Page if they don't have an account.

# 

# \### API for Login

# 

# The login data must be sent to the API endpoint.

# 

# \#### Example JSON Request

# 

# ```json

# {

# &#x20; "email": "Admin@gmail.com",

# &#x20; "password": "admin"

# }

# ```

# 

# \---

# 

# \## 3. Books Page

# 

# \### AppBar

# 

# \- Title: \*\*"Book Store"\*\*

# 

# \### Body

# 

# Displays a `ListView` that loads all book data from the API.

# 

# Each book item displays:

# 

# \- Image

# \- Title

# \- Rating

# \- Price

# 

# \### Navigation

# 

# Each item is clickable.

# 

# When tapped:

# 

# \- Navigate to the Book Details Page.

# \- Display full information about the selected book.

# 

# \---

# 

# \## 4. Book Details Page

# 

# \### AppBar

# 

# \- Title: \*\*"Book Details"\*\*

# \- Includes a Back button to return to the Books Page.

# 

# \### Body

# 

# Displays detailed information for the selected book, including:

# 

# \- Image

# \- Title

# \- Rating

# \- Price

# \- Description

# \- Author Name

# 

# \---

# 

# \# First Element: Develop an Application Using Flutter Technology with API Integration

# 

# \## Evidence and Proof Requirements

# 

# \- Determine the application's inputs.

# \- Develop the application using Flutter UI capabilities and API integration.

# \- Design the application to achieve the required target, including:

# &#x20; - Navigation

# &#x20; - API data fetching

# &#x20; - Data display

# 

# \---

# 

# \# Student Performance Steps

# 

# | # | Student Performance Steps |

# |---|---------------------------|

# | 1 | Design Registration Screen |

# | 2 | Create TextFormField for Name with an icon |

# | 3 | Create TextFormField for Phone with an icon |

# | 4 | Create TextFormField for Email with an icon |

# | 5 | Create TextFormField for Password with an icon |

# | 6 | Name field cannot be empty (show validation message) |

# | 7 | Phone field cannot be empty (show validation message) |

# | 8 | Email field cannot be empty (show validation message) |

# | 9 | Password field cannot be empty (show validation message) |

# | 10 | Create a Register button that stores user information |

# | 11 | Create a Snackbar to display API response messages |

# | 12 | Navigate to Login Screen after successful registration |

# | 13 | Design Login Screen |

# | 14 | Create TextFormField for Email with an icon |

# | 15 | Create TextFormField for Password with an icon |

# | 16 | Email field cannot be empty (show validation message) |

# | 17 | Password field cannot be empty (show validation message) |

# | 18 | Create a Login button that authenticates the user |

# | 19 | Create a Snackbar to display API response messages |

# | 20 | Navigate to Home Screen after successful login |

# | 21 | Design the Home Page |

# | 22 | Fetch and display books data using the Books API |

# | 23 | Create a scrollable ListView without warnings |

# | 24 | Display image, title, rating, and price on each card |

# | 25 | Display the book name |

# | 26 | Display the book image |

# | 27 | Display the book rating |

# | 28 | Display the book price |

# | 29 | Make each list item clickable and navigate to Details Screen |

# | 30 | Display book details |

# | 31 | Display book title |

# | 32 | Display book price |

# | 33 | Display book description |

# | 34 | Display author name |

# | 35 | Implement modular programming principles and reusable widgets |

# | 36 | Utilize Provider for state management |

# 

# \---

# 

# \# Second Element: Verify That the Output of the Application Matches the Specifications

# 

# \## Evidence and Proof Requirements

# 

# 1\. Test each feature and screen.

# 2\. Verify API integration and data handling.

# 3\. Ensure UI behavior matches the requirements.

# 

# \---

# 

# \# Student Performance (Testing)

# 

# | # | Student Performance Steps |

# |---|---------------------------|

# | 37 | Provide a clear and accurate description of each test case |

# | 38 | Write detailed test steps describing execution |

# | 39 | Enter input data for the test case |

# | 40 | Record expected results |

# | 41 | Record actual results |

# | 42 | Determine the execution status of the test case |

# | 43 | Identify the test environment used |

# | 44 | Specify bug priority based on impact on functionality |

