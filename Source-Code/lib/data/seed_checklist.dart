import '../models/checklist_item.dart';

const List<ChecklistItem> seedChecklist = [
  // Before You Speak
  ChecklistItem(
    id: 'chk-b1',
    phase: 'Before You Speak',
    title: 'Define one core message',
    description:
        'Write down the single sentence you want listeners to remember.',
  ),
  ChecklistItem(
    id: 'chk-b2',
    phase: 'Before You Speak',
    title: 'Rehearse out loud once',
    description:
        'Speak standing up to test pacing, transitions, and breath points.',
  ),
  ChecklistItem(
    id: 'chk-b3',
    phase: 'Before You Speak',
    title: 'Time your talk with buffer',
    description: 'Aim to finish 10% early so your closing never feels rushed.',
  ),
  ChecklistItem(
    id: 'chk-b4',
    phase: 'Before You Speak',
    title: 'Check audio, slides, and water',
    description: 'Silence notifications and keep a glass of water within reach.',
  ),
  ChecklistItem(
    id: 'chk-b5',
    phase: 'Before You Speak',
    title: 'Do two rounds of box breathing',
    description: 'Inhale 4s, hold 4s, exhale 4s, hold 4s to steady your voice.',
  ),

  // Opening
  ChecklistItem(
    id: 'chk-o1',
    phase: 'Opening',
    title: 'Plant your feet & pause 2 seconds',
    description: 'Smile briefly and look at the room before your first word.',
  ),
  ChecklistItem(
    id: 'chk-o2',
    phase: 'Opening',
    title: 'Deliver a clear hook first',
    description:
        'Open with a question, fact, or vivid moment before introducing yourself.',
  ),
  ChecklistItem(
    id: 'chk-o3',
    phase: 'Opening',
    title: 'Share a quick roadmap',
    description:
        'Tell listeners briefly what they will gain in the next few minutes.',
  ),

  // During the Talk
  ChecklistItem(
    id: 'chk-d1',
    phase: 'During the Talk',
    title: 'Hold eye contact per thought',
    description: 'Look at one listener for a full phrase before shifting gaze.',
  ),
  ChecklistItem(
    id: 'chk-d2',
    phase: 'During the Talk',
    title: 'Pause instead of saying "um"',
    description:
        'Use short silent beats to transition between sections confidently.',
  ),
  ChecklistItem(
    id: 'chk-d3',
    phase: 'During the Talk',
    title: 'Vary pace and volume',
    description:
        'Slow down intentionally when delivering your most important line.',
  ),
  ChecklistItem(
    id: 'chk-d4',
    phase: 'During the Talk',
    title: 'Keep gestures open and natural',
    description:
        'Gesture between waist and chest height; avoid crossing arms or fidgeting.',
  ),

  // Closing & Q&A
  ChecklistItem(
    id: 'chk-c1',
    phase: 'Closing & Q&A',
    title: 'Summarize the core takeaway',
    description: 'Restate your main message cleanly in one memorable sentence.',
  ),
  ChecklistItem(
    id: 'chk-c2',
    phase: 'Closing & Q&A',
    title: 'End with a clear call-to-action',
    description: 'Give listeners one concrete step or thought to carry away.',
  ),
  ChecklistItem(
    id: 'chk-c3',
    phase: 'Closing & Q&A',
    title: 'Repeat audience questions aloud',
    description: 'Paraphrase questions briefly so the whole room can follow.',
  ),
  ChecklistItem(
    id: 'chk-c4',
    phase: 'Closing & Q&A',
    title: 'Close Q&A with a final line',
    description: 'After the last question, restate your core line and thank them.',
  ),
];
