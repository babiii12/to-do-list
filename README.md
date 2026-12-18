# To-Do List App

A 2-screen Flutter to-do app developed for Mobile Development. The app demonstrates different Flutter concepts such as themes, navigation, animations, and state management.

## Features
- Add to-dos with a required title and an optional description
- Edit to-dos using a bottom sheet (keeps the app at two screens)
- Mark to-dos as completed with an animated fade and strikethrough
- Counter showing how many to-dos are completed
- Swipe to delete a to-do, with an Undo option to restore it
- Details screen showing the full title and description
- Switch between light and dark themes
- Newest to-dos appear at the top

## Tech
- Flutter
- go_router for navigation (`/` and `/details/:id`)
- Riverpod for state management (one `Notifier` for the to-do list and one for the theme mode)

## Architecture
The app uses Riverpod to manage its state outside the screens. The screens read the current state using `ref.watch` and perform actions using `ref.read(...).notifier`.

The state is immutable, which means that whenever something changes, a new list is created instead of changing the existing one. This helps Riverpod detect changes and update the screen.

For the details screen, only the to-do's ID is passed through the route. The screen then uses that ID to find the full to-do from the provider.

## Project structure
- `lib/models`: Contains the Todo model
- `lib/providers`: Contains the providers for to-dos and theme
- `lib/router`: Contains the go_router setup
- `lib/screens`: Contains the home and details screens
- `lib/widgets`: Contains the add/edit bottom sheet
- `lib/theme`: Contains the light and dark ThemeData

## AI usage and justification

**AI used:** Claude (Anthropic). I used AI while working on this application, mainly when I came across difficult parts that I didn't fully understand. It helped me with things like Riverpod state management, navigation using go_router, animations, and the delete-with-undo feature. It also explained how these concepts work and gave me other related examples from different applications, which helped me understand them better.

**My contribution:** I worked on setting up the Flutter environment, creating the project files and folders, and developing the application. I wrote and worked on the source code, using AI explanations and examples as help when I got stuck or needed to understand something better. I also tested the different features, fixed errors, and reviewed the code to understand how the different parts work together.

**Justification:** Since I am still learning Flutter and mobile application development, I sometimes need help understanding new and difficult concepts. I used AI as a learning tool to make those concepts easier to understand and to get examples that I could learn from. It helped me with some of the harder parts, but I also took part in writing, modifying, and testing the code. My goal was not just to finish the assignment, but also to learn more about Flutter so that I can build similar applications on my own in the future.

## Possible extension
Right now, the to-do list resets when the app is restarted. In the future, `shared_preferences` could be used to save the to-do list as JSON and load it again when the app starts.

## Run
```bash
flutter pub get
flutter run -d chrome
```