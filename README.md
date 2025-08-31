# savedataaapp

This is a simple Flutter application that demonstrates how to build a user settings page and persist the data locally.

The application UI (main.dart) consists of a form with various input widgets:

A TextField for the username.

RadioListTile widgets for gender selection.

CheckboxListTile widgets for selecting multiple programming languages.

A SwitchListTile for employment status.

The data structure is defined in models.dart, which includes a Settings class and enums for Gender and Language.

Data persistence is handled by the PreferencesService class in preferences.dart. It uses the shared_preferences package to save the user's selections to the device's local storage and retrieve them when the app restarts, automatically populating the form with the saved values.







for readme file in repo



Show thinking
Of course, here is a README file for your repository.

Flutter Save Data App 💾
A simple Flutter application that demonstrates how to create a user settings form and persist the data locally on a device using the shared_preferences package.

📝 Description
This project showcases a common mobile app feature: a settings or preferences page. Users can input various types of data which are then saved. When the app is closed and reopened, their previously saved preferences are loaded and displayed.

✨ Features
Text Input: Captures the user's name using a TextField.

Single-Choice Selection: Uses RadioListTile for selecting a gender (Male, Female, Other).

Multiple-Choice Selection: Implements CheckboxListTile to allow users to select multiple programming languages.

Boolean/Toggle: A SwitchListTile is used to capture employment status.

Data Persistence: All user settings are saved locally using the shared_preferences package.

State Restoration: Automatically loads saved preferences when the app starts.

🏗️ Project Structure
The project is organized into three main files for clarity and separation of concerns:

main.dart: Contains the main application UI and state management for the settings form.

models.dart: Defines the data models for the application, including the Settings class and enums for Gender and Language.

preferences.dart: A service class that handles all the logic for saving (saveSettings) and retrieving (getSettings) data from SharedPreferences.

🛠️ How It Works
UI & State: The _MyAppState in main.dart manages the state of the form's input fields.

Data Modeling: When the user presses the "save data" button, the current state of the UI controls is collected into a Settings object.

Saving Data: This Settings object is passed to the PreferencesService, which converts its properties into primitive types and saves them to the device's local storage using shared_preferences.

Loading Data: When the app starts, the initState method calls a _loadSettings function. This function uses the PreferencesService to retrieve the saved data, updates the app's state, and populates the UI with the user's last saved preferences.