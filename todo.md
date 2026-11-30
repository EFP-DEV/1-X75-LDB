# Session 4 — Exercise rundown

- [x] Use this rundown when revising [Session 4](session_04.md).

## 1. Add five contacts

The `personne` table is already open. Students get two complete `INSERT` statements, one for Alice Martin in Namur and one for Sami Diallo in Liège. They run both.

Then give them the five field values for each of three more contacts. They write one `INSERT` for Iris Roy, one for Camille Roy and one for Sam Vidal. The columns stay in the same order throughout. They can keep the first query on screen and change the values.

## 2. Run the searches and keep the first results

Give them two complete `SELECT` queries. The first finds Alice by email. The second finds Sami by surname and first name.

Then ask them to write three small variants using those examples.

- Find the contact whose email is `sami@example.org`.
- Find the contact whose phone number is `000 00 00 01`.
- Find Alice Martin by surname and first name.

For each of the five searches, they note **who appeared and in which town**. They keep the queries in order. At this point, every search finds one person.

## 3. Make a few ordinary changes

Give them one worked `UPDATE`, for example changing Iris Roy’s town from Mons to Ath. Then give two precise instructions.

- On Sami Diallo’s fiche, change the email to `alice@example.org`.
- On Sami Diallo’s fiche, change the phone number to `000 00 00 01`.

They already have the `WHERE` that finds Sami from their second `SELECT`. They can reuse it for both updates. Let them make the changes before asking what those changes imply.

## 4. Run the same five searches again

They copy their original `SELECT` block below the updates and run it again, word for word. They put the second result beside the first. This is the comparison they should obtain themselves.

| Search | First result | Second result |
|---|---|---|
| Alice’s email | Alice | Alice and Sami |
| Sami Diallo by surname and first name | Sami | Sami |
| Sami’s original email | Sami | No match |
| Alice’s phone number | Alice | Alice and Sami |
| Alice Martin by surname and first name | Alice | Alice |

Start the discussion with **“Sami’s old email gives us no result. Which of your other searches shows that his fiche is still there?”** Then ask **“Why does Alice’s email now find two people when we still have only five fiches?”** Both answers are visible in their own results.

## 5. Follow up on what still works

Students can reasonably say, **“The full name still works.”** Take that suggestion seriously. Use the Liège fiche to simulate a second person called Alice Martin. Give the exact changes to `nom` and `prenom`, using `WHERE ville = 'Liège'` for both. Have them rerun just their saved search for Alice Martin. Now they see two rows, one in Namur and one in Liège.

Ask **“What still lets you tell these two fiches apart? If the person from Namur moves to Liège, what could you use then?”** Give them room to propose a number assigned to each fiche, different for each person and kept when their details change.

That is when you introduce **clé primaire**. They have already described what they need it to do.
