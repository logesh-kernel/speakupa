import '../models/speech_example.dart';

const List<SpeechExample> seedExamples = [
  SpeechExample(
    id: 'ex-hook-question',
    title: 'Relatable Question Hook',
    category: 'Opening Hooks',
    difficulty: 'Beginner',
    context: 'Opening a talk about time management for students or teams.',
    beforeText:
        'Hi everyone, my name is Sam and today I am going to talk to you about time management tips and productivity.',
    afterText:
        'Raise your hand if you have ever ended a busy day feeling exhausted—yet unable to name the one thing that actually moved forward. Let us fix that in the next ten minutes.',
    whyItWorks:
        'It immediately involves the room, mirrors a shared frustration, and promises a clear payoff before introducing the speaker.',
    tags: ['opening', 'question', 'engagement', 'hook'],
  ),
  SpeechExample(
    id: 'ex-hook-stat',
    title: 'Contrasting Fact Hook',
    category: 'Opening Hooks',
    difficulty: 'Intermediate',
    context: 'Introducing a presentation on digital habits.',
    beforeText:
        'Cell phones are used a lot by people every single day and can be distracting during work or study.',
    afterText:
        'We unlock our phones roughly once every ten minutes we are awake. That means our focus is reset nearly a hundred times a day—unless we design around it.',
    whyItWorks:
        'Specific, concrete framing creates instant curiosity and turns a vague claim into a vivid picture.',
    tags: ['opening', 'fact', 'contrast', 'focus'],
  ),
  SpeechExample(
    id: 'ex-hook-story',
    title: 'Drop-In Moment Hook',
    category: 'Opening Hooks',
    difficulty: 'Advanced',
    context: 'Speaking about overcoming fear of public speaking.',
    beforeText:
        'A few years ago I used to be really nervous when giving presentations, but over time I got better at it.',
    afterText:
        'Three minutes before my first keynote, I locked myself in the hallway stairwell and forgot my own opening sentence. What saved me was a single breath and a sticky note.',
    whyItWorks:
        'Starting inside a tense moment sparks empathy immediately and makes the audience eager to hear what happened next.',
    tags: ['opening', 'story', 'tension', 'anxiety'],
  ),
  SpeechExample(
    id: 'ex-trans-problem-solution',
    title: 'Problem-to-Solution Bridge',
    category: 'Transitions',
    difficulty: 'Beginner',
    context: 'Moving from challenges to practical recommendations.',
    beforeText:
        'Okay, next slide. Now I will show you the solutions we came up with.',
    afterText:
        'So those are the three bottlenecks slowing down our meetings. Now, what does a calmer, shorter meeting actually look like in practice?',
    whyItWorks:
        'It recaps the prior section in half a sentence and uses a natural question to pull listeners forward.',
    tags: ['transition', 'signpost', 'question'],
  ),
  SpeechExample(
    id: 'ex-trans-callback',
    title: 'Linking Back to a Story',
    category: 'Transitions',
    difficulty: 'Intermediate',
    context: 'Connecting a personal anecdote to data.',
    beforeText:
        'Anyway, moving on to the research part of the presentation.',
    afterText:
        'That missed deadline felt like a one-off mistake at the time—until we looked at the quarterly numbers and saw the same pattern everywhere.',
    whyItWorks:
        'It seamlessly connects emotion (story) to logic (evidence) without sounding scripted.',
    tags: ['transition', 'data', 'story'],
  ),
  SpeechExample(
    id: 'ex-trans-pause',
    title: 'Contrast Pivot',
    category: 'Transitions',
    difficulty: 'Intermediate',
    context: 'Shifting from a common myth to the real insight.',
    beforeText:
        'Another thing people think is that longer speeches are better, which is not true.',
    afterText:
        'Most of us assume confidence comes from speaking faster and covering more ground. [Pause 2 seconds] The best speakers do the opposite.',
    whyItWorks:
        'Pairing a short pivot with a silent pause builds anticipation and highlights the core lesson.',
    tags: ['transition', 'pause', 'contrast'],
  ),
  SpeechExample(
    id: 'ex-story-show',
    title: 'Show, Do Not Just Tell',
    category: 'Storytelling',
    difficulty: 'Beginner',
    context: 'Describing a nerve-wracking moment in a story.',
    beforeText:
        'When the microphone stopped working, I felt very stressed and panicked.',
    afterText:
        'The mic cut out mid-sentence. For two long seconds the only sound in the room was the hum of the projector—and my own racing pulse.',
    whyItWorks:
        'Sensory details let the audience feel the tension themselves instead of just being told how you felt.',
    tags: ['storytelling', 'detail', 'emotion'],
  ),
  SpeechExample(
    id: 'ex-story-lesson',
    title: 'Tight Lesson Landing',
    category: 'Storytelling',
    difficulty: 'Intermediate',
    context: 'Ending an anecdote in a team talk.',
    beforeText:
        'So yeah, that is basically what happened on that project. It was pretty crazy.',
    afterText:
        'That afternoon taught me a rule I still use today: prepare your message clearly before you ever polish a slide.',
    whyItWorks:
        'Every story needs a clear payoff so the audience immediately understands why you shared it.',
    tags: ['storytelling', 'takeaway', 'lesson'],
  ),
  SpeechExample(
    id: 'ex-close-action',
    title: 'Single Clear Call-to-Action',
    category: 'Closing Calls-to-Action',
    difficulty: 'Beginner',
    context: 'Wrapping up a workshop or classroom talk.',
    beforeText:
        'That is all I have for today. Thanks for listening, any questions?',
    afterText:
        'Before tonight ends, pick one habit from today and try it for five minutes tomorrow morning. Small reps beat perfect plans every time. Thank you.',
    whyItWorks:
        'It replaces an apologetic ending with a specific, achievable action and finishes cleanly.',
    tags: ['closing', 'cta', 'action'],
  ),
  SpeechExample(
    id: 'ex-close-echo',
    title: 'Full-Circle Closing Echo',
    category: 'Closing Calls-to-Action',
    difficulty: 'Advanced',
    context: 'Ending a talk that began with a story or question.',
    beforeText:
        'In conclusion, public speaking is important and everyone should practice it more.',
    afterText:
        'Remember that hallway stairwell where I forgot my opening line? Next time you step up to speak, take that same steady breath—and remember the room wants you to succeed.',
    whyItWorks:
        'Calling back to the opening image creates emotional completeness and makes the talk feel crafted.',
    tags: ['closing', 'callback', 'echo'],
  ),
  SpeechExample(
    id: 'ex-impromptu-prep',
    title: 'PREP Answer on Remote Work',
    category: 'Impromptu Responses',
    difficulty: 'Beginner',
    context: 'Asked unexpectedly: "Do you prefer working alone or in a group?"',
    beforeText:
        'Um, I guess both are good, it kind of depends on the day and what we are doing, yeah.',
    afterText:
        'I prefer starting in a group and finishing solo. Brainstorming together sparks better ideas early on, while quiet focus helps execute cleanly. On my last project, a 20-minute huddle saved hours of solo guesswork. So combining both gives the best result.',
    whyItWorks:
        'Follows Point -> Reason -> Example -> Point cleanly so the answer sounds structured even without preparation.',
    tags: ['impromptu', 'prep', 'structure'],
  ),
  SpeechExample(
    id: 'ex-impromptu-opinion',
    title: 'Concise Meeting Opinion',
    category: 'Impromptu Responses',
    difficulty: 'Intermediate',
    context: 'Asked to share feedback on a tight timeline.',
    beforeText:
        'Well, there are a lot of things to consider, like budget and timing and everything, so maybe we should think about it more.',
    afterText:
        'I recommend launching a small pilot next week. It reduces risk while giving us real user feedback quickly. Once we review two days of results, we can decide whether to scale.',
    whyItWorks:
        'Leads with a clear recommendation, names the benefit, and proposes a safe next step.',
    tags: ['impromptu', 'concise', 'feedback'],
  ),
  SpeechExample(
    id: 'ex-qa-unknown',
    title: 'Honest "I Do Not Know" Response',
    category: 'Handling Q&A',
    difficulty: 'Beginner',
    context: 'When an audience member asks for a number you do not have.',
    beforeText:
        'Uh, I am not really sure, maybe around forty or fifty percent? Do not quote me on that.',
    afterText:
        'Great question—I do not want to guess the exact figure. I will verify the number right after this session and share it with the group by email.',
    whyItWorks:
        'Protects credibility by avoiding guesswork while showing confidence and follow-through.',
    tags: ['qa', 'honesty', 'credibility'],
  ),
  SpeechExample(
    id: 'ex-qa-bridge',
    title: 'Bridging a Challenging Question',
    category: 'Handling Q&A',
    difficulty: 'Advanced',
    context: 'Handling a skeptical question about your proposal.',
    beforeText:
        'No, that is actually not true because we already checked it and it works fine.',
    afterText:
        'I appreciate you raising that risk—timeline pressure is real. We accounted for it by keeping phase one focused on the core feature, which lets us test early before committing extra resources.',
    whyItWorks:
        'Validates the questioner first to lower defensiveness, then answers calmly with evidence.',
    tags: ['qa', 'bridging', 'composure'],
  ),
  SpeechExample(
    id: 'ex-body-opener',
    title: 'Grounded Opening Stance',
    category: 'Opening Hooks',
    difficulty: 'Beginner',
    context: 'Stepping up to the front of a classroom or meeting room.',
    beforeText:
        '[Walks in fast, starts talking while still shuffling notes] Okay so hi everyone, let us get started quickly.',
    afterText:
        '[Steps to center, plants both feet, looks at one person, smiles, pauses 2 seconds] Good morning. Here is the one idea worth keeping from today.',
    whyItWorks:
        'Stillness before speaking projects calm authority and immediately quiets the room.',
    tags: ['body-language', 'posture', 'pause', 'opening'],
  ),
  SpeechExample(
    id: 'ex-pace-keyline',
    title: 'Slowing Down for the Key Line',
    category: 'Transitions',
    difficulty: 'Intermediate',
    context: 'Delivering the core takeaway after sharing background details.',
    beforeText:
        'So after reviewing all the data from last quarter it turned out the main issue was actually unclear ownership and we need to fix that right away.',
    afterText:
        'We looked at every missed deadline from last quarter. [Slows down, drops pitch slightly] The real bottleneck was not effort. [Pause 2 seconds] It was unclear ownership.',
    whyItWorks:
        'Shortening sentences and slowing pace forces the listener to lean in and remember the exact phrase.',
    tags: ['pacing', 'pause', 'emphasis', 'delivery'],
  ),
  SpeechExample(
    id: 'ex-body-gestures',
    title: 'Purposeful Contrast Gestures',
    category: 'Storytelling',
    difficulty: 'Intermediate',
    context: 'Comparing two choices or a before-and-after outcome onstage.',
    beforeText:
        '[Hands stay tucked in pockets] On one hand you can memorize a script, or on the other hand you can practice bullet points.',
    afterText:
        '[Extends left palm] Memorizing a script breaks the moment you forget a word. [Extends right palm] Practicing three bullet points keeps you natural and adaptable.',
    whyItWorks:
        'Visually placing contrasting ideas on left and right helps the audience picture the choice instantly.',
    tags: ['body-language', 'gestures', 'contrast'],
  ),
];
