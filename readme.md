# Algoriddim Engineer test DJay app 26/02

## Engineering Task
### Task
- Create a 4 step onboarding flow for an iPhone application.
-Implement the design and transitions for steps 1-3 from this Figma Design. You can also view a Figma prototype of this design here.
- For step 4, use the skill level selected by the user to show an appropriate congratulations style page.
### Requirements
- Use UIKit.
- The UI should be responsive and should work in landscape/portrait, and all screen sizes from the iPhone SE (1st Generation) up to the iPhone 16 Pro Max.
### Deliverables
Submit a link to a GitHub repository containing the demo application.
## Process breakdown
### Goal
My goal was to submit a build at the end of the week-end following the reception of the test. The main challenge was to learn UIKit in this short span of time. Swift is pretty easy to grasp but in order to fully take advantage of UIKit man should work with their 'constraints' philosophy. I was able to pull out a working set of pages quickly. Getting to place all elements with responsive constraints was more of a hurdle. Most transitions don't have animations but there are placeholder locations inthe code to implement them. This is definitely something I will improve after the initial submission date.
### Design
As a mobile game developer, creating a "first time user experience" is a common task for me, but I'm aware it serves a crucial purpose: it has to be flawless and engaging.

I'm used to iterate on the scenario when integrating such features and make a lot of different flows over time, having a Figma storyboard was new for me. The document is precise and I was able to get all the mesurements, colors and necessary assets from there. The result is in my opinion pretty accurate in that regard.

For the landscape layouts I chose not to extend the button's width on all the available screen size because it's not pretty. It forced me to make 2 columns for the most design intense pages (what I called "Mix" and "Selector").

### Technical
UIKit was totally new for me. Time was an issue because I wanted to deliver the result over 1 week-end (plus a couple of evenings), I chose to focus on delivering a functional sketch with obvious possibilities for optimization or added production value.

**Assets**

Assets are all pngs. Only 1 size of assets is implemented regadless of device resolution. I chose an oversized (x2) png export for UI images to keep a good looking design on high resolution displays. Particles are smaller on purpose.

**Application**

No use of the storyboard feature. Making it inconvenient if the onboarding has to be updated by artists.

For convenience I've added a 'restart' button at the end. In more complex applications it may introduce setup issues but in this context of getting a design as fast as possible it saves a lot of time.

Localization support is the bare minimum with only separated strings in the view controller's init. No test has been made to address the localization.

**Swift and UIKit features**

As I'm new to Swift and UIKit I may have chosen unexpected solutions.

All pages are built in the same view to have the best flexibility on transitions. Because I don't know UIKit capabilities I may have lost some time by implementing the heavy switch in my displayPage function.

During development I have implemented a fully hand-made page control component before realizing it was available as is in UIKit (with better fade effects). I've updated it because the result was better.

I built the "Selector" buttons by hand where there probably was a way to use ready-made UIButton features. I've spotted a 'currentImage' too late in the development and the implementation was good enough.

**Responsiveness**

There are probably cleaner ways to get it done right. I ended up needing to keep track of 'isDeviceLandscape' at startup and on each orientation change to make sure all refresh behave properly. My testplan was to startup at a given orientation, change page, change orientation and so on until the end, then start again on the other orientation.

There are also pros and cons on the choices I made with layout constraints. I usually try to update as few as possible when I can hence the probably over-complicated management of constraints. We have a setup and per-page arrays of constraints for each orientation, and in addition each page adds a 'common' constraint for views that won't change with orientation.
### About AI
Because I needed to learn and understand what I was doing I chose not to use any AI support to write the code. I feel more confident correcting AI code when I have a better overview of the language. I borrowed some code over various tutorials, Stack Overflow posts, and arranged them to match my expectations.
## Known issues
At some point a long stall appeared when entering the app: the first button takes some time to react. The duration depends on the simulator (longer on older devices) revealing an issue affecting the raw performances of the app. This appeared after integrating the burst image sequence but I was unable to profile it due to a lack of time after the first submission.

I'm investigating on it and will update