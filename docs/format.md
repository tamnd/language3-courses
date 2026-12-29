# The format of a course

A course is a set of YAML files. A person can read and correct them, and a program can check them. The schemas in [schema/](../schema) say which fields a file can have. This page says why the files look like this.

## The files

| File | Schema | Content |
| --- | --- | --- |
| `languages/<code>/language.yaml` | [language](../schema/language.json) | The rules of the language: letters, spaces, marks, readings |
| `languages/<code>/sounds.yaml` | [sounds](../schema/sounds.json) | The sounds that need practice |
| `languages/<code>/plan.yaml` | [plan](../schema/plan.json) | The units of each level, and the people of the story |
| `languages/<code>/units/<unit>.yaml` | [unit](../schema/unit.json) | One unit: words, patterns, sentences, scene, story, task |
| `pairs/<pair>/course.yaml` | [course](../schema/course.json) | The title of the course, and the sounds that are hard for these learners |
| `pairs/<pair>/units/<unit>.yaml` | [pair-unit](../schema/pair-unit.json) | The same unit for one group of learners: meanings, answers, notes |
| `shared/answers.yaml` | [answers](../schema/answers.json) | Sets of words that many answers use |
| `retired.csv` | none | Ids that are no longer in use |

One unit is one file in the language and one file in each pair.

## A language knows nothing about the learner

The folder `languages/vi/` has no word of English in a field that a learner sees. The folder `pairs/vi-from-en/` has the English text, and it points to the Vietnamese text with an id. So a course for a new group of learners uses the same sentences, the same audio and the same stories.

A pair does not repeat text of the target language. There are three exceptions: an answer, a note about an answer, and an example inside an explanation.

## The rules of a language are data

Vietnamese has tone marks, Chinese has no spaces, and Japanese has three scripts. No program has a rule for one of these languages. Each program reads `language.yaml` and does what the fields say. For example, `spaces: none` tells the answer check to ignore spaces, and `typo_from: 5` tells it to forgive one wrong letter in a word of five letters or more.

If your language needs a rule that no field can express, open an issue and give three sentences that go wrong. The new field gets a name that says what it does, and not the name of the language.

## Ids

| Kind | Example |
| --- | --- |
| Word | `vi.w.ca-phe` |
| Pattern | `vi.p.cho-request` |
| Sound | `vi.s.a-aa` |
| Unit | `a1-u03` |
| Sentence | `vi-a1-u03-s02`, or `vi-a1-u03-x01` for a sentence that is only in the story |
| Question in a pair | `vi-from-en-a1-u03-q01` |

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

The state at the top of a file is the state of all its records. A record can have its own state. The app and the site show a unit to learners only from `read` on. When you change a text, its state goes back to `checked`.

## Languages with few or no native speakers

Latin has no native speakers, and Esperanto has few. A small language can still have a very good course. Three fields help:

- `read_by: expert` in `language.yaml` says that a teacher or another expert reads the units, because no native reader can do it.
- `evidence_needed: true` in `language.yaml` says that each word must show where it exists. The word then has the field `evidence`, as `Lewis and Short, vinum`.
- `made: built` or `made: new` in a word tells the learner that people made this word later. A word with neither value is in the evidence as it stands.

The meanings and explanations of a pair still need a native reader of the language that the learner speaks.

## The source of a text

`source: own` is the default. A text from an open source needs `source`, `licence` and `credit`. A text without a clear licence cannot come in.

## Limits

| Limit | Value at level A1 |
| --- | --- |
| New words in a unit | 35 |
| New patterns in a unit | 4 |
| Words in a sentence | 12 |
| Words in a story that the learner does not know | 5 |
| Answers of one grammar | 5,000 |
