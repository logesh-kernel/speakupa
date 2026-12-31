import 'package:material_ui/material_ui.dart';

import '../models/lesson.dart';

const List<Lesson> kAllLessons = [
  // ── Category 1: Confidence & Presence ──────────────────────────────────────
  Lesson(
    number: 1,
    category: SpeakingCategory.confidence,
    title: 'Overcoming Stage Fright',
    description: 'Calm your nerves with simple breathing and a steady stance.',
    durationMinutes: 4,
    icon: Icons.self_improvement_rounded,
    objective: 'Turn pre-speech anxiety into calm, focused energy before your first word.',
    sections: [
      LessonSection(
        heading: 'Why nervousness is normal',
        bullets: [
          'Butterflies mean you care about doing well—not that you are unprepared.',
          'The audience wants you to succeed; they rarely notice small nerves.',
          'Reframe "I am scared" as "I am excited to share this."',
        ],
      ),
      LessonSection(
        heading: 'The 4-4-4-4 Box Breathing reset',
        bullets: [
          'Breathe in slowly through your nose for 4 seconds.',
          'Hold gently for 4 seconds with relaxed shoulders.',
          'Exhale steadily through your mouth for 4 seconds, then pause for 4 seconds.',
          'Repeat 3 times right before stepping up to speak.',
        ],
        tip: 'Drop your shoulders and unclench your jaw on every exhale.',
      ),
    ],
    doList: [
      'Take 3 slow breaths before you begin.',
      'Arrive early to get comfortable with the room.',
      'Focus on helping one friendly listener.',
    ],
    dontList: [
      'Apologize for being nervous at the start.',
      'Rush straight into your first sentence.',
      'Try to memorize every single word like a robot.',
    ],
    practiceExercise: 'Stand up, do 2 rounds of 4-4-4-4 breathing, pause for 2 seconds, and calmly introduce yourself in 20 seconds.',
    quiz: [
      QuizQuestion(
        question: 'What is the best mental reframe for stage fright?',
        options: [
          'Try to hide all feelings completely',
          'Say "I am excited to share this"',
          'Apologize to the audience first',
        ],
        correctIndex: 1,
        explanation: 'Both nerves and excitement share similar physical energy; reframing shifts your focus toward sharing value.',
      ),
      QuizQuestion(
        question: 'How many seconds per step are used in Box Breathing?',
        options: ['2 seconds', '4 seconds', '8 seconds'],
        correctIndex: 1,
        explanation: 'Inhale 4s, hold 4s, exhale 4s, hold 4s—simple and effective for slowing your heart rate.',
      ),
    ],
  ),
  Lesson(
    number: 2,
    category: SpeakingCategory.confidence,
    title: 'Posture, Presence & Eye Contact',
    description: 'Stand tall, move with purpose, and connect with every corner.',
    durationMinutes: 5,
    icon: Icons.accessibility_new_rounded,
    objective: 'Project quiet confidence with grounded posture, open gestures, and warm eye contact.',
    sections: [
      LessonSection(
        heading: 'Grounded posture & hands',
        bullets: [
          'Plant both feet shoulder-width apart with balanced weight.',
          'Keep your chest open and head level—avoid locking your knees.',
          'Rest hands comfortably near waist height when not gesturing.',
        ],
      ),
      LessonSection(
        heading: 'The triangle eye-contact rule',
        bullets: [
          'Mentally divide the room into Left, Center, and Right zones.',
          'Hold warm eye contact with one person for 2–3 seconds per sentence.',
          'On video calls, look straight at the camera lens during key points.',
        ],
        tip: 'Purposeful stillness looks far more confident than constant pacing.',
      ),
    ],
    doList: [
      'Smile naturally as you greet the audience.',
      'Use open-palm gestures around chest height.',
      'Move only when transitioning to a new idea.',
    ],
    dontList: [
      'Cross your arms or hide hands in pockets.',
      'Sway back and forth or pace continuously.',
      'Read off the screen with your back to listeners.',
    ],
    practiceExercise: 'Record or mirror a 30-second intro while keeping feet planted and switching eye contact smoothly across 3 imaginary zones.',
    quiz: [
      QuizQuestion(
        question: 'How long should you hold eye contact with one listener?',
        options: [
          'Quickly scan in under half a second',
          'About 2 to 3 seconds (one thought)',
          'Stare for an entire minute',
        ],
        correctIndex: 1,
        explanation: 'Holding eye contact for one short sentence creates genuine connection without feeling awkward.',
      ),
      QuizQuestion(
        question: 'When is the best time to move across the speaking area?',
        options: [
          'Constantly while talking',
          'When transitioning to a new point',
          'Whenever you feel unsure',
        ],
        correctIndex: 1,
        explanation: 'Intentional movement reinforces structure and keeps the audience attentive.',
      ),
    ],
  ),

  // ── Category 2: Voice & Delivery ───────────────────────────────────────────
  Lesson(
    number: 3,
    category: SpeakingCategory.voice,
    title: 'Vocal Clarity, Pace & Pauses',
    description: 'Find your ideal speaking speed and use calm 2-second pauses.',
    durationMinutes: 5,
    icon: Icons.record_voice_over_rounded,
    objective: 'Speak at a clear, listener-friendly pace and use silence to emphasize key points.',
    sections: [
      LessonSection(
        heading: 'Finding your sweet-spot pace',
        bullets: [
          'Aim for 120–150 words per minute—slightly slower than excited chatting.',
          'Articulate the ends of words clearly so listeners never strain.',
          'Slow down slightly when sharing numbers, names, or big takeaways.',
        ],
      ),
      LessonSection(
        heading: 'The power of the 2-second pause',
        bullets: [
          'Pause right before an important point to build anticipation.',
          'Pause right after a big idea so the audience can absorb it.',
          'Pauses give you calm space to breathe and think ahead.',
        ],
        tip: 'What feels like a long silence to you sounds thoughtful and polished to your listeners.',
      ),
    ],
    doList: [
      'Pause after major headings or questions.',
      'Project from your diaphragm—not your throat.',
      'Take quiet, steady breaths at commas and periods.',
    ],
    dontList: [
      'Race through slides to finish early.',
      'Mumble or swallow the last word of sentences.',
      'Fear a brief quiet moment.',
    ],
    practiceExercise: 'Read any 3-sentence paragraph aloud at a relaxed pace, counting "one, two" silently between every sentence.',
    quiz: [
      QuizQuestion(
        question: 'What is a comfortable public speaking pace for most audiences?',
        options: ['80–90 WPM', '120–150 WPM', '190–220 WPM'],
        correctIndex: 1,
        explanation: '120–150 WPM feels natural, clear, and easy for listeners of all ages to follow.',
      ),
      QuizQuestion(
        question: 'Why should you pause right after making a key point?',
        options: [
          'So listeners have time to absorb the idea',
          'To make the speech longer',
          'To check your phone quickly',
        ],
        correctIndex: 0,
        explanation: 'A brief pause lets the message sink in and signals that the point matters.',
      ),
    ],
  ),
  Lesson(
    number: 4,
    category: SpeakingCategory.voice,
    title: 'Eliminating Filler Words',
    description: 'Spot "um", "uh", and "like" and replace them with clean silence.',
    durationMinutes: 4,
    icon: Icons.graphic_eq_rounded,
    objective: 'Build awareness of your personal filler words and swap them for confident pauses.',
    sections: [
      LessonSection(
        heading: 'Why we use fillers',
        bullets: [
          'Fillers happen when our mouth moves faster than our thoughts.',
          'Common culprits include "um", "uh", "like", "basically", and "you know".',
          'Replacing just one filler with silence immediately boosts credibility.',
        ],
      ),
      LessonSection(
        heading: 'The 3-step cleanup method',
        bullets: [
          'Identify your top 2 filler words using the Practice tab Filler Counter.',
          'Pause briefly whenever you feel the urge to fill silence.',
          'Finish each sentence with a downward pitch instead of trailing off.',
        ],
        tip: 'You do not need zero fillers overnight—aim to cut them in half each week.',
      ),
    ],
    doList: [
      'Close your lips gently when thinking of the next word.',
      'Practice speaking in shorter, cleaner sentences.',
      'Track one rehearsal per day with the Filler Counter.',
    ],
    dontList: [
      'Beat yourself up mid-speech if an "um" slips out.',
      'Speak faster to outrun your thoughts.',
      'End statements sounding like unsure questions.',
    ],
    practiceExercise: 'Talk for 60 seconds about your favorite hobby while tapping the Filler Counter every time you hear "um", "uh", or "like".',
    quiz: [
      QuizQuestion(
        question: 'What is the cleanest replacement for a filler word?',
        options: ['Say "actually" instead', 'A brief silent pause', 'Speed up to the next line'],
        correctIndex: 1,
        explanation: 'Clean silence sounds intentional, poised, and far more confident than filler words.',
      ),
      QuizQuestion(
        question: 'What usually triggers filler words?',
        options: [
          'Speaking faster than your thoughts form',
          'Standing with good posture',
          'Making eye contact',
        ],
        correctIndex: 0,
        explanation: 'Slowing down gives your brain time to pick the exact next phrase.',
      ),
    ],
  ),
  Lesson(
    number: 5,
    category: SpeakingCategory.voice,
    title: 'Tone, Energy & Vocal Variety',
    description: 'Avoid a flat monotone with natural pitch, volume, and warmth.',
    durationMinutes: 5,
    icon: Icons.music_note_rounded,
    objective: 'Keep listeners interested by varying your emphasis, warmth, and vocal energy.',
    sections: [
      LessonSection(
        heading: 'Three dials of an engaging voice',
        bullets: [
          'Pitch: Lift slightly for curiosity; drop gently for certainty.',
          'Volume: Speak slightly softer to draw listeners in, louder for excitement.',
          'Emphasis: Stress one power word in every important sentence.',
        ],
      ),
      LessonSection(
        heading: 'Matching tone to your message',
        bullets: [
          'Let your face reflect the emotion—a slight smile warms your vocal tone.',
          'Slow and steady for serious insights; brighter and brisk for stories.',
        ],
        tip: 'Bring 10–15% more energy than normal conversation; cameras and big rooms absorb energy.',
      ),
    ],
    doList: [
      'Underline 1–2 power words per cue card to emphasize.',
      'Match your facial expression to the feeling of your story.',
      'Stay hydrated with room-temperature water before speaking.',
    ],
    dontList: [
      'Use the exact same flat tone from start to finish.',
      'Shout to sound enthusiastic.',
      'Drink icy water right before going on stage.',
    ],
    practiceExercise: 'Say "I really want to share this idea with you" 3 times, stressing a different word each time, and notice how the meaning shifts.',
    quiz: [
      QuizQuestion(
        question: 'How does emphasizing one power word per sentence help?',
        options: [
          'It guides the audience to what matters most',
          'It makes the sentence harder to understand',
          'It replaces the need for structure',
        ],
        correctIndex: 0,
        explanation: 'Strategic stress creates natural rhythm and highlights your core takeaway.',
      ),
      QuizQuestion(
        question: 'Why bring 10–15% extra energy when presenting?',
        options: [
          'Because rooms and microphones tend to flatten natural energy',
          'So you finish speaking faster',
          'To impress people with loud volume',
        ],
        correctIndex: 0,
        explanation: 'Slight extra warmth and energy reads as natural and engaging to an audience.',
      ),
    ],
  ),

  // ── Category 3: Structure & Slides ─────────────────────────────────────────
  Lesson(
    number: 6,
    category: SpeakingCategory.structure,
    title: 'Structuring a Winning Speech',
    description: 'Build a clear Hook → Rule of 3 Points → Memorable Close.',
    durationMinutes: 6,
    icon: Icons.account_tree_rounded,
    objective: 'Organize any talk or presentation so listeners follow every point effortlessly.',
    sections: [
      LessonSection(
        heading: 'The Rule of 3 Blueprint',
        bullets: [
          'Opening (10%): Hook attention and state your one clear message.',
          'Body (80%): Group everything into 3 crisp, easy-to-remember points.',
          'Close (10%): Recap the big takeaway and end with one clear action.',
        ],
      ),
      LessonSection(
        heading: 'Smooth signposts between points',
        bullets: [
          'Use simple bridges: "First…", "That brings us to…", "Finally…"',
          'Listeners love knowing where they are in your talk.',
        ],
        tip: 'If you had to explain your talk in one sentence on a sticky note, write that sentence first.',
      ),
    ],
    doList: [
      'Limit your main message to one central idea.',
      'Use 3 clear points instead of 9 scattered facts.',
      'Signal transitions cleanly with a pause and signpost.',
    ],
    dontList: [
      'Jump straight into background details with no roadmap.',
      'Ramble past your core message with side tangents.',
      'Cram too many disconnected topics into one short talk.',
    ],
    practiceExercise: 'Pick any topic you know well and write 1 Hook + 3 bullet points + 1 Closing sentence on a single cue card.',
    quiz: [
      QuizQuestion(
        question: 'How many main points work best for a clear, memorable speech?',
        options: ['1 point only', '3 clear points', '8 to 10 points'],
        correctIndex: 1,
        explanation: 'The Rule of 3 feels complete, balanced, and easy for listeners to recall afterward.',
      ),
      QuizQuestion(
        question: 'What is a "signpost" in a presentation?',
        options: [
          'A short phrase like "First" or "Next" that guides the audience',
          'A long paragraph on a slide',
          'Reading your speaker notes word for word',
        ],
        correctIndex: 0,
        explanation: 'Signposts act like road markers so listeners never feel lost.',
      ),
    ],
  ),
  Lesson(
    number: 7,
    category: SpeakingCategory.structure,
    title: 'Strong Openings & Closes',
    description: 'Grab attention fast and finish with a clear call to action.',
    durationMinutes: 5,
    icon: Icons.flag_rounded,
    objective: 'Replace boring openings and awkward endings with memorable bookends.',
    sections: [
      LessonSection(
        heading: '3 openings that hook immediately',
        bullets: [
          'A relatable question: "Have you ever forgotten what to say right when it mattered?"',
          'A short story: Drop listeners into a vivid 20-second moment.',
          'A surprising fact: Share one clear number that sparks curiosity.',
        ],
      ),
      LessonSection(
        heading: 'Ending with strength',
        bullets: [
          'Circle back to your opening story or question for a neat finish.',
          'Give one simple next step or memorable closing line.',
          'Pause, smile, and say "Thank you" clearly—no trailing off.',
        ],
        tip: 'Memorize your first 15 seconds and last 15 seconds word for word; keep the middle natural.',
      ),
    ],
    doList: [
      'Open with a hook before thanking everyone for coming.',
      'Rehearse your final sentence until it feels effortless.',
      'Hold a confident smile for 1 second after your closing word.',
    ],
    dontList: [
      'Open with "Um, today I am going to talk about..."',
      'End with "So yeah, that is basically all I had."',
      'Introduce brand-new topics during your conclusion.',
    ],
    practiceExercise: 'Write two different 15-second openings for the same topic—one question and one mini-story—and say both aloud.',
    quiz: [
      QuizQuestion(
        question: 'Which parts of a speech are most helpful to memorize cleanly?',
        options: [
          'Every single word of the entire talk',
          'Your first 15 seconds and last 15 seconds',
          'Only the slide titles',
        ],
        correctIndex: 1,
        explanation: 'Strong, well-rehearsed bookends give you instant confidence at the start and a polished finish.',
      ),
      QuizQuestion(
        question: 'Which closing sounds strongest?',
        options: [
          '"So yeah, that is pretty much it."',
          '"Try pausing for two seconds today—and watch how calm you feel. Thank you."',
          '"Sorry if I went a little fast."',
        ],
        correctIndex: 1,
        explanation: 'It gives a clear takeaway, ends on a confident beat, and invites immediate action.',
      ),
    ],
  ),
  Lesson(
    number: 8,
    category: SpeakingCategory.structure,
    title: 'Designing Clean, Neat Slides',
    description: 'Keep one idea per slide with big text and zero clutter.',
    durationMinutes: 5,
    icon: Icons.slideshow_rounded,
    objective: 'Design visual, readable slides that support your voice instead of competing with it.',
    sections: [
      LessonSection(
        heading: 'The neat-slide checklist',
        bullets: [
          'One core idea per slide—add another slide rather than crowding one.',
          'Use big, readable fonts (24pt+ for body, 36pt+ for headlines).',
          'Leave generous blank space so eyes know where to look instantly.',
        ],
      ),
      LessonSection(
        heading: 'Visuals over walls of text',
        bullets: [
          'Swap paragraphs for 3 short bullets (under 7 words each).',
          'Keep colors consistent: 1 main color, 1 accent, clean background.',
          'Use high-contrast charts or single clear images to explain concepts.',
        ],
        tip: 'If the audience can read your entire slide in 3 seconds, they will stay focused on you.',
      ),
    ],
    doList: [
      'Use crisp high-contrast text on clean backgrounds.',
      'Limit each slide to 1 main visual or 3 short bullets.',
      'Test slide readability from the back of the room.',
    ],
    dontList: [
      'Paste full paragraphs from your script onto slides.',
      'Mix 5 different fonts and flashy animations.',
      'Read your slides out loud word for word.',
    ],
    practiceExercise: 'Take a cluttered slide or note and rewrite it into 1 short headline plus 3 crisp bullets of 6 words or fewer.',
    quiz: [
      QuizQuestion(
        question: 'How many core ideas belong on a neat presentation slide?',
        options: ['One clear idea', 'Three unrelated ideas', 'As much as fits on screen'],
        correctIndex: 0,
        explanation: 'One idea per slide eliminates clutter and makes your message effortless to follow.',
      ),
      QuizQuestion(
        question: 'What happens when a slide contains a full paragraph of text?',
        options: [
          'Listeners read the slide and stop listening to you',
          'Everyone remembers every word better',
          'It makes your delivery faster',
        ],
        correctIndex: 0,
        explanation: 'People cannot comfortably read dense text and listen to a speaker at the same time.',
      ),
    ],
  ),

  // ── Category 4: Connection & Mastery ───────────────────────────────────────
  Lesson(
    number: 9,
    category: SpeakingCategory.connection,
    title: 'Storytelling & Engagement',
    description: 'Turn dry facts into relatable stories your audience remembers.',
    durationMinutes: 6,
    icon: Icons.auto_stories_rounded,
    objective: 'Connect emotionally and keep attention high with simple, relatable storytelling.',
    sections: [
      LessonSection(
        heading: 'The 3-beat mini-story formula',
        bullets: [
          'Situation: Where and when did this happen?',
          'Challenge: What went wrong or felt difficult?',
          'Shift: What changed, and what lesson did you learn?',
        ],
      ),
      LessonSection(
        heading: 'Simple ways to involve any audience',
        bullets: [
          'Ask a quick show-of-hands question ("Who here has…").',
          'Use concrete, everyday analogies to simplify technical ideas.',
          'Keep stories under 60 seconds so they serve your main point.',
        ],
        tip: 'Facts inform; simple human stories make people care and remember.',
      ),
    ],
    doList: [
      'Share real, brief moments—even small everyday wins or lessons.',
      'Include one vivid detail (a sight, sound, or short quote).',
      'Tie every story straight back to your lesson.',
    ],
    dontList: [
      'Tell long rambling stories with no clear takeaway.',
      'List data after data without human context.',
      'Forget to look at the audience while storytelling.',
    ],
    practiceExercise: 'Tell a 45-second story using Situation → Challenge → Shift about a small mistake that taught you something useful.',
    quiz: [
      QuizQuestion(
        question: 'What are the 3 beats of a tight mini-story?',
        options: [
          'Title, Index, Appendix',
          'Situation, Challenge, Shift',
          'Problem, Problem, End',
        ],
        correctIndex: 1,
        explanation: 'This simple arc creates instant momentum and lands cleanly on a useful lesson.',
      ),
      QuizQuestion(
        question: 'What is a quick way to engage an audience mid-talk?',
        options: [
          'Ask a relatable show-of-hands question',
          'Turn off all lights and read silently',
          'Speak without looking up',
        ],
        correctIndex: 0,
        explanation: 'A quick interactive prompt resets attention and makes listeners feel included.',
      ),
    ],
  ),
  Lesson(
    number: 10,
    category: SpeakingCategory.connection,
    title: 'Handling Q&A & Final Rehearsal',
    description: 'Answer tough questions with poise and run your final checklist.',
    durationMinutes: 7,
    icon: Icons.verified_rounded,
    objective: 'Navigate audience questions calmly and complete a full rehearsal like a pro.',
    sections: [
      LessonSection(
        heading: 'The L-P-R-A method for Q&A',
        bullets: [
          'Listen fully without interrupting.',
          'Pause for 2 seconds—it shows respect and composure.',
          'Reframe briefly so the whole room hears the question.',
          'Answer concisely in 20–45 seconds, then check if it helped.',
        ],
      ),
      LessonSection(
        heading: 'Your final rehearsal checklist',
        bullets: [
          'Run one full timed practice from opening greeting to "Thank you".',
          'Check slides, fonts, clicker, audio, and backup copy.',
          'End Q&A with a crisp 1-sentence recap so your talk closes strong.',
        ],
        tip: 'If you do not know an answer, say honestly: "Great question—let me double-check and follow up with you right after."',
      ),
    ],
    doList: [
      'Thank the person for a thoughtful question.',
      'Repeat or summarize the question for the room.',
      'Always finish your Q&A with a brief strong takeaway.',
    ],
    dontList: [
      'Guess or make up facts when unsure.',
      'Get defensive about challenging questions.',
      'Ramble for 5 minutes on a single answer.',
    ],
    practiceExercise: 'Pick a tough question ("What if this fails?" or "Why should we care?") and deliver a calm 30-second L-P-R-A answer.',
    quiz: [
      QuizQuestion(
        question: 'What does it mean to "Reframe" a question during Q&A?',
        options: [
          'Repeat or summarize it briefly so the whole room hears clearly',
          'Ignore the question completely',
          'Ask the audience to answer it instead',
        ],
        correctIndex: 0,
        explanation: 'Reframing buys a moment to think and keeps every listener included.',
      ),
      QuizQuestion(
        question: 'What is the best reply when you genuinely do not know an answer?',
        options: [
          'Make up a confident guess',
          'Admit it calmly and offer to follow up after confirming',
          'Change the subject abruptly',
        ],
        correctIndex: 1,
        explanation: 'Honesty builds lasting trust far more than guessing ever could.',
      ),
    ],
  ),
];

List<Lesson> lessonsForCategory(SpeakingCategory category) {
  return kAllLessons.where((lesson) => lesson.category == category).toList(growable: false);
}
