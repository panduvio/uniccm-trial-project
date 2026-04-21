# Application Structure

This application uses Clean Architecture with three main layer, which are Domain, Data, and Presentation Layer. This separation helps developers to develop, maintain, and test easily. To be specific, the explanation per layer is described below:

## Domain Layer

Domain layer is the core of this architecture since it has the abstraction of the entities and usecases (bussiness logic), which are pure dart logic without any foreign packages. The idea was to make outer layers such as data and presentation layer depend on domain but not the other way. Beside entities and usecases, repositories store abstract usecases which later will be called by data layer.

## Data Layer

Data layer's main assignment is to apply CRUD method from datasources. Strict handling is important here due to external data protection. There's also model which represent the entity in domain layer, with additional configurations such as datatype transformation in order to import and export data from and to data sources. Moreover, there's also repository implementation which takes a role as a bridge between data layer and domain layer via repository abstraction.

## Presentation Layer

Presentation layer is all UI-related tasks, including state management. Both separation of Screens and Widgets are stored here. State management that is used in this application is BLoC, supporting Clean Architecture to code maintainable and testable code.

## Core Layer and Dependency Injection

However, additional layer such as Core layer is also important to handle routing logic, extensions, constants, and other general helpers which also simplify the code writing. In addition, Dependency injection in this application has the same role to shrunken the code and make it less-dependant for each class.

# Local Storage Solution

This application utilize Hive as local storage, as Hive requires less initial configuration than SQflite and secure the data better than sharedpreferences which fits optimally for this scale of application. The method to store also easy to code and read, using key-value concept.

# Authentication Mechanism

Authentication mechanism for this application has a standard mechanism. Register method has a logic that stores user data to hive and also checks whether the user is already exist or new. The keys are stored inside user entity which uses matching value concept to gain an access to the application on login method.
