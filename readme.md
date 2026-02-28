# Algoriddim Engineer test DJay app (26/02/18)

## Engineering Task
### Task
- Create a 4 step onboarding flow for an iPhone application.
- Implement the design and transitions for steps 1-3 from this Figma Design. You can also view a Figma prototype of this design here.
- For step 4, use the skill level selected by the user to show an appropriate congratulations style page.
### Requirements
- Use UIKit.
- The UI should be responsive and should work in landscape/portrait, and all screen sizes from the iPhone SE (1st Generation) up to the iPhone 16 Pro Max.
### Deliverables
Submit a link to a GitHub repository containing the demo application.
## Process breakdown
### Goal
My goal was to submit a build at the end of the week-end following the reception of the test (02/22). The main challenge was to learn UIKit in this short span of time. Swift is pretty easy to grasp but in order to fully take advantage of UIKit man should work with their 'constraints' philosophy. I was able to pull out a working set of pages when I reached my deadline but most transitions didn't have animation. I spent the following week working on delivering something I'm OK with.
### Design
As a mobile game developer, creating a "first time user experience" is a common task for me, but I'm aware it serves a crucial purpose: it has to be flawless and engaging.

I'm used to iterate on the scenario when integrating such features and make a lot of different flows over time, having a Figma storyboard was new to me. The document is precise and I was able to get all the mesurements, colors and necessary assets from there. The result is in my opinion pretty accurate in that regard. However, I took the liberty to change a couple of transitions and effects to put more of my personal touch here and there.

For the landscape layouts I chose not to extend the button's width on all the available screen size because I think it's not pretty. It forced me to make 2 columns for the most design intense pages (what I called "Mix" and "Selector").

I considered the last page as a showcase and put a mix of various technologies. Because it's a one time screen I didn't want to multiply the weight by the number of options, I built a design that re-uses the same assets that can be parametered depending on the user choice. I also avoided too much randomness because this screen doesn't benefit from "replayability". My first idea was to rely on particles but it quickly appeared that UIKit particles are very limited and the results were very disappointing. My second idea was to simply change the congratulation message, but to spice it a bit I've introduced a perspective effect. Here again UIKit revealed itself pretty tough to get a catchy animation with nice easings. Finally I decided to implement a Spine Animation (because I'm comfortable with it) for the more spectacular effect. I tried to avoid direct references to any specific music genre to stay in tune with the versatility of the app.
### Technical
#### Assets
Image assets are all pngs. Only 1 size of assets is implemented regadless of device resolution. I chose an oversized (x2) png export for UI images to keep a good looking design on high resolution displays. Particles are smaller on purpose.

Spine assets are exported in binary and with no specific scaling optimization.
#### Application
No use of the storyboard feature. Making it upractical if the onboarding has to be updated by artists, but I did not see the benefit for this test.

For convenience I've added a 'restart' button at the end. It saved a lot of time during the tests but introduced some side effect because the initializations become incomplete or done multiple times. I used the "lazy" instanciation of swift to help it but there must be leaks here and there. Know issues are the confettis particles refusing to show after some restarts.

Localization support is the bare minimum with only separated strings in the view controller's init. No test has been made to address the localization. However most labels follow the UIKit constraints philosophy and they behave properly on most ratios (except the iPad when app is resized in landscape mode for example).
#### Swift and UIKit features
All pages are built in the same view to have the best flexibility with transitions on individual elements. Because I don't know UIKit capabilities I may have lost some time by implementing the heavy switch in my displayPage function.

During development I did implement a fully hand-made page control component before realizing it was available as is in UIKit (with better fade effects). I've updated it because the result was better.

I built the "Selector" buttons by hand where there probably was a way to use ready-made UIButton features. I've spotted a 'currentImage' too late in the development and the implementation was good enough. But this allowed me to implement a custom white pulse effect upon selection.

As I mentioned earlier UIKit revealed itself limiting in terms of animation features: particles lack a lot of modern features, transitions are easy to implement but it's hard to get good easings, I wasn't able to implement a repeating sequence of animations (for the final message pulse effect), 3D implementation and Spine integration need to make SwiftUI and UIKit communicate in some hacky ways.
#### Responsiveness
I ended up needing to keep track of 'isDeviceLandscape' at startup and on each orientation change to make sure all refreshes behave properly. There are probably cleaner ways to get it done "by the book". My testplan was to start at a given orientation, change page, change orientation and so on until the end, then start again with the other orientation.

There are also pros and cons on the choices I made with layout constraints. We have four sets of constraints, two (portrait & landscape) for persistent views ('setup') and two (portrait & landscape) for dynamic views. I usually try to update as few as possible when I can but I opted to activate and deactivate all constraints every time the orientation or page changes.

Using SwiftUI for particles and Spine lead to other caveats regarding responsiveness. The constraints need to be "translated" into emitter size and position in a listener ("layoutSubviews()").
### About AI
Because I needed to learn and understand what I was doing I chose not to use any AI support to write the code.
