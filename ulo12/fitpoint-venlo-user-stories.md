# FitPoint Venlo User Stories
Luca Wernicke - 9 December 2026
## Part 1: User groups

| User group            | Description                                                                                                                                                                                             |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Owner / manager**   | Runs the studio. Wants an overview of members, payments, subscription types, equipment and (later) locations, and decides who may see what.                                                             |
| **Front desk staff**  | Helps members at reception and by phone. Signs up new members, finds member records quickly and checks whether a member has paid. Must not see private coaching notes.                                  |
| **Personal trainers** | Freelance trainers who plan 1-on-1 sessions and run group classes. Need their own schedule without double bookings, a view of class sign-ups, and only their own clients and notes.                     |
| **Members**           | Dutch, German, student and company members who train at the studio. Want to sign in as themselves, reserve a spot in a class, book personal training and see their own subscription and payment status. |

## Part 2: Persona (user group: Members)

**Nina Meijer**, 29, member (regular monthly subscription)

**Background:** Nina is a logistics planner at a company on Q4 and lives in Venlo. She trains three times a week, usually straight after work, and joins the Tuesday rowing class when she can. Last month she cycled to the studio only to find the class was already full.

**Goals**
- Reserve a spot in a class beforehand and see if it is full.
- Book a personal training session at a free time slot.
- Check that her monthly payment went through without asking at the desk.
- Later: track her kilometres rowed and compare on a leaderboard.

**Context of use**
- **Where:** at work, at home, or in the changing room.
- **When:** during her lunch break to plan the evening, and right before or after training.
- **Device:** her smartphone (mobile browser or app). She wants it done in under a minute.

## Part 3: User stories

| ID                      | User story                                                                                                                                        |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- |
| <a id="us-01"></a>US-01 | As an **owner**, I want to give each staff member their own named account with a securely stored password, so that nobody uses a shared login.    |
| <a id="us-02"></a>US-02 | As an **owner**, I want to set which data each role can see, so that trainers and front desk only see what they need.                             |
| <a id="us-03"></a>US-03 | As an **owner**, I want to manage subscription types and prices, so that I can offer student, company and other plans.                            |
| <a id="us-04"></a>US-04 | As an **owner**, I want to add, update and delete equipment and log its maintenance and repairs, so that I know which machines need servicing.    |
| <a id="us-05"></a>US-05 | As an **owner**, I want to import the existing member spreadsheet, so that I do not have to enter all members again.                              |
| <a id="us-06"></a>US-06 | As an **owner**, I want to manage more than one gym location, so that I can open a second studio.                                                 |
| <a id="us-07"></a>US-07 | As a **front desk staff member**, I want to create, update and delete member records, so that the member list stays correct.                      |
| <a id="us-08"></a>US-08 | As a **front desk staff member**, I want to search members by name, e-mail or phone, so that I find the right record quickly.                     |
| <a id="us-09"></a>US-09 | As a **front desk staff member**, I want to see whether a member has paid for the current month, so that I avoid awkward conversations.           |
| <a id="us-10"></a>US-10 | As a **front desk staff member**, I want to record a payment, so that the payment status is always up to date.                                    |
| <a id="us-11"></a>US-11 | As a **personal trainer**, I want to schedule sessions in a shared calendar that blocks taken slots, so that double bookings cannot happen.       |
| <a id="us-12"></a>US-12 | As a **personal trainer**, I want to see only my own clients and session notes, so that client data stays private.                                |
| <a id="us-13"></a>US-13 | As a **personal trainer**, I want to view and create a class with a maximum capacity, so that I see the participants and it cannot be overbooked. |
| <a id="us-14"></a>US-14 | As a **member**, I want to see a class's capacity and reserve a spot, so that I do not show up for nothing.                                       |
| <a id="us-15"></a>US-15 | As a **member**, I want to cancel my class reservation, so that someone else can take my spot.                                                    |
| <a id="us-16"></a>US-16 | As a **member**, I want to book a personal training session at an available time, so that I do not have to arrange it via WhatsApp.               |
| <a id="us-17"></a>US-17 | As a **member**, I want to see my subscription and payment status, so that I know whether I am up to date.                                        |
