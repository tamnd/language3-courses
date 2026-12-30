# language3-courses

The courses of Language 3.0 as data: words, sentences, patterns, dialogues, stories, tasks and answer grammars in YAML, with a JSON Schema for each record.

Language 3.0 is a free and open way to learn a language. It has a path of small units, a handbook that explains the grammar, stories with the same people in each unit, and data that other projects can use. The first languages are Vietnamese, English, Chinese, Japanese, Esperanto, Latin and Sindarin, for people who speak English, Vietnamese or Chinese.

## State

The first milestone puts seven languages and one sample unit for each of them into this repository. The sample units pass the checks of the program, but no native reader and no teacher has read them yet. No course is open to learners yet: a unit opens when a named native reader has read it. For Esperanto, Latin and Sindarin the reader is an expert, because these languages have few or no native speakers. The Sindarin course teaches Neo-Sindarin, a language that people of today build from the texts of J.R.R. Tolkien. It is not official, and the Tolkien Estate has not approved it.

## How a course is made

Nobody writes a course for a pair of languages. Each language points to one shared core of ideas, messages and situations, and each group of learners has one text for each of them. The program [lhb](https://github.com/tamnd/language3-agent) joins the two sides. So a new language is one folder, and it works at once for all people who already have texts here.

```sh
lhb join vi-from-en
```

## Read more

- [Add a language](docs/add-a-language.md)
- [Add a group of learners](docs/add-learners.md)
- [The format of a course](docs/format.md)
- [How to write answers](docs/answers.md)
- [Shared messages](docs/shared-messages.md)

## The repositories

| Repository | Content |
| --- | --- |
| [language3](https://github.com/tamnd/language3) | The website of Language 3.0, and the place where the work is planned |
| [language3-courses](https://github.com/tamnd/language3-courses) | The courses of Language 3.0 as data |
| [language3-handbook](https://github.com/tamnd/language3-handbook) | The books of Language 3.0 |
| [language3-data](https://github.com/tamnd/language3-data) | Open language data of other projects that is under share-alike terms, with its sources, its licences and the scripts that fetch it |
| [language3-agent](https://github.com/tamnd/language3-agent) | The tools of Language 3.0 |
| [language3-app](https://github.com/tamnd/language3-app) | The app of Language 3.0 and its engine |

The plan of the work is in the [milestone issues of tamnd/language3](https://github.com/tamnd/language3/issues?q=is%3Aissue+label%3Akind%2Ftracking).

## Help

You can help without code. A person who grew up with a language can read one unit in one or two hours. Look at the issues with the label [no-code](https://github.com/tamnd/language3-courses/labels/no-code), and read [CONTRIBUTING.md](CONTRIBUTING.md).

## Licence

The course data in `core/`, `languages/` and `pairs/` is under the Creative Commons Attribution-ShareAlike 4.0 International licence, CC BY-SA 4.0 ([LICENSE](LICENSE)). You can use, change and share it, also for money. Name "Language 3.0" and the licence, say what you changed, and share your version under the same licence.

The licence of the Sindarin course has limits. It covers our own work, and not the words from the works of J.R.R. Tolkien. The word data is from Eldamo by Paul Strack, under CC BY 4.0 ([languages/sjn/LICENSE](languages/sjn/LICENSE)).

The schema and the scripts in `schema/` and `scripts/` are under the MIT licence ([LICENSE-CODE](LICENSE-CODE)). The data in [language3-data](https://github.com/tamnd/language3-data) comes from other projects and keeps their licences.
