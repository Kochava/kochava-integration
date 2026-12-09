# Example: how a planning conversation goes

This is the shape to follow, taken from a model conversation: a marketer with Kochava account access and no planning material, planning a shop app called Starfall Shop. It shows the start, one whole topic (Privacy), the edge list and the finish; every other topic goes the same way as Privacy. Copy the shape, not the content: Starfall's answers aren't defaults, and what to ask always comes from Planning and the plan's open questions.

## How to read it

- **Agent** is a plain message.
- **Line breaks:** each `>` line of a Dialog is a line of its question text, and a lone `>` is a blank line. Keep those breaks in the text you send; never run it together into one paragraph.
- **Dialog** is a question through the client's choice tool (in Claude Code, the question dialog). Each one shows its header, the question text, and each choice with its description. "(suggested)" marks the agent's suggestion, always listed first; questions that are the customer's call, such as consent and audience, have none. The client adds its own "type something" option, which isn't shown here. The tool shows at most four choices.
- **Person** is what the person picks or types.
- *Agent does* lines are tool work the person doesn't see as text.

## What this example is showing

What SKILL.md and Planning say isn't repeated here; this shows how it looks.

1. **The welcome is a formatted message that asks nothing,** ending "Let me know when you'd like to get started"; the role is the first dialog.
2. **Every topic opens at the top of its first item's dialog:** where you are, what it decides, what's already known (Kochava's defaults marked as such), and a numbered list of what's left. No "ready?" dialog, and no message just before a dialog.
3. **One question per dialog,** carrying its own context, with the trade-offs in the choices. A question asked in reply is answered first, then the same choice is asked again, as in Privacy.
4. **A short close per topic:** what was recorded, what's open and for whom, saved. Engineering's gaps go to the developer without a question.
5. **The edge list, then the summary** as a formatted plain message answered "ok", then a close of about 300 words at most.

## Starting

*Agent does: runs kochava-sdk-plan-start; reads Planning's intro and sections 1–2; looks in the folder and finds no plan file and no planning material; sees the Kochava tools.*

**Agent** (the welcome: a formatted plain message, not a dialog, so it keeps its formatting; it asks nothing and ends the turn):

## Let's build your Kochava measurement plan

**What we're making:** a measurement plan. It says what your app measures with Kochava and how: which apps, which events, privacy and consent, deep links and the other settings. Your developer then integrates the Kochava SDK from it. Nothing in your Kochava account or your app changes while we plan.

**How it goes:**
1. A few setup questions: who's answering, any planning material, and which product.
2. Eight topics, in order: Basics, Privacy, Users, Events, Deep Links, Apple, Partners, Advanced. Each says what it decides and what's already known, then asks only what's left, one question at a time.
3. One short list of items few apps need.
4. A summary for you to confirm. Then the plan is saved for your developer.

**How long:** about 10 questions with planning material, such as a filled-in onboarding sheet, since it's mostly a review; about 30 without.

**Good to know:** "not sure" is a fine answer. Anything only the app's code can answer goes to your developer. You can stop at any point and pick it up later.

**What I can see:** your Kochava account, in this session. There's no app code here.

Let me know when you'd like to get started.

**Person:** Let's go

**Dialog:**

> **Your role**: Which side are you answering for? This tells me whom to ask first, and which questions to save for the other side. You can answer anything either way.
> - **Business**: What to measure, privacy, partners. Code facts can be saved for your developer.
> - **Engineering**: Facts about the app's code. Business decisions can be saved for the business side.
> - **Both**: I'll ask everything, keeping business and engineering questions apart.

**Person:** Business

*(Then the planning material and what's in the app today, each its own dialog: no material, and no other MMP, so a first integration.)*

*Agent does: lists the account's apps. The account has 21 apps for five products: Starfall Shop (4), Pocket Fitness (4), Trailhead Travel (6), Little Learners (2) and Riverside TV (5). Nothing names one yet, so it offers the three whose apps were added most recently, and names the others in the text. With any number of products, it's always this choice question, never typed text.*

**Dialog:**

> **Which product**: Your Kochava account has apps for five products. A plan covers one product, meaning the apps that ship together, such as an Android and an iPhone app. Which product is this plan for? Little Learners (2 apps) and Riverside TV (5 apps) are on the account too.
> - **Starfall Shop**: 4 apps: Android and iOS, each Dev and Prod.
> - **Pocket Fitness**: 4 apps: Android and iOS, each Dev and Prod.
> - **Trailhead Travel**: 6 apps: Android, iOS and Web, each Dev and Prod.
> - **Another product**: Type its name.

**Person:** Starfall Shop

*(Had the person named the product at the start, such as "let's plan Starfall Shop", the agent would skip this question and only confirm the four apps in the Basics opening.)*

*Agent does: reads the plan template, questions and example, and Basics' file (Planning section 4); reads the Starfall Shop apps and their App GUIDs (Android and iOS, each Dev and Prod). Kochava's tools don't return the account type, the consent and tracking settings, the SmartLink domains or the custom values, so each of those comes up in its topic, with where to find it in the Kochava Console. Then it starts the plan from the 0.2.1 template (`plan.id` `starfall-shop`, `createdAt`, `savedBy` business, `status` draft) and saves `kochava-sdk-integration-plan.json`.*

*(Basics follows, starting at its header, "Basics, 1 of 8", since the route was in the welcome. Its first question ends: "If you'd like your name on your answers in the plan, type it with your answer.")*

## Privacy (2 of 8)

**Dialog:**

> **Privacy, 2 of 8**: **What it decides:** when the app may measure a shopper, and what choices shoppers have. Because you sell worldwide, some shoppers (such as those in the EU) must agree before they're measured. This topic sets how that works.
>
> These are your decisions. Kochava's docs give the options, not legal advice, so check your choices against the stores' policies and the laws where you sell.
>
> **Already known:**
>
> Worldwide (from Basics).
>
> Nothing withheld for some shoppers (Kochava's default): once consent allows, every shopper is measured the same way.
>
> Nothing turned off for everyone (from your account): it turns off no identifiers for these apps.
>
> **Left to decide:**
> 1. Whether consent is needed, and who handles it
> 2. Who the app is for (its audience)
>
> **Privacy: consent**: Must some shoppers agree before they're measured, and if so, who handles it? You sell worldwide, and the EU, EEA and UK usually need consent.
> - **The app's own consent manager**: The app's own dialog, or a consent platform such as OneTrust, decides; the app starts measuring only once it allows.
> - **Kochava's Intelligent Consent Management**: Kochava says where consent applies and sends nothing until a shopper agrees; the app shows its own prompt and passes the answer on.
> - **No consent is needed**: Shoppers are measured from the first launch.
> - **Talk it through**: Ask about this topic or this item first.

**Person:** Kochava's Intelligent Consent Management

**Dialog:**

> **Privacy: where consent applies**: Intelligent Consent Management is set per app in the Kochava Console. Where should it ask?
> - **Everywhere (Global)**: Kochava asks for consent wherever a shopper is.
> - **EU only**: Only for shoppers in the EU, EEA and UK.

**Person:** Does it work the same way on iPhone and Android?

*(A question in reply isn't an answer: the agent answers it from the docs, then asks the same choice again.)*

**Agent:**
Yes. Each app has its own Intelligent Consent Management setting in the Kochava Console, Kochava decides for each shopper whether consent applies, and the SDK on either platform sends nothing until your app passes the answer on. So the iPhone and Android apps should get the same setting.

*(Then the same choice again, its text now saying it works the same way on iPhone and Android, with the Console's names: Present Globally, Present in EU Only.)*

**Person:** Everywhere. Our own dialog shows it at the end of onboarding.

*(This session's Kochava tools didn't return the app's Consent setting, so the agent adds a setup task for whoever has Console access: check it's Global on each Starfall Shop app. It records the end of onboarding in the consent note, for Events and Apple later. With Intelligent Consent Management, withdrawal isn't asked, and the agent says nothing about how the app handles it: that's Kochava's default, not something known about Starfall.)*

**Dialog:**

> **Privacy: audience**: Who is the app for? This matters because apps for children can't collect advertising IDs or show Apple's tracking prompt, and partners are turned off for them. I won't guess, so please choose.
> - **General audience**: Not directed at children.
> - **Mixed**: Some users may be children, and the app can tell which.
> - **Children**: Directed at children.

**Person:** General audience

*Agent does: saves the plan.*

**Agent:**
**Privacy is done.** Recorded:
- Intelligent Consent Management, set to Global, with the app's own dialog at the end of onboarding. Setup task: check each app's Consent setting is Global.
- A general audience.

Nothing new open. Saved.

Next: Users.

## The edge list

*Agent does: after Advanced, the last topic, lists the items few apps need from every topic, leaving out what's settled (no store receipts: the shop has its own checkout; the reviewer's way to the prompt: through onboarding).*

**Dialog** (multi-select):

> **The edge list**: All eight topics are covered. These apply to few apps; each line shows what the plan assumes. Pick any that apply to Starfall Shop, or none:
>
> **Basics:** moving from another MMP: none. An App Clip: not measured.
>
> **Privacy:** an in-app switch to limit ad tracking: none. Some apps pass a shopper's "limit ad tracking" choice to Kochava as a signal for their own postbacks and reporting; Kochava doesn't restrict or stop anything because of it. Reasons of your own to stop measuring, such as a deleted account: none.
>
> **Users:** a device ID your own backend issues: none.
>
> **Events:** subscriptions: none.
>
> **Deep Links:** content only some shoppers can open: none. An email click-tracking domain: none.
>
> **Apple:** a screen of the app's own explaining tracking before Apple's prompt: none.
>
> **Advanced:** Kochava's install ID in the app: not used.
> - **None of these (suggested)**: Keep what each line shows.
> - **Privacy items**: Tell me which.
> - **Basics, Users or Events items**: Tell me which.
> - **Apple, Deep Links or Advanced items**: Tell me which.

*(With a client that has no multi-select, the lines are numbered and the person replies with the numbers that apply.)*

**Person:** Privacy items: the app has a switch in Settings to limit ad tracking.

**Dialog:**

> **Privacy: ad tracking switch**: Then the app passes each shopper's choice to Kochava, as a signal for your own postbacks and reporting. Kochava doesn't restrict, stop or change anything because of it: the shopper is still measured and every identifier is still sent. Should it apply from the install onward?
> - **Yes, from the install onward (suggested)**: The choice is saved on the device and known at launch, so the install needn't wait for it.
> - **Only after they change it**: From the moment they change it.

**Person:** Yes, from the install onward

*Agent does: records the switch, leaves where the app saves it open for Sam (engineering) without asking, keeps every other line as shown, and saves the plan.*

## Finishing

*Agent does: checks the plan, groups the open questions by owner, and checks the App GUIDs. Both open questions are engineering's, for Sam, so the agent lists them without asking the business side to answer them.*

**Agent** (a formatted plain message, not a dialog, so the summary keeps its bold and bullets):

## Your Starfall Shop plan

**Basics:** Starfall Shop, a shop selling physical products through its own checkout, on Android (Google Play, advertising ID collected) and iPhone, each with Dev and Prod apps in Kochava. Paid account; worldwide.

**Privacy:** Kochava's Intelligent Consent Management, set to Global, with your own dialog at the end of onboarding. A general audience. The Settings switch to limit ad tracking, passed on from the install as a signal for your own postbacks and reporting (Kochava restricts nothing because of it).

**Users:** `user_id`, the account ID, sent as is, known at launch, linked, on every event and the install, cleared on sign-out. `app_theme` as a custom value.

**Events:** Tutorial Complete (first onboarding finish), View (`name`, `content_id`), Purchase (`name`, `price` paid including tax and shipping, `currency` per order).

**Deep Links:** product pages; unmatched links go home; a 15-second wait for new shoppers.

**Apple:** the IDFA, with Apple's prompt at the end of onboarding, a 60-second wait and your text. No conversion model.

**Partners:** none. **Advanced:** 5 gems for installs from Starfall Gems Launch.

**Edge items you didn't pick** keep what they showed: no migration, App Clip, subscriptions, device ID of your own or screen before Apple's prompt.

**Open, for Sam (engineering):** the iPhone bundle ID and Android package name; where the app saves the limit-ad-tracking switch. Neither blocks starting.

**Next:** Sam integrates from the plan. Does it say what you want? Reply **ok** to save it, or tell me what to change.

**Person:** ok

*Agent does: saves the plan as a draft, since a plan with open questions can't be `ready`.*

**Agent:**
Saved: `kochava-sdk-integration-plan.json`, version 1, confirmed by you. It's a draft until Sam answers the two open questions; then it's ready.

**Next:** give the file to Sam, who integrates from it and answers those two questions on the way. Both apps can be integrated now: their App GUIDs are in.
