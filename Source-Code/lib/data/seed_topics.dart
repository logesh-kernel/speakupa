import '../models/topic.dart';

const List<Topic> seedTopics = [
  Topic(
    id: 'topic-audience-first',
    title: 'Know Your Audience First',
    category: 'Fundamentals',
    difficulty: 'Beginner',
    readMinutes: 3,
    summary:
        'A clear talk starts with understanding what your listeners already know, care about, and need to remember.',
    keyTakeaways: [
      'Define one core message your audience should recall tomorrow.',
      'Match your vocabulary and examples to the room, not to your slides.',
      'Answer the unspoken question: "Why should I care?" in the first minute.',
    ],
    sections: [
      TopicSection(
        heading: 'The One-Sentence Anchor',
        body:
            'Before writing slides, write one sentence stating what you want listeners to think, feel, or do after your talk. Every story and data point should support that anchor.',
      ),
      TopicSection(
        heading: 'Adjusting Depth and Tone',
        body:
            'Technical peers appreciate specifics and trade-offs. Mixed or newcomer audiences benefit from analogies, plain language, and concrete everyday outcomes.',
      ),
    ],
    miniExercise:
        'Pick a topic you know well and explain why it matters in one 20-second sentence for a complete beginner.',
  ),
  Topic(
    id: 'topic-three-act-structure',
    title: 'The 3-Part Speech Blueprint',
    category: 'Structure',
    difficulty: 'Beginner',
    readMinutes: 4,
    summary:
        'Organize any presentation into a memorable Hook, a tight Body of 2–3 points, and a decisive Close.',
    keyTakeaways: [
      'Open with a hook that earns attention before introducing yourself.',
      'Limit the body to 3 main ideas so listeners can track your logic.',
      'Close with a takeaway or action—never end on "That is all."',
    ],
    sections: [
      TopicSection(
        heading: 'Opening (10–15% of time)',
        body:
            'Start with a short story, surprising fact, or relatable question. Briefly state the roadmap so the audience feels guided.',
      ),
      TopicSection(
        heading: 'Body (70–75% of time)',
        body:
            'Use the Rule of Three. For each point, state the idea, give a concrete example, and explain why it matters. Use short signposts to transition.',
      ),
      TopicSection(
        heading: 'Close (10–15% of time)',
        body:
            'Echo your opening hook to create closure, summarize the core message in one line, and leave listeners with a single clear next step.',
      ),
    ],
    miniExercise:
        'Sketch a 2-minute talk on a hobby: 1 hook line, 3 bullet points, and 1 closing call-to-action.',
  ),
  Topic(
    id: 'topic-signposting',
    title: 'Smooth Signposts & Transitions',
    category: 'Structure',
    difficulty: 'Intermediate',
    readMinutes: 3,
    summary:
        'Help your audience follow along effortlessly by verbally marking where you have been and where you are going.',
    keyTakeaways: [
      'Pause for one full beat before introducing a new section.',
      'Bridge ideas by linking the previous point to the next question.',
      'Avoid abrupt slide flips like "Next slide, please."',
    ],
    sections: [
      TopicSection(
        heading: 'Why Signposts Matter',
        body:
            'Unlike readers, listeners cannot skim back up a paragraph. Clear verbal markers reduce cognitive load and keep attention high.',
      ),
      TopicSection(
        heading: 'Simple Transition Phrases',
        body:
            'Use lines like "Now that we have seen the problem, let us look at two practical fixes" or "That brings me to the moment everything changed."',
      ),
    ],
    miniExercise:
        'Write three bridge sentences that connect two unrelated points without saying "Moving on."',
  ),
  Topic(
    id: 'topic-vocal-variety',
    title: 'Mastering Pace & Vocal Variety',
    category: 'Vocal Delivery',
    difficulty: 'Beginner',
    readMinutes: 4,
    summary:
        'Flat volume and rushed pacing tire listeners. Small shifts in speed, pitch, and volume make ideas come alive.',
    keyTakeaways: [
      'Slow down on your most important sentence instead of getting louder.',
      'Use natural pitch shifts to signal curiosity, emphasis, or conclusion.',
      'Hydrate and breathe from the diaphragm to keep your voice steady.',
    ],
    sections: [
      TopicSection(
        heading: 'The Power of Contrast',
        body:
            'A monotone voice hides structure. Speed up slightly during familiar context, then slow down sharply to spotlight a key insight.',
      ),
      TopicSection(
        heading: 'Project Without Shouting',
        body:
            'Imagine speaking to someone sitting in the very back row. Keep your chin level and breathe low into your ribs rather than lifting your shoulders.',
      ),
    ],
    miniExercise:
        'Read one sentence aloud three times: once as a secret, once as breaking news, and once as calm advice.',
  ),
  Topic(
    id: 'topic-strategic-pause',
    title: 'Replacing Filler Words with Pauses',
    category: 'Vocal Delivery',
    difficulty: 'Intermediate',
    readMinutes: 3,
    summary:
        'Words like "um", "uh", and "like" usually happen when your mouth outruns your thoughts. Silence sounds confident.',
    keyTakeaways: [
      'A 1–2 second pause feels long to you but thoughtful to the audience.',
      'Finish sentences cleanly with a downward pitch instead of trailing off.',
      'Record 60 seconds of unscripted speech to spot your top filler word.',
    ],
    sections: [
      TopicSection(
        heading: 'The Pause Reflex',
        body:
            'Whenever you feel the urge to say "um", close your lips, inhale quietly through your nose, and begin the next complete thought.',
      ),
      TopicSection(
        heading: 'Where to Pause Intentionally',
        body:
            'Pause right after a question, right before a big reveal, and immediately after delivering your main takeaway so the words land.',
      ),
    ],
    miniExercise:
        'Speak for 45 seconds about your morning routine. Every time you finish a sentence, pause silently for 2 full seconds.',
  ),
  Topic(
    id: 'topic-posture-gestures',
    title: 'Open Posture & Purposeful Gestures',
    category: 'Body Language',
    difficulty: 'Beginner',
    readMinutes: 3,
    summary:
        'Your body communicates before your first word. Grounded stance and natural gestures reinforce credibility.',
    keyTakeaways: [
      'Stand with feet shoulder-width apart and weight balanced on both feet.',
      'Gesture inside the "power box" between your waist and upper chest.',
      'Return hands to a relaxed neutral position instead of fidgeting.',
    ],
    sections: [
      TopicSection(
        heading: 'Eliminating Distracting Movement',
        body:
            'Swaying, pacing in circles, or clicking a pen draws attention away from your message. Move purposefully only when starting a new point.',
      ),
      TopicSection(
        heading: 'Matching Gestures to Meaning',
        body:
            'Count "one, two, three" on your fingers, show contrast with left and right hands, and open your palms when inviting agreement.',
      ),
    ],
    miniExercise:
        'Deliver your opening sentence in front of a mirror while keeping your feet planted and using one clear gesture.',
  ),
  Topic(
    id: 'topic-eye-contact',
    title: 'One-Person Eye Contact',
    category: 'Body Language',
    difficulty: 'Intermediate',
    readMinutes: 3,
    summary:
        'Instead of sweeping the room nervously, connect with one listener per thought to make large groups feel personal.',
    keyTakeaways: [
      'Hold eye contact with one person for a full phrase (3–5 seconds).',
      'Balance attention across left, center, and right sections of the room.',
      'On video calls, look into the camera lens when stating key lines.',
    ],
    sections: [
      TopicSection(
        heading: 'Avoiding the Windshield-Wiper Scan',
        body:
            'Quickly flicking your gaze across faces signals nervousness. Finishing a sentence with one listener builds real rapport and slows your pace.',
      ),
      TopicSection(
        heading: 'Online Presentations',
        body:
            'Place a tiny sticky note near your webcam as a visual cue when delivering your opening hook and closing takeaway.',
      ),
    ],
    miniExercise:
        'Pick 3 objects across the room. Speak one complete sentence to each object before switching your gaze.',
  ),
  Topic(
    id: 'topic-managing-nerves',
    title: 'Turning Nerves into Energy',
    category: 'Overcoming Anxiety',
    difficulty: 'Beginner',
    readMinutes: 4,
    summary:
        'Public speaking anxiety is a normal adrenaline response. Reframing it as excitement helps you stay sharp and expressive.',
    keyTakeaways: [
      'Say "I am excited" instead of "I am nervous" to reframe physical arousal.',
      'Use box breathing (4-4-4-4) to lower your heart rate before stepping up.',
      'Shift focus from "How do I look?" to "How can I help this audience?"',
    ],
    sections: [
      TopicSection(
        heading: 'Physical Reset Before You Begin',
        body:
            'Inhale for 4 seconds, hold for 4, exhale for 4, hold for 4. Two rounds calm shaky hands and steady your voice.',
      ),
      TopicSection(
        heading: 'Rehearse the First 30 Seconds',
        body:
            'Anxiety peaks right at the start. Memorizing your opening two sentences word-for-word builds instant momentum.',
      ),
    ],
    miniExercise:
        'Practice two rounds of 4-4-4-4 box breathing right now, then say your opening line out loud with a smile.',
  ),
  Topic(
    id: 'topic-impromptu-prep',
    title: 'The PREP Framework for Impromptu Talks',
    category: 'Q&A & Impromptu',
    difficulty: 'Intermediate',
    readMinutes: 3,
    summary:
        'Think clearly on your feet using Point, Reason, Example, Point—a reliable 60-second structure.',
    keyTakeaways: [
      'State your Point immediately so listeners know your stance.',
      'Give one clear Reason why that point holds true.',
      'Share a brief Example, then restate your Point to land cleanly.',
    ],
    sections: [
      TopicSection(
        heading: 'How PREP Works Under Pressure',
        body:
            'When put on the spot, most speakers ramble while searching for a conclusion. PREP forces you to lead with the conclusion and stop once you echo it.',
      ),
      TopicSection(
        heading: 'Quick Mental Check',
        body:
            'Ask yourself: What is my takeaway? Why? Where have I seen it? Repeat the takeaway.',
      ),
    ],
    miniExercise:
        'Head to the Practice tab, pick a random prompt, and answer it in 60 seconds using PREP.',
  ),
  Topic(
    id: 'topic-handling-qa',
    title: 'Answering Tough Q&A with Poise',
    category: 'Q&A & Impromptu',
    difficulty: 'Advanced',
    readMinutes: 4,
    summary:
        'Great speakers treat Q&A as a conversation—listening fully, repeating the question, and answering concisely.',
    keyTakeaways: [
      'Pause, smile, and repeat or paraphrase the question for the room.',
      'Answer in under 45 seconds so more people can participate.',
      'If you do not know, say so directly and offer how you will follow up.',
    ],
    sections: [
      TopicSection(
        heading: 'Bridge Back to Your Core Message',
        body:
            'When faced with an off-topic or challenging question, acknowledge the concern first, give a fair short answer, and connect back to the main takeaway.',
      ),
      TopicSection(
        heading: 'Keep Control of the Close',
        body:
            'After the final question, do not sit down abruptly. Spend 15 seconds restating your core message so the talk still ends strong.',
      ),
    ],
    miniExercise:
        'Imagine someone asks a question you cannot answer. Write a calm, honest 2-sentence response.',
  ),
  Topic(
    id: 'topic-rehearsal-smart',
    title: 'Smart Rehearsal Techniques',
    category: 'Fundamentals',
    difficulty: 'Intermediate',
    readMinutes: 3,
    summary:
        'Silent reading does not prepare you to speak aloud. Rehearse out loud, stand up, and focus on transitions.',
    keyTakeaways: [
      'Always practice speaking out loud—never only in your head.',
      'Rehearse the opening, key transitions, and closing twice as often.',
      'Time your run with a 10% buffer so you never rush the ending.',
    ],
    sections: [
      TopicSection(
        heading: 'The Bullet-Card Method',
        body:
            'Memorize concepts, not paragraphs. Writing only 3–4 cue words per section keeps your delivery natural and resilient if you lose your place.',
      ),
      TopicSection(
        heading: 'Two-Minute Video Check',
        body:
            'Watch yourself once with the sound off (posture & gestures) and once with your eyes closed (pace & filler words).',
      ),
    ],
    miniExercise:
        'Record a 60-second voice memo of one idea and note one thing you did well plus one small improvement.',
  ),
  Topic(
    id: 'topic-story-arc',
    title: 'Mini-Stories That Stick',
    category: 'Structure',
    difficulty: 'Advanced',
    readMinutes: 4,
    summary:
        'Data informs, but stories make people remember. Use a crisp 3-beat arc: Situation, Turning Point, Lesson.',
    keyTakeaways: [
      'Drop listeners straight into a specific moment with sensory detail.',
      'Highlight the obstacle or tension—perfect stories feel flat.',
      'End by tying the story directly back to the audience.',
    ],
    sections: [
      TopicSection(
        heading: 'Keep It Tight (45–90 Seconds)',
        body:
            'Trim extra backstory and dates that do not affect the conflict. Start as close to the turning point as possible.',
      ),
      TopicSection(
        heading: 'Show, Do Not Just Tell',
        body:
            'Instead of saying "I was embarrassed," describe the moment: "My hands gripped the podium so tight my knuckles turned white."',
      ),
    ],
    miniExercise:
        'Turn a recent mistake or surprise into a 3-sentence story: Moment, Challenge, Lesson.',
  ),
];
