# SwiftUIBackNav

A demonstration project showcasing hybrid navigation between UIKit and SwiftUI with custom back navigation functionality.

## Overview

This project demonstrates how to implement a navigation system that combines UIKit's `UINavigationController` with SwiftUI views, providing seamless navigation and the ability to pop to specific screens in the navigation stack.

## Features

- **Hybrid Navigation**: Combines UIKit navigation controller with SwiftUI views
- **Custom Pop Navigation**: Pop to any specific screen in the navigation stack
- **Consistent Back Button**: All screens show "Back" as the back button text
- **Environment Object Integration**: Proper propagation of navigation helper across SwiftUI views
- **iOS 15+ Compatible**: Uses iOS 15 compatible navigation patterns

## Architecture

### Key Components

1. **ViewController**: UIKit entry point that hosts SwiftUI views
2. **NavigationHelper**: ObservableObject that manages navigation operations
3. **Screen Views**: SwiftUI views (Screen1-Screen5) demonstrating the navigation flow
4. **SuccessView**: Additional SwiftUI view for success scenarios

### Navigation Flow

```
ViewController → Screen1View → Screen2View → Screen3View → Screen4View → Screen5View
```

Screen5View provides buttons to pop back to any previous screen in the stack.

## Implementation Details

### NavigationHelper Class

The `NavigationHelper` class serves as a bridge between UIKit and SwiftUI:

```swift
class NavigationHelper: ObservableObject {
    weak var navigationController: UINavigationController?
    
    func popToScreen(_ targetScreen: Int) {
        // Pop to specific screen in navigation stack
    }
    
    func popToRoot() {
        // Pop to root view controller
    }
}
```

### Environment Object Pattern

The navigation helper is passed as an environment object to ensure all SwiftUI views have access to navigation functionality:

```swift
let swiftUIView = Screen1View()
    .environmentObject(navigationHelper)
```

### Back Button Consistency

All screens use empty navigation titles to ensure consistent "Back" button text:

```swift
.navigationTitle("")
.navigationBarTitleDisplayMode(.inline)
```

## Getting Started

### Prerequisites

- iOS 15.0+
- Xcode 13.0+
- Swift 5.5+

### Installation

1. Clone the repository:
```bash
git clone https://github.com/Philosopher-G33k/SwiftUIBackNav.git
```

2. Open `SwiftUIBackNav.xcodeproj` in Xcode

3. Build and run the project

### Usage

1. Launch the app
2. Tap "Open SwiftUI View" to enter the SwiftUI navigation flow
3. Navigate through screens using "Go to Next Screen" buttons
4. On Screen5, use the pop buttons to jump back to any previous screen

## Project Structure

```
SwiftUIBackNav/
├── SwiftUIBackNav/
│   ├── AppDelegate.swift
│   ├── ViewController.swift          # UIKit entry point
│   ├── NavigationHelper.swift        # Navigation management
│   ├── Screen1View.swift            # First SwiftUI screen
│   ├── Screen2View.swift            # Second SwiftUI screen
│   ├── Screen3View.swift            # Third SwiftUI screen
│   ├── Screen4View.swift            # Fourth SwiftUI screen
│   ├── Screen5View.swift            # Final screen with pop buttons
│   ├── SuccessView.swift            # Success scenario view
│   └── Assets.xcassets/
├── SwiftUIBackNav.xcodeproj/
├── .gitignore
└── README.md
```

## Key Learning Points

- **Hybrid Navigation**: How to integrate UIKit navigation with SwiftUI
- **Environment Objects**: Proper usage of `@EnvironmentObject` for cross-view communication
- **Navigation Stack Management**: Programmatic navigation control in mixed UI frameworks
- **iOS Compatibility**: Implementing navigation patterns compatible with iOS 15+

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is available under the MIT License. See the LICENSE file for more info.

## Author

**Ishan Malviya** - [Philosopher-G33k](https://github.com/Philosopher-G33k)

## Acknowledgments

- SwiftUI navigation patterns
- UIKit and SwiftUI integration best practices
- iOS development community resources
