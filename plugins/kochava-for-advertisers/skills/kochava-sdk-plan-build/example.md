# Example: how a planning conversation goes

This is the shape to follow, taken from a model conversation: a marketer with Kochava account access and no planning material, planning a shop app called Starfall Shop. It shows the start, one whole topic (Privacy), the edge list and the finish; every other topic goes the same way as Privacy. Copy the shape, not the content: Starfall's answers aren't defaults, and what to ask always comes from Planning and the plan's open questions.

## How to read it

- **Agent** is a plain message.
- **Line breaks:** each `>` line of a Dialog is a line of its question text, and a lone `>` is a blank line. Keep those breaks in the text you send; never run it together into one paragraph.
- **Dialog** is a question through the client's choice tool (in Claude Code, the question dialog). Each one shows its header, the question text, and each choice with its description. "(suggested)" marks the agent's suggestion, always listed first; questions that are the customer's call, such as consent and audience, have none. The client adds its own "type something" option, which isn't shown here. The tool shows at most four choices.
- **Person** is what the person picks or types.
- *Agent does* lines are tool work the person doesn't see as text.

## What this example is showing

1. **Every question is one question.** It carries its own context in the question text: what's being decided, why it matters, and what's typical or Kochava's default. The choice descriptions carry the trade-offs. Nothing points to "the list above". No choice folds two answers together. A question asked in reply to a choice is answered first, from the docs, and then the same choice is asked again, as in Privacy below.
2. **The welcome is a formatted message, and the route is in it.** It asks nothing and ends with "Let me know when you'd like to get started"; the role question follows as the first dialog. **Every topic opens the same way, through Advanced.** The opening is the top of the first item's dialog, because a message written before a dialog may be hidden; there's no "ready?" dialog of its own. It says where you are, what the topic decides and why, what's settled (from the account and earlier topics) with Kochava's defaults marked as such, and a numbered list of what's left. "Talk it through" is a choice on that first item, or, when the item needs all four choices, an offer in its text. The first item may offer typical answers even when the answer is free-form, as Basics' business model does. A topic with nothing left to decide is the exception: one formatted plain message that shows what's known and its defaults and asks for "ok", and consecutive ones share a single message (SKILL.md, section 3). The summary before saving is a formatted plain message too.
3. **Then the main questions one at a time, then a short close:** what was recorded, what's open, and the save. No topic offers its edge cases: after the last topic, one list covers every topic's, and only the picked ones are asked.
4. **Propose, then confirm.** Events start from the goals and journeys, in the person's words, and Kochava's names are proposed afterwards.
5. **Free-form input goes in plain words** (a path, what a value holds), never naming a client's controls such as "Other". The person's name is optional: it rides on Basics' first question, typed with the answer. Questions with set answers always go through the dialog, never as numbered text.
6. **Engineering's gaps aren't asked of the business side.** Code facts, such as the bundle IDs or where the app saves a setting, go to the developer without a question and are listed at each topic's close and the finish. "I don't know" is fine: the question is saved for whoever knows.
7. **With planning material,** a topic's Already known gives the customer's own values one line ("From your sheet: 6 items, as written"), which they can ask to see, and still lists account values and Kochava's defaults. This conversation has no material, so it doesn't show that line.
8. **Defaults are Kochava's, not facts about the app.** What the integration does by default is shown as Kochava's default; timing and order at launch are notes for the developer, never questions.
9. **The finish.** The summary is a formatted plain message with nothing cut: what was decided, what's open and for whom, and the next step. The closing message after it is about 300 words at most.
10. **No pricing or billing, no legal advice.**
11. **One plan, one product.** When the account has apps for several products, the agent asks which one this plan is for, unless the person already said, and leaves the others out from then on.
12. **Industry terms the customer knows.** Another attribution provider is an **MMP** (mobile measurement partner), such as AppsFlyer or Adjust; spell it out the first time. Kochava is an MMP too.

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

**Dialog:**

> **Planning material**: Does your team have anything written down for this already, such as a plan document, an onboarding sheet from Kochava, or notes? I didn't find any in this folder. If you have some, I'll read it first and ask only what it leaves out.
> - **No, start from scratch**: We'll go through every topic.
> - **Yes, I'll share it**: Reply with its path, or paste it in.

**Person:** No, start from scratch

**Dialog:**

> **Today**: Does the app measure installs with another MMP (mobile measurement partner) today, such as AppsFlyer, Adjust, Branch or Singular? An analytics tool such as Firebase Analytics doesn't count. If there is one, we'd plan the move from it; if not, this is a first integration.
> - **None, Kochava is our first**: A first integration, planned from scratch.
> - **Another MMP**: Tell me which one.
> - **Kochava is already in the app**: We'd plan from what the app does today.
> - **Not sure**: I'll assume none, and ask your developer to confirm.

**Person:** None, Kochava is our first

*Agent does: lists the account's apps. The account has 21 apps for five products: Starfall Shop (4), Pocket Fitness (4), Trailhead Travel (6), Little Learners (2) and Riverside TV (5). Nothing names one yet, so it offers the three whose apps were added most recently, and names the others in the text. With any number of products, it's always this choice question, never typed text.*

**Dialog:**

> **Which product**: Your Kochava account has apps for five products. A plan covers one product, meaning the apps that ship together, such as an Android and an iPhone app. Which product is this plan for? Little Learners (2 apps) and Riverside TV (5 apps) are on the account too.
> - **Starfall Shop**: 4 apps: Android and iOS, each Dev and Prod.
> - **Pocket Fitness**: 4 apps: Android and iOS, each Dev and Prod.
> - **Trailhead Travel**: 6 apps: Android, iOS and Web, each Dev and Prod.
> - **Another product**: Type its name.

**Person:** Starfall Shop

*(Had the person named the product at the start, such as "let's plan Starfall Shop", the agent would skip this question and only confirm the four apps in the Basics opening.)*

*Agent does: reads the rest of Planning and the plan schema, template and questions; reads the Starfall Shop apps and their App GUIDs (Android and iOS, each Dev and Prod). Kochava's tools don't return the account type, the consent and tracking settings, the SmartLink domains or the custom values, so each of those comes up in its topic, with where to find it in the Kochava Console. Then it starts the plan from the 0.2.1 template (`plan.id` `starfall-shop`, `createdAt`, `savedBy` business, `status` draft) and saves `kochava-sdk-integration-plan.json`.*

*The route was in the welcome, so the first topic's question starts at its header:*

> **Basics, 1 of 8**
>
> *(What it decides, Already known, with Kochava's defaults marked, and Left to decide follow, laid out as in Privacy below. The product, its four apps and their App GUIDs are already known; the first item left is how the product makes money.)*
>
> **Basics: business model**: How does Starfall Shop make money? It decides which revenue events matter in Events later. If you'd like your name on your answers in the plan, type it with your answer.
> - **Purchases**: Shoppers buy goods or content.
> - **Subscriptions**: Shoppers pay on a schedule.
> - **Advertising**: Ads in the app.
> - **Talk it through**: Ask about this topic or this item first.

*(The person types "Avery Lin, purchases". The agent sets `savedBy`'s name, records purchases, and opens the next question's text with "Thanks, Avery." Had they picked a choice, the plan would carry no name.)*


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

**Dialog:**

> **Privacy: where consent applies**: Intelligent Consent Management is set per app in the Kochava Console, and works the same way on iPhone and Android. Where should it ask?
> - **Everywhere (Present Globally)**: Kochava asks for consent wherever a shopper is.
> - **EU only (Present in EU Only)**: Only shoppers Kochava places in the EU, EEA or UK are asked; others are measured from launch.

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
