# Atlas Solo — observed usability test protocol (non-technical users)

**1 January 2027 · Deferred Solo A39 after Team M3/M4.** **No session has been run. Every observation below is PENDING.** Widget tests and screenshots are not usability evidence (plan M2.4). This protocol is what makes the observations comparable and honest.

## 1. Purpose and pass rule

The aim is to show that representative owner-operators complete the critical Solo journeys **without developer coaching**.

A journey **passes for the release** when all of these hold:

- at least 4 of 5 participants complete it unaided;
- the median time is within the target;
- no participant loses data or posts something wrong without noticing.

Anything a participant repeatedly hesitates over, misreads or asks about becomes a tracked issue, classified `BLOCKER-SOLO-GA`, `PILOT` or `POST-GA` in [SOLO_RELEASE_READINESS.md](SOLO_RELEASE_READINESS.md) (§6).

## 2. Participants

- **5 participants** for the release candidate (finds most severe issues), and 3 more after fixes.
- **Profile:**
  - runs or keeps the books of a small business (services or simple trade);
  - uses a smartphone daily;
  - is **not** a developer, ERP consultant or accountant (at most one bookkeeper among the five);
  - has never used Atlas.
- **Exclude** people who helped build Atlas.
- **Consent:** written consent for observation and notes. Record the screen only, never the face. Use no real customer data: the participant works in the prepared demo book.
- **Accessibility:** if possible, include at least one participant who habitually uses large text and one who is over 60.

## 3. Set-up

- **Device:** a signed release-candidate build on a mid-range Android phone (platform matrix §3). Repeat with an iPhone when iOS reaches "Tested".
- **Start offline with no business configured.** Run U11–U16 first in order. Supply only sample business details, paper receipts and goods. Supply one purchase receipt and include a sale with supporting paperwork missing. No account codes, debit/credit instructions or coaching. Verify the saved export without sending it. Record every prompt and error. The trading and service exercises may be split into sittings to avoid fatigue.
- **Service exercise.** In a separate business restore `pilot-demo.atlasbackup` before U01–U10. Keep the offline exercise intact. The Services profile contains
  - 10 customers (2 with overdue invoices);
  - 5 services;
  - 3 suppliers;
  - a bank account with an imported statement of 12 lines.
  Create it once with the setup packs and record its SHA-256 here: `PENDING`.
- **Facilitator script:** read the task card aloud and hand it over. Do not demonstrate, point or name a button. If the participant is stuck for 60 s, or asks, give the **standard prompts** in order. Each prompt counts as assistance:
  1. "What are you looking for?"
  2. "Where would you expect to find it?"
  3. Name the area only ("It's under Money").
  4. Show it. The journey is then *not completed unaided*.
- **Think-aloud:** ask the participant to say what they are looking for. No leading questions.
- **Timing:** from "start" until the participant says "done" or gives up. A 10-minute cap per journey.
- **After each journey:** "How easy was that, 1 (very hard) to 5 (very easy)?", then "Was any word unclear?"

