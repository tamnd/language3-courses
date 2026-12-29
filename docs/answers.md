# How to write answers

One question has many correct answers. If a learner writes a correct answer and the app says that it is wrong, the learner stops trusting the app. So a writer does not write a list. A writer writes a small grammar, and the program makes the list from it.

## The marks

| Mark | Meaning | Example |
| --- | --- | --- |
| `(a \| b)` | One of these | `(coffee \| tea)` |
| `[a]` | Can be left out | `Cho em [một] trà` |
| `[a \| b]` | One of these, or nothing | `[ạ \| nhé]` |
| `{name}` | A set from `shared/answers.yaml` | `{I-polite-vi}` |
| `~` at the start | Accepted, and the learner sees a note | `~ Cho tôi trà :: word-for-older` |
| `!` at the start | A known mistake, and the learner sees a note | `! Em cho trà :: you-give` |
| `:: id` at the end | The note for this answer. Its text is in the core | `:: word-for-older` |

The parts can stand inside each other. The check removes full stops, commas, question marks and extra spaces, so you do not write them.

## An example

A question is a part of a unit. Its situation is in the core, so all learners get the same question in their own language. Here it is: "You are 29. The seller is 40. Order an iced coffee with milk."

```yaml
answers:
  - "Cho em [một] [ly | cốc] (cà phê sữa đá | nâu đá) [ạ | nhé]"
  - "~ Cho (tôi | mình) [một] [ly | cốc] (cà phê sữa đá | nâu đá) [ạ] :: word-for-older"
  - "! Em cho một cà phê sữa đá :: you-give"
right: [Cho em một cà phê sữa đá, Cho em nâu đá ạ, Cho tôi một ly cà phê sữa đá]
wrong: [Em cho một cà phê sữa đá, Cho em một trà đá, Cà phê]
```

The first line gives 36 answers. The lists `right` and `wrong` are tests: the program fails if it refuses one of `right` or accepts one of `wrong`. Use answers that a real learner writes.

The notes `word-for-older` and `you-give` are in `core/points.yaml`, and each group of learners has a text for them. Use a note again when it is correct for your language too. If a mistake comes only from speakers of one language, do not add it here. Add it to `mistakes` in the file of the pair, with its own text.

## What the learner sees

| Verdict | When | What follows |
| --- | --- | --- |
| right | The answer is in the grammar | The next question |
| right with a note | The answer is in a line with `~` | The note |
| almost | One small slip: a typo, or all marks missing in the first units | The correct text |
| wrong | All others | A hint and one more try, then the correct text and the reason |

The app names each difference: a wrong tone, a missing mark, a missing word, a wrong ending, a wrong order. It finds these from the rules in `language.yaml`. A writer adds a line with `!` only when the reason needs words.

## Limits

One grammar makes at most 5,000 answers. If yours makes more, it accepts sentences that nobody says.
