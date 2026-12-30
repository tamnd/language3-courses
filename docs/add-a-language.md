# Add a language

This guide shows how a new language comes into Language 3.0. The example is Korean. You need the language, a text editor and the program [lhb](https://github.com/tamnd/language3-agent). You do not need to write a program.

You write the language one time. The courses for all groups of learners come from it, because `lhb` joins your language with the texts that are already here.

## The steps

1. Run `lhb new language ko --name 한국어 --english Korean --iso kor --script Kore`. The program makes the folder `languages/ko/` with three files.
2. Correct the rules in `language.yaml`. Add the line `licence: CC-BY-SA-4.0`, and copy the file `LICENSE` from `languages/vi/` into your folder. Change the names of the language and of the folders in it.
3. List the sounds that need practice in `sounds.yaml`.
4. Write in `plan.yaml` what a learner can do after each unit.
5. Write one unit.
6. Run `lhb check ko` until it finds no errors.
7. Ask a native reader to read the unit.

`lhb status ko` tells you the next step at any time.

## The rules of the language

The program chooses the first values from the script. A value `?` means that a person must choose. The table explains each field.

| Field | What it says | A real value |
| --- | --- | --- |
| `schema` | The number of the format. It is always 1 | `1` |
| `code` | The short code of the language. It is also the name of the folder | `vi` |
| `name` | The name in the language itself and in English | `{own: Tiếng Việt, en: Vietnamese}` |
| `iso639_3` | The code of three letters from ISO 639-3 | Chinese: `cmn` |
| `glottocode` | Optional. The code of the language in Glottolog | Latin: `lati1261` |
| `script` | The code of the script from ISO 15924 | Japanese: `Jpan` |
| `direction` | `ltr` for a text from left to right, and `rtl` for a text from right to left | English: `ltr` |
| `spaces` | What stands between two spaces: `words`, `syllables` or `none` | Vietnamese: `syllables`. Japanese: `none` |
| `letters` | The letters that a text can have. Use `chars` for a list of letters and `blocks` for the beginnings of Unicode names | Esperanto: `{chars: abcĉdefgĝhĥijĵklmnoprsŝtuŭvz}`. Chinese: `{blocks: [CJK]}` |
| `marks` | Optional. The marks that carry meaning. `tone` and `mark` are the names of the mistakes that the app shows | Latin: `{mark: [U+0304]}`, the line above a long vowel |
| `plain` | Optional. A letter that loses its mark in another way | Vietnamese: `{đ: d}` |
| `marks_missing` | Optional. The result for an answer with no marks, and the last unit in which this rule holds | Vietnamese: `{verdict: almost, until: a1-u02}` |
| `same` | Optional. Spellings that count as equal, for parts of words in `letters` and for whole words in `words` | Esperanto: `letters: {cx: ĉ}`. English: `words: {i'm: i am}` |
| `fold` | The Unicode form for the comparison of two texts. Use `NFKC` when letters exist in a wide and in a narrow form | Japanese: `NFKC`. English: `NFC` |
| `case` | `ignore` when a capital letter does not change the answer, and `count` when it does | English: `ignore` |
| `typo_from` | One wrong letter is a typo in a word with this number of letters or more. The value 0 means that no wrong letter is a typo | English: `5`. Vietnamese: `0`, because one letter makes a new word |
| `endings` | Optional. Endings that learners forget. The app then names this mistake | English: `[s, es, ed, d, ing]` |
| `joined_by` | Optional. Signs inside a word that stay in the comparison | English: `"'"` |
| `readings` | Optional. A second text that shows how to read the first one. Each reading can say until which unit the app shows it and accepts it as an answer | Japanese: `kana: {accept_until: a1-u20}` |
| `varieties` | The varieties in the course. The first one is the main one | Vietnamese: `{south: Ho Chi Minh City, north: Hanoi}` |
| `common` | Optional. Short words that are frequent. The program uses them to find a text in the wrong language | Latin: `[et, est, in, non, ad, cum]` |
| `read_by` | Optional. `expert` for a language with few or no native speakers | Latin: `expert` |
| `licence` | The licence of our own text in this language. Each language here has the same one. The folder needs its own file `LICENSE` | `CC-BY-SA-4.0` |
| `evidence_needed` | Optional. `true` when each word must name a dictionary or a text that has it | Esperanto: `true` |
| `grammar` | One value for each point in `core/points.yaml` | Vietnamese: `describing-words: after` |
| `has_sounds` | The kinds of sounds from `core/points.yaml` that speakers of this language already know | Chinese: `[tones, l-and-r]` and more |
| `state` | The state of the file. Start with `draft` | `draft` |
| `readers` | The people who have read the file, with the date. A state from `read` on needs it | `[Reader A 2027-02-01]` |

A reading can also have `marks` and `same`, with the same meaning as above. `digits` gives a number for a tone mark, so that a learner can type `ni3` for `nǐ`.

### The points of grammar

The file of a new language has a line for each point, and the comment shows the values:

```yaml
grammar:
  describing-words: "?"  # Where a describing word stands. after, before, both
```

A describing word stands before the thing in Korean, so the line becomes `describing-words: before`. The texts in `core/points.yaml` explain each value.

This one word does much work. A Vietnamese learner now reads that Korean puts the word before the thing and that Vietnamese puts it after. Nobody wrote this text for Korean.

If no value is correct, add a value to `core/points.yaml` with one sentence that explains it. Do not write the name of your language in the sentence. Then run `lhb new texts en`, and the same for each other language that has a folder `texts/`. The program adds an empty line for the new value.

## The sounds

A contrast is two or more sounds that a learner mixes up. Give pairs of real words that differ in this sound only.

```yaml
contrasts:
  - id: ja.s.long-vowel
    kind: length
    point: long-vowels
    items: ["short", "long"]
    examples: [[おばさん, おばあさん], [ビル, ビール], [ゆき, ゆうき]]
```

`point` is a kind of sound from `core/points.yaml`. When the language of the learner does not have this kind, the course gives more practice for it.

## The plan

Level A1 has 20 units. Write for each unit what the learner can do, in English, after the words "I can". Start with needs and not with grammar: greet a person, order food, ask the way.

```yaml
units:
  - {id: a1-u03, can_do: order food and drink and pay, topic: order-food}
```

A teacher of the language must read the plan before you write many units.

## One unit

Start with the topic `order-food`, because its messages and ideas have texts for all learners.

1. Read `core/topics/order-food.yaml` first. It has the messages and the ideas that other languages use, and these have texts for all learners. Each new message is more work for each group of learners.
2. Run `lhb new unit ko a1-u03`.
3. Write the sentences that people really say. Do not translate the sentences of another language. Then find the message that has the same use, and put its id into `says`.
4. List the words. `means` points to the ideas.
5. Write the questions and their answers. [How to write answers](answers.md) explains the short form.
6. Write the scene and the story from your sentences.

This is a part of the Vietnamese unit:

```yaml
words:
  - {id: vi.w.uong, text: uống, kind: verb, means: [drink]}
```

The word points to the idea `drink`. The English texts say `to drink`, the Chinese texts say `喝`, and the unit has none of them.

When you need a new idea or a new message, add it to the topic. Then run `lhb new texts en` and the same for the other languages with a folder `texts/`. If you do not speak one of these languages, leave the text empty. The unit can be a draft with empty texts, and another person can write them.

Run `lhb status ko` at the end. It shows how many messages the unit shares with other languages. Half or more is good. A lower number is right when your language really says other things, so never make a sentence worse for this number.

[Shared messages](shared-messages.md) shows the numbers of the first topic and says why five languages share less than half.

## Before you open a pull request

- `lhb check ko` finds no errors.
- `lhb join ko-from-en` prints a course that you can read with sense.
- The state of the unit is `checked` and not `read`. Only a named reader can move it to `read`.
- You wrote the sentences, or each sentence from another source has its `source`, `licence` and `credit`. A text under a licence with NC or ND cannot come in.
- You agree that your work goes out under CC BY-SA 4.0 ([LICENSE](../LICENSE)).

[The format of a course](format.md) explains all files.
