# AI Usage Log — Notice 101

All user prompts received during this build, recorded sequentially:

1. **Prompt 1 (Project Brief Analysis):**
   > Professional app developer, I will share with you other link which is about a talk about this building a project. You have to understand first this project about the talk what is right down about this project and I will share the link. Read down it and later on reply me that what you understand, what you have to do it and what are the perspective as a viewpoint as a app developer, what are the tasks that you completed and you have to make a proper plan. First understand and read down in a proper way the full talk and later on start the work. But before every anything you have to first tell me that you understand the project, what are the goal, the main perspective, what is the goal of to build this project. https://drive.google.com/file/d/1pZiWljrMQNNxgfsq2w0whzapwhI_YM_9/view?usp=sharing

2. **Prompt 2 (Mock API & UI Clarification):**
   > As As you have to what are the tasks I have to give you, right? As in a full talk they mentioning the API mocked API, you have to use this. If they told you use externally then you can but make sure you use the things what are the mention is specific.Now tell me, are they provide you any UI part, like how the UI will look like?

3. **Prompt 3 (Color & Screen Specification Check):**
   > Are they mentioning the color, what are the colors they need, or they just told you how the UI will look like, or what the screens will look like, or they don't mention you how the UI will look like specifically?

4. **Prompt 4 (Execution Kickoff):**
   > start

## How AI Output Was Verified
- Every generated file (`freezed`, `json_serializable`, `riverpod_generator`) was verified via `dart run build_runner build`.
- Static safety, layering (`presentation` never imports `data`), formatting, and unit/widget tests were verified via `dart format`, `flutter analyze`, and `flutter test`.
