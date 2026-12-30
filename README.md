# Anchor
Anchor is my 2025 Swift Student Challenge submission. It helps people through a panic attack or migraine using the psychiatric principle of dropping anchor and incorporating information from trusted sources such as the Mayo Clinic.
 
 [Download App](https://apps.apple.com/us/app/anchor-panic-attack-relief/id6743875098)
 
 <img src="https://github.com/user-attachments/assets/67042af5-f8b8-4a79-a57b-40ef25f5748c" height="500px">

## Technologies
I used a lot of technologies to make Anchor possible. **SwiftUI** was the primary framework as the building block for the UI. But with that, I also used **AVFoundation**, **CoreHaptics**, and **MediaPlayer** for the direct UX. This was presented in the music, sfx, and haptic feedback to button clicking. For the mantra repetition in Panic Attack Relief, I used **Speech** to translate the audio to text for code interpretation with Regex. Similarly, **PencilKit** was used for the sketching canvas feature in both relief sectors. **Combine** was used in the background for the moving mesh gradients to animate them moving in random positioning, making my life programming significantly easier. Finally, **SwiftData** was responsible for the persistance of Medication Logging.

## Sources
For information on the medical research and assets used, visit [Sources.md](Anchor.swiftpm/Sources.md).

## Demo
Here is my super rushed demo 😅.

> I am sorry there isn't any SFX, the audio didn't capture and I added the music in post.

https://github.com/user-attachments/assets/beb6a3f1-38db-4475-8765-00a0d28a4164

## Building Anchor

Open [Anchor.swiftpm](Anchor.swiftpm) in Swift Playgrounds on iPad to explore the challenge submission. Open [Anchor.xcodeproj](Anchor.xcodeproj) in Xcode to run or archive the App Store version. Both use the Swift files, asset catalog, and audio in the playground folder, so edits to those files show up in both builds. If you add a file in Playgrounds, add it to the Anchor target in Xcode too.

The Xcode target adds the Declared Age Range entitlement. On iOS 26.4 and later, it requests an age range when iOS requires one and discards the response. The playground skips this check.

## Things I learned building on iPad

- **Light and dark colors.** I couldn't create color sets in Swift Playgrounds, so I used a dynamic `UIColor` in [CustomColors.swift](Anchor.swiftpm/CustomColors.swift). It picks a color literal based on the current interface style and wraps it in a SwiftUI `Color`.
- **Using an iPad flat on a table.** When an iPad lies flat, its orientation can be face up or face down. That doesn't tell you whether the last layout was portrait or landscape. [MyApp.swift](Anchor.swiftpm/MyApp.swift) passes both the current orientation and a fallback through the environment. [BreathFlowerView](Anchor.swiftpm/Base%20Components/BreathFlowerView.swift) uses the fallback to size the breathing animation.
- **Sound effects.** [UserResponseController.swift](Anchor.swiftpm/UserResponseController.swift) looks up each MP3 by name in `Bundle.main`. Both builds put the files at the root of the app bundle so the same lookup works in either one.
