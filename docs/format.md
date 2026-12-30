# The format of a course

A course is a set of YAML files. A person can read and correct them, and a program can check them. The schemas in [schema/](../schema) say which fields a file can have. This page says why the files look like this.

## A pair is a join of two languages

A pair is a language to learn and a language that the learner speaks, as Vietnamese for English speakers. With 200 languages there are 39,800 pairs. Nobody can write that many courses, so nobody writes a course for a pair.

Each language points to one shared core. The word `trà` says `means: [tea]`, and `tea` is an idea in the core. The English texts say what `tea` is for an English reader, and the Chinese texts say it for a Chinese reader. The program `lhb join` puts the parts together:

```text
languages/vi/units/a1-u03.yaml          trà      means: [tea]
core/topics/order-food.yaml             tea      (for writers)
languages/en/texts/topics/order-food.yaml        tea: tea
languages/zh/texts/topics/order-food.yaml        tea: 茶
```

So the work grows with the number of languages, and not with the number of pairs. A new language to learn is open to all groups of learners on the first day. A new group of learners gets all languages when its texts are written one time.

## The files

| File | Schema | Content |
| --- | --- | --- |
| `core/points.yaml` | [points](../schema/points.json) | Points of grammar with their possible values, kinds of sounds, notes about answers, and names for the places in a pattern |
| `core/topics/<topic>.yaml` | [topic](../schema/topic.json) | The ideas, the messages, the situations and the task of one topic |
| `languages/<code>/language.yaml` | [language](../schema/language.json) | The rules of the language: letters, spaces, marks, readings, and its value for each point of grammar |
| `languages/<code>/sounds.yaml` | [sounds](../schema/sounds.json) | The sounds that need practice |
| `languages/<code>/plan.yaml` | [plan](../schema/plan.json) | The units of each level, and the people of the story |
| `languages/<code>/units/<unit>.yaml` | [unit](../schema/unit.json) | One unit: words, patterns, sentences, questions with answers, scene, story, task |
| `languages/<code>/texts/course.yaml` | [texts-course](../schema/texts-course.json) | For learners who speak this language: the title of a course and the names of the languages |
| `languages/<code>/texts/points.yaml` | [texts-points](../schema/texts-points.json) | For these learners: the explanations of grammar, sounds and notes, and the words for the names |
| `languages/<code>/texts/topics/<topic>.yaml` | [texts-topic](../schema/texts-topic.json) | For these learners: one text for each idea, message and situation |
| `pairs/<pair>/course.yaml` | [course](../schema/course.json) | Optional: better texts for one pair |
| `pairs/<pair>/units/<unit>.yaml` | [pair-unit](../schema/pair-unit.json) | Optional: better texts, common mistakes and a note about culture for one pair |
| `shared/answers.yaml` | [answers](../schema/answers.json) | Sets of words that many answers use |
| `retired.csv` | none | Ids that are no longer in use |

The folder `texts/` is only there for a language whose speakers are learners. At this time these are English, Vietnamese and Chinese.

## A language knows nothing about the learner

A unit of Vietnamese has no word of English in a field that a learner sees. It points to the core with ids. So all groups of learners use the same sentences, the same audio and the same stories.

The texts for learners do not name the language that they learn. The text for the point `asking-for-things.give-me` is "Say `give`, then the word for you, then the thing", and it is correct for each language that has this value.

## The core

The core has ids and a short text in English for writers. A learner never sees this text.

| Record | Example | Who points to it |
| --- | --- | --- |
| Idea | `tea` | `means` of a word. A word can have two or three ideas, and the main one is first |
| Message | `tea-please` | `says` of a sentence |
| Situation | `tea-from-older-seller` | `asks` of a question |
| Point of grammar | `asking-for-things` | `point` of a pattern, and `grammar` in `language.yaml` |
| Kind of sound | `flat-u` | `point` of a sound, and `has_sounds` in `language.yaml` |
| Note | `you-give` | `:: you-give` in an answer |

An idea is a meaning and not an English word. The English word `you` is one word, and Vietnamese has many words for it. So the core has the ideas `you`, `younger-person` and `older-man`. When two languages divide a meaning in different ways, make two ideas. An idea stands in one topic only, and all other topics can use it.

A text for an idea can have a remark in parentheses, as `or (in a question)`. The word list shows the remark, and the text under a sentence leaves it out.

## What the program finds without a writer

The program compares the two files `language.yaml` of a pair. It finds:

