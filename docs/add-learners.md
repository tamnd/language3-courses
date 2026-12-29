# Add a group of learners

This guide shows how to open all courses for people who speak one more language. The example is Korean. You need to speak this language well and to read English. You do not need to know the languages that people will learn.

You write one set of texts. It then works for each language in this repository, and also for each language that comes later.

## The steps

1. If `languages/ko/` does not exist, run `lhb new language ko --name 한국어 --english Korean --iso kor --script Kore`. Fill in `language.yaml` with the help of [Add a language](add-a-language.md). You do not need sounds, a plan or units for this work.
2. Run `lhb new texts ko`. The program makes the folder `languages/ko/texts/`, with one empty line for each text.
3. Write the texts. The comment in each line says in English what the text must say.
4. Run `lhb check ko` and `lhb status ko`. The status shows how many texts are empty.
5. When no text is empty, change `state: draft` to `state: checked` in each file.
6. Ask a second person who speaks the language to read the texts.

## The files

| File | What you write |
| --- | --- |
| `texts/course.yaml` | The title of a course, one sentence about it, and the names of all languages |
| `texts/points.yaml` | The explanations of grammar, of sounds and of answers |
| `texts/topics/<topic>.yaml` | The meanings of the words and sentences, the situations and the task of one topic |

## How to write a text

This is the start of the file for the topic `order-food`:

```yaml
can_do: ""  # I can order food and drink and pay.
```

A Vietnamese writer puts the text between the quotation marks. You can keep the comment or remove it:

```yaml
can_do: "Tôi có thể gọi đồ ăn, đồ uống và trả tiền."
```

These rules help:

- Write what a person really says in your language. Do not translate word by word.
- Use the word that fits the meaning in the comment. One English word can have two meanings, and the comment then has a remark in parentheses.
- Put your own remark in parentheses, as `or (in a question)`. The word list shows it, and the short text under a sentence leaves it out.
- Do not name the language that the learner studies. The same text is used for all of them. In `course.yaml`, write `{language}` in the place of the name.
- Use a normal and polite form of speech, and use the same form in all files.
- Use short sentences and common words. The reader can be a child or an old person.

## Tell the program what your learners know

Two fields in `language.yaml` make the courses better for your learners:

- `grammar` has one value for each point. The program compares it with the value of the other language, and it shows the learner only the differences.
- `has_sounds` lists the kinds of sounds that your language has. The course gives less practice for these sounds.

For example, the Chinese file has `tones` in `has_sounds`, and the English file does not. So the Vietnamese course gives more help with tones to an English speaker than to a Chinese speaker.

## Look at the result

Run `lhb join vi-from-ko`. It prints the Vietnamese course for Korean speakers. Read the meanings next to the sentences. If a meaning is wrong for one sentence, look at the message in the topic first, because the same text is in use for other languages.

## Extra texts for one pair

This part is optional. Your learners can have a problem that no other learners have. A Chinese speaker knows `茶` and can use it to remember the Vietnamese word `trà`. Such a remark goes into `pairs/vi-from-zh/`. Write it only when it really helps, because each extra text is work for one pair only.
