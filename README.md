### Bino, Jade Ashley P.
### 2024-1002657
### INF 242
#

Laboratory 0: Discussion

For setting up Flutter to the device and personal Visual Code Studio. I haven't encountered much problem or had a hurdle with initialization of the Android SDK licenses via flutter doctor because it is already set up. I only needed to update the flutter to the current version, as well as configuring the variable path to the environment and as well as at the CLI if the flutter is running, and no issues are found. 
 
Finishing the task helps me to understand and learn the basics of flutter language in general and pushing the flutter code to git hub repository and aim for the target objectives throughout the lesson. 

Laboratory 1: Discussion

In `newsfeed_card.dart`, I used `hasImage` to control whether an image appears in a post. When it is set to true, the image will be displayed, but when it is false, the image section will be hidden. I also added the  as the default whenever no image path is provided. If the image fails to load, a placeholder with an icon and text will appear instead. I created separate widgets for the user's profile picture and the love button that updates the heart count. Lastly, I used `flutter_screenutil` to make sure the sizes adjust properly to different screen sizes.

Laboratory 2: Dicussion

Personally, this laboratory gives me a hard time doing. First with running flutter at the emulator- the updates doesn't show up specially with the 'notification_screen.dart, and 'home_screen.dart'. After configuring the situation and problem arises with the code, I add the image and avatar that is necesarry for the activity needs.

Laboratory 3: Discussion

I integrated reusable widgets (`CustomButton`, `CustomInfo`, `CustomText`, and `PostCard`) from `lib/widgets/` into screens under `lib/screens/` by passing screen-specific data and callbacks—reusing `PostCard` for feed and profile posts, `CustomInfo` for the `About` tab and notifications, and `GridView` for the `Photos` tab. Main challenges were nested project paths, missing/unconfigured image assets, and Windows build/policy blocks, which I resolved by targeting the right project folder, configuring `pubspec.yaml` and assets, adding image fallbacks, and verifying with `flutter analyze`.

Laboratory 4: Disscussion

I used Navigator.push with MaterialPageRoute to open the DetailScreen. The screen is created where the user taps, so I can pass the values directly to it. With named routes, the routes are listed once in the MaterialApp and opened using Navigator.pushNamed, but the values are passed as arguments, which are harder to handle. Since my DetailScreen needs many values, MaterialPageRoute was easier.
