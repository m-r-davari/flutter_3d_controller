![Flutter 3D Controller banner](https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/flutter_3d_controller_banner_fc.png)

# <img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/flutter_3d_controller_icon_fc.png" alt="logo" width="36" height="36" align="texttop"> Flutter 3D Controller

The most complete Flutter package for rendering interactive 3D models in various formats (**GLB**, **GLTF**, **OBJ**, **FBX**), with the ability to control animations, textures, camera, and more.

# Why Flutter 3D Controller?

The ***Flutter 3D Controller*** package is the most comprehensive solution for rendering various 3D model formats in Flutter, offering extensive functionality to give users optimal control over 3D models.

Flutter 3D Controller offers **unmatched cross-platform support** by covering all five platforms: **Android, iOS, Web, macOS, and Windows**.

It leads in implementing new features, while **some other packages have just copied Flutter 3D Controller's features and code** without proper credit or adherence to licensing.

Notably, when testing **other available packages**, Users may experience **gesture malfunctions** on iOS and certain Android devices when a clickable widget overlays the 3D model.
However, **Flutter 3D Controller** is the first and only package to **resolve this issue** by its **gesture interceptor feature**, introduced in **version 2.0.0**, released on **October 5, 2024**.

## Features

- Mobile, Web, macOS **stable** version (fully support **glb**, **gltf** and **obj** format)
- Windows Support(Beta) 🆕
- Wasm support 🆕
- Load 3D model from assets
- Load 3D model from URL
- Load 3D model from device storage
- Change 3D models by setState
- Gesture interceptor (Prevents gesture recognizers from malfunctioning)
- Controller model loading value listener
- Model loading states callbacks, **onProgress**, **onLoad** and **onError**
- Load **obj** 3D models with textures and **mtl** files
- Scale and camera properties for obj 3D models
- Play animation
- Play animation with loop count
- Switch between animations
- Pause animation
- Reset animation
- Stop animation
- Get available animations list
- Start rotation & set speed
- Pause rotation
- Stop rotation
- Switch between textures
- Get available textures list
- Set camera target
- Reset camera target
- Set camera orbit
- Reset camera orbit
- Default loading progressbar color
- Enable/disable touch control
- Supports **Meshopt-compressed** for GLB and glTF (compressed models load faster) 🆕

<!--
## Todo (Next Versions)
- Support fbx format
-->

## Compatibility

- Android
- iOS
- Web
- macOS
- Windows (Beta)

## Mobile & Web Samples

<img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/scrs_gifs_v2/male_scr.gif" alt="Model1" width="19%"/> <img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/scrs_gifs_v2/lambo_scr.gif" alt="Model2" width="19%"/> <img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/scrs_gifs_v2/dog_scr.gif" alt="Model3" width="19%"/> <img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/scrs_gifs_v2/chair_scr.gif" alt="Model3" width="19%"/> <img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/scrs_gifs_v2/dash_scr.gif" alt="Model3" width="19%"/>
<img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/scrs_gifs_v2/female_scr.gif" alt="Model1" width="19%"/> <img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/scrs_gifs_v2/bird_scr.gif" alt="Model2" width="19%"/> <img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/scrs_gifs_v2/male2_scr.gif" alt="Model3" width="19%"/> <img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/scrs_gifs_v2/donut_scr.gif" alt="Model3" width="19%"/> <img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/scrs_gifs_v2/multi_scr.gif" alt="Model3" width="19%"/>

## Desktop(macOS & Windows) Samples

<img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/macos_model_sc.png" alt="macOS_Model1" width="48.25%"/> <img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/windows_model_sc.png" alt="Windows_Model" width="48.75%"/> 


## Notes

- For now this package supports **GLB**, **glTF** and **OBJ** format, other 3D formats coming soon.
- Visit the full example to see how to use this package.

## Brief Examples