- the points of grammar in which the two languages differ. The learner reads the rule of the new language and the rule of their own language.
- the sounds that are hard. A sound is hard when `has_sounds` of the learner's language does not have its kind.
- the text under each word of a sentence.
- the state of the course. It is the lower state of the two sides.
- the texts that are missing. `lhb status` shows them.

## Extra texts for one pair

Some help is only correct for one pair. A Chinese reader learns the Vietnamese word `trà` faster with a remark that `茶` is the same old word. Such a text goes into `pairs/vi-from-zh/`. Each field there is optional, and it stands in the place of the shared text or adds to it. `contrast` explains a frequent mistake of these learners, `mistakes` adds a known wrong answer to a question, and `culture` is a short note.

Do not copy a shared text into a pair. If the shared text is not good, correct the shared text, and all pairs become better.

## The rules of a language are data

Vietnamese has tone marks, Chinese has no spaces, and Japanese has three scripts. No program has a rule for one of these languages. Each program reads `language.yaml` and does what the fields say. For example, `spaces: none` tells the answer check to ignore spaces, and `typo_from: 5` tells it to forgive one wrong letter in a word of five letters or more.

If your language needs a rule that no field can express, open an issue and give three sentences that go wrong. The new field gets a name that says what it does, and not the name of the language.

## Names in brackets

A pattern has places, as `cho + [person] + [thing]`. A contrast of sounds can need a name too, as `[short]` and `[long]`. The name between `[` and `]` is an id from the group `terms` of `core/points.yaml`. Each group of learners has its own words for these ids, so a Vietnamese reader does not see an English word there. Use an id again when you can. A new id needs one short text in each folder of texts. A single letter, as `[A]`, is not an id and stays as it is.

## Ids

| Kind | Example |
| --- | --- |
| Word | `vi.w.ca-phe` |
| Pattern | `vi.p.cho-request` |
| Sound | `vi.s.a-aa` |
| Unit | `a1-u03` |
| Sentence | `vi-a1-u03-s02`, or `vi-a1-u03-x01` for a sentence that is only in the story |
| Question | `vi-a1-u03-q01` |
| Idea, message, situation, point, note, name in brackets | `tea-please`, with small letters, numbers and `-` |

An id never changes and is never used again, because the progress of a learner points to it. When a record goes away, its id goes to `retired.csv` with the reason.

## Words of a sentence

A sentence has its text and the list of its words. The list gives the borders of the words, because Chinese and Japanese do not write them and Vietnamese has words of two syllables. A program finds the record of each word by its text or by one of its `forms`. If two records have the same text, `uses` says which one is right.

A word belongs to the unit that teaches it. If an example needs a word of an earlier unit that is not written yet, the word has the field `unit` with that number, and it does not count as new.

## Readings

A reading helps a person to read the text: pinyin for Chinese, kana for Japanese. A sentence has one reading for each word of its list. A person writes the readings or corrects them, because a program cannot know which reading of `行` or `今日` is right.

## The states

| State | Meaning | Who sets it |
| --- | --- | --- |
| `draft` | Somebody or some program wrote it | anybody |
| `checked` | All checks pass | anybody, when `lhb check` finds no errors |
| `read` | A named native reader has read it. For a language with `read_by: expert`, a named expert has read it | the reader |
| `heard` | A native listener, or an expert for such a language, has heard the audio | the listener |
| `tried` | Five or more learners have used it, and their problems are solved | the editor |

The state at the top of a file is the state of all its records. A pair has the lower state of the unit and the texts for its learners. A record can have its own state. The app and the site show a unit to learners only from `read` on. When you change a text, its state goes back to `checked`.

## Languages with few or no native speakers

Latin has no native speakers, and Esperanto has few. A small language can still have a very good course. Three fields help:

- `read_by: expert` in `language.yaml` says that a teacher or another expert reads the units, because no native reader can do it.
- `evidence_needed: true` in `language.yaml` says that each word must show where it exists. The word then has the field `evidence`, as `Lewis and Short, vinum`.
- `made: built` or `made: new` in a word tells the learner that people made this word later. A word with neither value is in the evidence as it stands.

The texts for learners still need a native reader of the language that the learner speaks.

## The source of a text

`source: own` is the default. A text from an open source needs `source`, `licence` and `credit`. A text without a clear licence, or under a licence with NC or ND, cannot come in. Our own text is under CC BY-SA 4.0 ([LICENSE](../LICENSE)).

## Limits

| Limit | Value at level A1 |
| --- | --- |
| New words in a unit | 35 |
| New patterns in a unit | 4 |
| Words in a sentence | 12 |
| Words in a story that the learner does not know | 5 |
| Answers of one grammar | 5,000 |
