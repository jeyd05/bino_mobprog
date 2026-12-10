# bino_mobprog

Lab Activity 3A Flutter layout-widgets application.

## Lab Activity 3: discussion

The app organizes reusable UI into `lib/widgets/` and screen-specific
implementations into `lib/screens/`. `CustomText` provides consistent text
styling, `CustomButton` supports elevated, outlined, and text buttons,
`CustomInfo` displays notification and profile information rows, and `PostCard`
is reused in both the newsfeed and the profile Posts tab.

The profile, About, and Photos tabs share the same `ProfileScreen`, with
`CustomInfo` used for realistic personal and university details and `GridView`
used for the Photos tab. The implementation uses a mix of local and network
images. Empty paths are detected before rendering, and every asset/network
image has an `errorBuilder` or fallback widget so missing assets do not produce
visible broken-image results.

Challenges included Windows path resolution, missing or empty image assets,
Flutter asset bundle declarations in `pubspec.yaml`, and Windows build/shader
constraints. Asset folders and placeholder PNGs were created for referenced
image names, and network/local image loading was guarded explicitly. Generated
`.dart_tool`, `build`, IDE metadata, and legacy widget files were kept out of
the source layout. The Flutter SDK folder and repository `.git` directory were
preserved.