## How to use controller
```dart
//Create controller object to control 3D model.
Flutter3DController controller = Flutter3DController();

//Listen to model loading state via controller
controller.onModelLoaded.addListener(() {
  debugPrint('model is loaded : ${controller.onModelLoaded.value}');
});

//It will play 3D model animation, you can use it to play or switch between animations.
controller.playAnimation();

//If you pass specific animation name it will play that specific animation.
//If you pass null and your model has at least 1 animation it will play first animation.
controller.playAnimation(animationName: chosenAnimation);

//If you pass loopCount > 0, the animation will repeat for the specified number of times.
//To play the animation only once, set loopCount to 1.
controller.playAnimation(loopCount: 1);

//The loopCount argument can also be used with a specific animation.
controller.playAnimation(loopCount: 2, animationName: chosenAnimation);

//It will pause the animation at current frame.
controller.pauseAnimation();

//It will reset and play animation from first frame (from beginning).
controller.resetAnimation();

//It will stop the animation.
controller.stopAnimation();

//It will return available animation list of 3D model.
await controller.getAvailableAnimations();

//It will Starts the rotation of the 3D model with default speed value (10deg/second).
controller.startRotation();

//It will Starts the rotation of the 3D model with desire speed value deg/s.
controller.startRotation(rotationSpeed: 30);

//It will Pauses the ongoing rotation, keeping the 3D model at its current orientation.
controller.pauseRotation();

//It will Stops the rotation completely and resets the rotation state to the initial position.
controller.stopRotation();

//It will load desired texture of 3D model, you need to pass texture name.
controller.setTexture(textureName: chosenTexture);

//It will return available textures list of 3D model.
await controller.getAvailableTextures();

//It will set your desired camera target.
controller.setCameraTarget(0.3, 0.2, 0.4);

//It will reset the camera target to default.
controller.resetCameraTarget();

//It will set your desired camera orbit.
controller.setCameraOrbit(20, 20, 5);

//It will reset the camera orbit to default.
controller.resetCameraOrbit();
```

## How to load glb and gltf models
```dart
//The 3D viewer widget for glb and gltf format
Flutter3DViewer(
    //If you pass 'true' the flutter_3d_controller will add gesture interceptor layer
    //to prevent gesture recognizers from malfunctioning on iOS and some Android devices.
    //the default value is true
    activeGestureInterceptor: true,
    //If you don't pass progressBarColor, the color of defaultLoadingProgressBar will be grey.
    //You can set your custom color or use [Colors.transparent] for hiding loadingProgressBar.
    progressBarColor: Colors.orange,
    //You can disable viewer touch response by setting 'enableTouch' to 'false'
    enableTouch: true,
    //This callBack will return the loading progress value between 0 and 1.0
    onProgress: (double progressValue) {
      debugPrint('model loading progress : $progressValue');
    },
    //This callBack will call after model loaded successfully and will return model address
    onLoad: (String modelAddress) {
      debugPrint('model loaded : $modelAddress');
    },
    //this callBack will call when model failed to load and will return failure error
    onError: (String error) {
      debugPrint('model failed to load : $error');
    },
    //You can have full control of 3d model animations, textures and camera
    controller: controller,
    src: 'assets/business_man.glb', //3D model with different animations
    //src: 'assets/sheen_chair.glb', //3D model with different textures
    //src: 'https://modelviewer.dev/shared-assets/models/Astronaut.glb', //3D model from URL
    //src:  Uri.file(localPath).toString(), //3D model from device storage
    ///'localPath' is the absolute path to a 3D model file on the device.
    /// Note: Handle any required storage permissions in your app.
)
```

## How to load obj models
```dart
//The 3D viewer widget for obj format
Flutter3DViewer.obj(
    src: 'assets/flutter_dash.obj',
    //src: 'https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/flutter_dash_model/flutter_dash.obj',
    scale: 5,
    // Initial scale of obj model
    cameraX: 0,
    // Initial cameraX position of obj model
    cameraY: 0,
    //Initial cameraY position of obj model
    cameraZ: 10,
    //Initial cameraZ position of obj model
    //This callBack will return the loading progress value between 0 and 1.0
    onProgress: (double progressValue) {
      debugPrint('model loading progress : $progressValue');
    },
    //This callBack will call after model loaded successfully and will return model address
    onLoad: (String modelAddress) {
      debugPrint('model loaded : $modelAddress');
    },
    //this callBack will call when model failed to load and will return failure erro
    onError: (String error) {
      debugPrint('model failed to load : $error');
    },
)
```

## Installation

### `pubspec.yaml`

```yaml
dependencies:
  flutter_3d_controller: ^3.0.0
```

##

### `Setup for Android`

- **AndroidManifest.xml:** Configure your app's `android/app/src/main/AndroidManifest.xml` as follows:

    ```diff
    
    +   <uses-permission android:name="android.permission.INTERNET"/>
    
         <application
            android:name="${applicationName}"
            android:icon="@mipmap/ic_launcher"
    -       android:label="example">
    +       android:label="example"
    +       android:usesCleartextTraffic="true">
            <activity
                android:name=".MainActivity"
    ```

- **app/build.gradle:** Change minSdkVersion to 21.
    ```
        defaultConfig {
            ...
            minSdkVersion 21
            ...
        }
    ```