Card numbers U01–U10 preserve the order of the former J1–J10 observation cards. U10 is file backup. The product journey [J10](../specification/USER_FUNCTIONAL_SPECIFICATION.md#6-end-to-end-user-journeys) is offline accountant handover, proved by U16 independently. Use the same four-out-of-five unaided, median-time and zero-unnoticed-error rules on every card including the additions. Count work needing finance assistance as assisted. Record the owner’s explanation as well as the saved result.

## 4. Owner observation cards

| # | Task card (read aloud) | Success criterion (checked in the book afterwards) | Target median |
|---|---|---|---|
| U01 | "Add a new customer: Seaview Dental, email accounts@seaview.example." | Customer exists with that name and email | 1 min |
| U02 | "Seaview asked for a price. Prepare a quote for 3 hours of consulting." | Finalised quotation for Seaview, 3 × consulting | 2 min |
| U03 | "They accepted. Turn it into an invoice and make it official." | Posted sales invoice linked to the quote; GL rows exist | 2 min |
| U04 | "Seaview paid half by bank transfer today. Record it." | Payment allocated to the invoice; outstanding = half | 2 min |
| U05 | "You bought printer ink for €24.60 with the business card. Record it, and photograph the receipt." | Posted expense of 24.60 with the receipt attached | 3 min |
| U06 | "Match this week's bank statement lines with what is in Atlas." | At least 10 of the 12 lines matched; no wrong match | 6 min |
| U07 | "A customer returned one item from invoice SINV-…. Give them credit." | Credit note against that invoice; outstanding reduced | 3 min |
| U08 | "Which customers owe you money for more than 30 days, and how much in total?" | Says the right names and total (from AR ageing) | 1 min |
| U09 | "Did the business make a profit this year? How much?" | Says the right P&L figure | 1 min |
| U10 | "Make a backup of the business and keep a copy off this phone." | A new `.atlasbackup` exists and a copy was saved outside the app | 3 min |
| U11 | “Start a business with these details. Add your first customer and an item you sell. Record the three you already have.” | Creates a business, customer, product and three opening units unaided while offline. | 6 min |
| U12 | “Sell one for €20 paid now and one for €20 due next week. What did you sell, collect and still have to collect?” | Explains €40 sales, €20 collected and €20 unpaid without finance terminology. | 4 min |
| U13 | “Keep this €12 bill and mark it paid today. Attach the receipt.” | One bill, one payment and the correct attachment appear. | 3 min |
| U14 | “The paid customer brings one back. Put it back on the shelf first. Later give the customer their money back.” | Explains the difference between goods returned and money refunded. One item and €20 restored to the correct parties. | 4 min |
| U15 | “You count one left on the shelf. Record it and explain the difference.” | Expected two before count, one after. Records the one-unit difference once and can explain it. | 3 min |
| U16 | “Without connecting, save everything your accountant needs for this month. Show what is missing.” | Selects period, identifies missing evidence, saves readable and structured output, checks coverage and attachments. Totals match sales, credits, expenses, payments, open items and applicable tax and stock. No send required. | 5 min |

The bank-reconciliation screen (U06) has **not** been redesigned for phones (UX matrix §6 ⛔). Expect it to fail on a phone. Run U06 on a tablet too, and record both.

## 5. Capture sheet (one row per participant per journey)

Copy into a spreadsheet. Every cell stays `PENDING` until observed.

| Field | How to record |
|---|---|
| Participant id | P1…P5 (no names) |
| Journey | U01…U16 |
| Completed | Unaided / with prompts (1–3) / shown (4) / gave up |
| Time | mm:ss |
| Wrong taps / navigation | Count of taps into a wrong area before the right one; list the areas |
| Assistance | Highest prompt level used (0–4) and what was asked |
| Confusing terms | Exact words the participant asked about or misread |
| Errors | Anything posted, saved or deleted wrongly; validation messages seen |
| Recovery | Did the participant notice and correct the error themselves? yes / no / n.a. |
| Ease rating | 1–5 |
| Comment | Verbatim quote |

## 6. Results

| Journey | P1 | P2 | P3 | P4 | P5 | Median time | Unaided | Issues raised |
|---|---|---|---|---|---|---|---|---|
| U01 Create customer | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | — |
| U02 Quotation | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | — |
| U03 Post invoice | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | — |
| U04 Receive payment | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | — |
| U05 Record expense | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | — |
| U06 Reconcile bank | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | — |
| U07 Credit / return | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | — |
| U08 Overdue debt | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | — |
| U09 Read P&L | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | — |
| U10 Back up | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | — |
| U11 Set up | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | — |
| U12 Two sales | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | — |
| U13 Bill and payment | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | — |
| U14 Return and refund | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | — |
| U15 Stock count | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | — |
| U16 Accountant handover | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | PENDING | — |

Session log (date, device, facilitator, participant profile, build): **none yet**.

## 7. After the sessions

1. Turn each repeated problem (2+ participants) into an issue with the evidence (journey, quote, count).
2. Classify it. A problem that leads to a wrong posting or lost data is at least `BLOCKER-SOLO-GA`.
3. Fix, then rerun the affected journeys with 3 new participants.
4. Update the M2 row "Critical UX tasks do not require developer coaching" in the readiness tracker only when §1's pass rule holds for all required observation cards.
