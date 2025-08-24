# Object Detector App 

## What is this App All About

This is a simple SwiftUI app that uses a machine learning model to detect objects in images. Users can either select an image from their photo library or take a new photo with their camera. The app then uses the Vision framework along with the Resnet50 model to analyze the image and display the name of the detected object with the confidence level of the prediction.

- **Image-Based Object Detection**: The app analyzes an image provided by the user to identify the dominant object within it.
- **Core ML and Vision**: It leverages Apple's Vision framework to process images and run a Core ML model (Resnet50) for object classification.
- **Photo Library and Camera Support**: Users can choose an image from their photo library using `PhotosPicker` or take a new one using a `UIViewControllerRepresentable` wrapper for `UIImagePickerController`.
- **Real-Time Feedback**: The app displays the detection result, including the object's identifier and the confidence percentage, directly in the UI.
- **SwiftUI Implementation**: The entire user interface is built using SwiftUI, with a clear separation of concerns thanks to the MVVM (Model-View-ViewModel) architecture.

## What I have learned

- **Core ML and Vision Integration**: I learned how to load a Core ML model (`Resnet50`) into a SwiftUI app and use the Vision framework to create and perform image analysis requests.
- **Image Processing in Swift**: I gained experience in handling images in a SwiftUI application, including converting `UIImage` to `CIImage` for analysis by the Vision framework.
- **SwiftUI and MVVM**: I applied the MVVM pattern by creating a `ContentViewModel` to encapsulate the object detection logic and an `ImageLoaderViewModel` to handle image selection, keeping the `ContentView` clean and focused on the UI.
- **Using `PhotosPicker` and `UIViewControllerRepresentable`**: I learned how to use the modern `PhotosPicker` for selecting images from the photo library and how to wrap UIKit's `UIImagePickerController` with `UIViewControllerRepresentable` to provide camera functionality in a SwiftUI app.
- **State Management**: I used `@StateObject` and `@State` property wrappers to manage the app's state, including the selected image and the detection results, ensuring the UI updates automatically when the data changes.

## Note

- This app uses the built-in `Resnet50` Core ML model, which is available by default in Xcode, so no additional model files are needed to run the project.
- To use the camera functionality, you will need to run the app on a physical iOS device.

## Demo

![Demo](https://github.com/user-attachments/assets/e40dbd69-07a0-472e-ab0c-90535c9d1d81)