##

### `Setup for iOS`

- **Info.plist:** To use this package on iOS, you need to opt-in to the embedded views preview
by adding a boolean property to your app's `ios/Runner/Info.plist` file, with
the key `io.flutter.embedded_views_preview` and the value `YES`:

    ```xml
      <key>io.flutter.embedded_views_preview</key>
      <true/>
    ```

##

### `Setup for Web`

- **web/index.html:** Modify the `<head>` tag of your `web/index.html` to load the JavaScript, like so:

    ```html
    <head>
      <!-- Other stuff -->
        <script type="module" src="./assets/packages/flutter_3d_controller/assets/model_viewer.min.js" defer></script>
    </head>
    ```

- **Optional:** To load meshopt-compressed (`EXT_meshopt_compression`) models on the web, also point model-viewer at the meshopt decoder that ships with this package:

    ```html
    <head>
      <!-- Other stuff -->
        <script type="module" src="./assets/packages/flutter_3d_controller/assets/model_viewer.min.js" defer></script>
        <script>
          self.ModelViewerElement = self.ModelViewerElement || {};
          self.ModelViewerElement.meshoptDecoderLocation = './assets/packages/flutter_3d_controller/assets/meshopt_decoder.min.js';
        </script>
    </head>
    ```

  On Android, iOS and macOS the bundled decoder is used automatically.

### `Outgoing Connections(Client)` (macOS only)
##

### `Setup for macOS`

- **Outgoing Connections(Client):** For loading 3D models in *macOS* you need to configure the macOS App Sandbox by *enabling* the `Outgoing Connections (Client)` option in your `MacOS` XCode Project, under `Runner > Signing & Capabilities`.

  <img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/macos_runner_config_sc.png" alt="macOS_runner_sc" width="60%"/>

- **AppDelegate.html:** Add the following codes to your macOS `AppDelegate` file to support transparent background for *flutter_3d_controller*

    ```swift
    import flutter_inappwebview_macos
    
    extension InAppWebView {
        @objc public override func viewDidMoveToWindow() {
            super.viewDidMoveToWindow()
            
            if window != nil {
                print("InAppWebView moved to window, enforcing transparency")
                self.setValue(false, forKey: "opaque")
                self.setValue(false, forKey: "drawsBackground")
                self.layer?.backgroundColor = NSColor.clear.cgColor
            }
        }
    }
    ```

##

### `Setup for Windows`

- **Nuget CLI:** Install the [NuGet CLI](https://learn.microsoft.com/en-us/nuget/install-nuget-client-tools?tabs=windows#nugetexe-cli) and add it to your `PATH` environment variable.

- **Build Tools:** Install [Visual Studio Build Tools](https://visualstudio.microsoft.com/downloads). **(No need to install the Visual Studio IDE)**

  <img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/win_guide1.PNG" alt="Windows_guide1_sc" width="60%"/> 

  **Select 'Desktop development with C++'** and leave the optional checkboxes under **'Installation details'** at their default settings.

  <img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/win_guide2.PNG" alt="Windows_guide2_sc" width="60%"/>

- **CMakeLists:** Add the following code to the top of `yourProject/windows/CMakeLists.txt` file.

  ```cmake
   # Fix the MSVC STL1011 error caused by deprecated coroutines in flutter_inappwebview_windows.
   add_compile_definitions(_SILENCE_EXPERIMENTAL_COROUTINE_DEPRECATION_WARNINGS)
  ```

  <img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/win_guide.PNG" alt="Windows_guide3_sc" width="60%"/>

- **Run** `flutter doctor` and check the Windows section. If everything is configured correctly, you should see output similar to the image below.

  <img src="https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/win_guide4.PNG" alt="Windows setup verification" width="60%"/>
##

## Frequently Asked Questions
- **Desktop(Windows) rare issues** : You may experience unexpected issues in desktop(Windows) beta version.
- **The 3D model could not load** : First check the example, if models in examples loads, may be there is problem with your model or your model path.
- **The animation list could not be retrieved** : Check if there are any special characters in the animation names that might cause a JSON encoding error.
- **The 3D model could not load from url** : It might be due to [CORS] security restrictions. The server hosting the model file *must* send appropriate CORS response headers for viewer to be able to load the file. See [google/model-viewer#1015](https://github.com/google/model-viewer/issues/1015)


## More Info
This package uses Google's [model-viewer](https://modelviewer.dev) to render 3D models and it may have some issue in rendering some models/textures, the core of package (Model Viewer) may change in future to support all type of 3D models.
