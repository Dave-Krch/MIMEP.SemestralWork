# Cartel Domain: Revised Process Narrative for OER

## Purpose

This revision turns the informal processes in `transactions.md` into a coherent
as-is narrative for Organisation Essence Revealing (OER). It keeps the original
domain and modeled scope. It makes transaction boundaries, products,
participants, and communication acts explicit where the original description
left them implicit.

The added details are modeling clarifications, not established facts about a
real organization. Negative outcomes such as violence, detention, or harm are
outside the scope of the process model and are not used as transaction acts.

## Notation

The narrative uses the following annotations:

- `[TKxx/rq]` - performative request
- `[TKxx/pm]` - performative promise
- `[TKxx/dc]` - performative decline
- `[TKxx/da]` - performative declaration of a completed result
- `[TKxx/rj]` - performative rejection of a declared result
- `[TKxx/ac]` - performative acceptance
- `[TKxx/rv rq]` - request of a request
- `[TKxx/rv pm]` - request of a promise
- `[TKxx/rv da]` - request of a declaration
- `[TKxx/rv ac]` - request of an acceptance
- `[INFO]` - informational act that changes knowledge but does not by itself
  create the transaction product
- `[DOC]` - documental act that records or transfers a form

The distinction between an informational or documental medium and an
ontological act is important. For example, a telephone call, message, signature,
or register entry can be a form used to perform a request, promise, decline,
declaration, rejection, or acceptance. The medium does not change the social
commitment expressed through it.

## Modeling Scope and Organization Boundary

The cartel is the organization inside the model. The following parties are
outside the organization's internal structure:

- an aspirant seeking membership;
- an outside trader who negotiates a trade;
- another cartel when a relation with it affects a transaction.

The patron, cartel trader, regional logistics manager, warehouse workers, and
smuggler are treated as performers of cartel roles. A person can perform more
than one actor role. For example, an established member can be a patron and
later act as a cartel trader.

## Subject Roles and Initial DEMO Actor Roles

| Subject role | Candidate DEMO role | Description |
| --- | --- | --- |
| Aspirant | `CTAR01`, `AR02` | Requests membership and later performs an initiation task |
| Established member acting as patron | `AR01` | Evaluates the aspirant, assigns initiation work, and declares membership after completion |
| Outside trader | `CTAR03`, `AR06` | Requests a trade and later produces the agreed payment |
| Cartel trader | `AR03` | Establishes the trade agreement, requests preparation and payment, and accepts their results |
| Regional logistics manager | `AR04` | Accepts an order for preparation and accepts delivery |
| Smuggler | `AR05` | Produces the delivery |
| Warehouse worker | Supporting subject | Packs the order under the logistics manager's responsibility |
| Cartel registrar | Supporting subject | Records an accepted membership after the patron's declaration |

The actor-role numbers follow the transaction executors. `CTAR01` and `CTAR03`
identify external initiators. `AR02` and `AR06` are executor roles even though
their current subjects are outside the cartel. The Subject-Actor Table in the
report must make this external/internal distinction clear.

## Transaction Overview

| ID | Transaction kind | Product | Initiator | Executor |
| --- | --- | --- | --- | --- |
| `TK01` | Establish cartel membership | The aspirant is a cartel member | Aspirant `CTAR01` | Patron `AR01` |
| `TK02` | Complete initiation task | The initiation task is complete | Patron `AR01` | Aspirant `AR02` |
| `TK03` | Establish trade agreement | The trade is agreed | Outside trader `CTAR03` | Cartel trader `AR03` |
| `TK04` | Prepare order | The order is ready for delivery | Cartel trader `AR03` | Regional logistics manager `AR04` |
| `TK05` | Deliver order | The order is delivered | Regional logistics manager `AR04` | Smuggler `AR05` |
| `TK06` | Settle payment | The agreed payment is settled | Cartel trader `AR03` | Outside trader `AR06` |

`TK02` is a subordinate transaction of `TK01`: the patron can start the
initiation task after promising to consider the aspirant, and membership cannot
be declared until the task result has been accepted. `TK04`, `TK05`, and `TK06`
belong to the trade case. Order preparation must be accepted before delivery
starts. Payment may be requested before, during, or after preparation and
delivery according to the trade agreement.

## 1. Establish Cartel Membership (`TK01`)

An aspirant approaches a patron and asks to be considered for cartel membership
`[TK01/rq]`. The aspirant explains why they want to join and identifies any
established members who can recommend them `[INFO]`. The patron promises to
review the request and determine whether initiation can start `[TK01/pm]`.

The patron interviews the aspirant and checks the required background
information: criminal history, available collateral relations, and
recommendations from established members `[INFO]`. If the patron finds that the
requirements are not met, the patron declines the request `[TK01/dc]` and the
aspirant does not enter initiation. The patron communicates the reason for the
decision `[INFO]`; a message or telephone call is only the medium used for the
decline.

If the requirements are met, the patron starts `TK02` to have the aspirant
complete an initiation task. After the patron accepts the initiation result, the
aspirant attends the initiation ceremony `[INFO]`. The patron has the
ceremonial mark applied and checks that the aspirant's identity and patron are
consistent with the membership record `[DOC]`.

The patron then declares that the aspirant is a cartel member
`[TK01/da]`. The aspirant can reject the declaration `[TK01/rj]` if the
identity, patron, or other recorded membership information is incorrect; in
that case, the patron and registrar correct the record and declare the result
again. If the declaration is correct, the aspirant accepts the membership
`[TK01/ac]`. The registrar records the accepted membership `[DOC]`.

The aspirant may revoke the request before the patron promises `[TK01/rv rq]`.
After the promise, either party may request revocation if a material condition
changes, but the other party must agree `[TK01/rv pm]`. A declaration may be
revoked before acceptance if the patron discovers an error and the aspirant
agrees `[TK01/rv da]`. There is no `revoke accept` in this transaction: the
domain states that accepted cartel membership persists until the member ceases
to exist.

## 2. Complete Initiation Task (`TK02`)

After the patron has promised to consider the aspirant, the patron selects an
initiation task and gives the aspirant its objective, constraints, and expected
result `[INFO]`. The patron requests that the aspirant complete the task
`[TK02/rq]`. The aspirant promises to complete it `[TK02/pm]`.

If the aspirant refuses the assignment, the aspirant declines the request
`[TK02/dc]`; the membership transaction cannot continue successfully. If the
task changes materially, the aspirant can ask the patron to revoke the
assignment, and the patron must agree `[TK02/rv pm]`. The patron can also
withdraw the request before it is accepted by the aspirant `[TK02/rv rq]`.

The aspirant performs the agreed work. When finished, the aspirant reports the
result and provides any evidence required by the task `[INFO]`, then declares
that the task is complete `[TK02/da]`. The patron reviews the result. If the
work is incomplete or does not meet the stated objective, the patron rejects
the declaration `[TK02/rj]`; the aspirant may correct the result and declare it
again. If the result is acceptable, the patron accepts it `[TK02/ac]`.

Before accepting the result, the patron may revoke an outstanding declaration
if new evidence shows that the evaluation was mistaken, provided the aspirant
agrees `[TK02/rv da]`. The patron may revoke acceptance only while no later
transaction relies on it and the aspirant agrees `[TK02/rv ac]`.

## 3. Establish Trade Agreement (`TK03`)

An outside trader contacts a cartel trader and requests a trade
`[TK03/rq]`. The request identifies the requested commodity, quantity, desired
delivery window, and preferred payment timing `[INFO]`. The cartel trader
promises to review the proposal `[TK03/pm]`.

The cartel trader checks whether the required goods are available and whether
logistics capacity and manpower can support the order `[INFO]`. The cartel
trader also checks whether the outside trader is trustworthy and whether the
risk is acceptable `[INFO]`. The trader confirms that the outside party is not
a known trader from another cartel. If the outside party is a civil trader, the
trader verifies that the person is between 18 and 99 years old and is not
offering themself as the traded commodity. The trader also verifies that the
proposal contains at least 1 kg of drugs, 10 weapons, or 5 people `[INFO]`. If
the proposal cannot or should not be fulfilled, the cartel trader declines it
`[TK03/dc]`, stating the reason `[INFO]`. The outside trader may then submit a
revised request as a new transaction instance.

If the proposal is acceptable, the cartel trader declares the trade agreement
`[TK03/da]`. The declaration identifies the agreed commodity, quantity, price,
payment timing, and the point at which the handoff is to occur `[INFO]`. The
outside trader can reject the declaration `[TK03/rj]` if the terms differ from
the proposal and submit corrected terms. If the terms are acceptable, the
outside trader accepts the agreement `[TK03/ac]`.

The outside trader may revoke the request before the cartel trader promises
`[TK03/rv rq]`. The cartel trader may request revocation of the promise if
inventory or capacity disappears, with the outside trader's agreement
`[TK03/rv pm]`. The cartel trader may revoke a declaration before acceptance
when it is factually incorrect, with the outside trader's agreement
`[TK03/rv da]`. Acceptance may be revoked only before order preparation starts
and only if both parties agree `[TK03/rv ac]`.

## 4. Prepare Order (`TK04`)

Once the trade agreement is accepted, the cartel trader sends the regional
logistics manager a request to prepare the order `[TK04/rq]`. The request
repeats the agreed commodity, quantity, delivery window, and any handling
requirements `[INFO]`. The manager checks inventory and available workers and
delivery capacity `[INFO]`. If the order cannot be fulfilled, the manager
declines the request `[TK04/dc]`; the cartel trader can then terminate the trade
or request a revised agreement.

If the order can be fulfilled, the manager promises to prepare it
`[TK04/pm]`. The manager assigns warehouse workers to collect and pack the
agreed goods `[INFO]`. Warehouse workers record the quantities taken from
inventory and the resulting stock level `[DOC]`. The manager checks that the
packed order matches the agreement and, if the goods are ready, declares the
order ready for delivery `[TK04/da]`.

The cartel trader rejects the declaration `[TK04/rj]` if the package is
incomplete, incorrect, or damaged. The order is corrected and declared again.
If the order is correct, the cartel trader accepts the prepared order
`[TK04/ac]`.

The cartel trader may revoke the request before the manager promises
`[TK04/rv rq]`. The manager may revoke the promise if stock or capacity is lost,
provided the cartel trader agrees `[TK04/rv pm]`. The manager may revoke the
declaration if an error is found before acceptance, with the cartel trader's
agreement `[TK04/rv da]`. Acceptance may be revoked only before delivery starts
and only if both parties agree `[TK04/rv ac]`.

## 5. Deliver Order (`TK05`)

After the prepared order has been accepted, the regional logistics manager asks
the smuggler to deliver it `[TK05/rq]`. The manager provides the delivery
details and gives the smuggler the relevant contact information for the outside
trader `[INFO]`. The smuggler checks whether delivery capacity is available
`[INFO]`. If there is no capacity, the smuggler declines the request
`[TK05/dc]`; the manager either waits for capacity or requests another smuggler
for a new transaction instance.

If capacity is available, the smuggler promises to perform the delivery
`[TK05/pm]` and starts it. When the confirmed handoff has taken place, the
smuggler informs the manager, reports the result, and declares the order
delivered `[TK05/da]`. The manager checks the reported result. If the delivery
is incomplete or the handoff cannot be confirmed, the manager rejects the
declaration `[TK05/rj]`. The smuggler recovers as much of the order as possible,
and the delivery may be attempted again or treated as failed. If the delivery
is confirmed, the manager accepts it `[TK05/ac]`.

The manager may revoke the request before the smuggler promises
`[TK05/rv rq]`. The smuggler may revoke the promise if capacity is lost, with
the manager's agreement `[TK05/rv pm]`. The smuggler may revoke a declaration
that was made before all delivery evidence was checked, with the manager's
agreement `[TK05/rv da]`. Acceptance may be revoked only before the cartel
trader treats delivery as final and only if both parties agree
`[TK05/rv ac]`.

## 6. Settle Payment (`TK06`)

The timing of this transaction is determined by the accepted trade agreement.
At the agreed point, the cartel trader requests the agreed payment
`[TK06/rq]`. The request states the amount, currency, due time, and accepted
payment method `[INFO]`. The outside trader promises to make the payment
`[TK06/pm]`.

If the outside trader cannot meet the agreed amount or timing, the outside
trader declines the request `[TK06/dc]`. A proposed change to the payment
method or schedule is communicated to the cartel trader `[INFO]`; if it changes
the trade, the parties must revise the trade agreement rather than silently
change `TK06`.

When the outside trader has handed over the full agreed payment through the
agreed method, the outside trader informs the cartel trader and declares the
payment complete `[TK06/da]`. The cartel trader verifies the amount and the
identity of the receiving party `[INFO]`. If the amount is insufficient or the
wrong method was used, the cartel trader rejects the declaration
`[TK06/rj]`; the outside trader may complete the outstanding amount and declare
again. If the amount is correct, the cartel trader accepts the payment
`[TK06/ac]`. The accepted payment is recorded in the trade record `[DOC]`.

The cartel trader may revoke the request before the outside trader promises
`[TK06/rv rq]`. The outside trader may revoke the promise if the agreement has
materially changed, with the cartel trader's agreement `[TK06/rv pm]`. The
outside trader may revoke a declaration that proves to be factually incorrect
before acceptance, with the cartel trader's agreement `[TK06/rv da]`. There is
no `revoke accept` in this transaction; after acceptance, a refund or
correction would be a separate transaction rather than a revocation of the
accepted payment.

## Informational and Documental Acts

The main informational acts are:

- aspirant history, recommendations, and eligibility facts;
- initiation task instructions and completion evidence;
- trade commodity, quantity, price, risk, capacity, and timing information;
- inventory availability and stock movements;
- delivery details, contact information, and handoff evidence;
- payment amount, timing, method, and verification information.

The main documental acts are:

- recording the accepted membership;
- recording inventory quantities and resulting stock levels;
- updating the order record with its ready status;
- recording delivery evidence and confirmation;
- recording accepted payment and settlement.

Several blue traps are present:

- A telephone call or message can be documental in form while its content is a
  promise or decline.
- A signature on a trade document can be documental in medium while the social
  act is acceptance of the agreement.
- An inventory entry is documental, but the information read from it is
  informational evidence used by the logistics manager.
- A membership register entry documents a membership, but it does not replace
  the patron's declaration and the aspirant's acceptance.

## Transaction Act Coverage

The following table is an input for the extended Transaction Result Tables.
Every transaction has explicit request, promise, decline, declaration,
rejection, and acceptance acts. It also identifies the revocation paths that
are intentionally modeled as missing.

| Transaction | Request | Promise | Decline | Declare | Reject | Accept | Revoke request | Revoke promise | Revoke declare | Revoke accept |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `TK01` Membership | Aspirant asks to join | Patron promises review | Patron declines ineligible request | Patron declares membership after initiation | Aspirant rejects incorrect declaration | Aspirant accepts membership | Before promise | With mutual agreement | Before acceptance | Not specified; accepted membership is permanent |
| `TK02` Initiation task | Patron requests completion | Aspirant promises completion | Aspirant declines assignment | Aspirant declares task complete | Patron rejects incomplete result | Patron accepts result | Before promise | With mutual agreement | Before acceptance | Only before dependent membership result is final |
| `TK03` Trade agreement | Outside trader requests trade | Cartel trader promises review | Cartel trader declines proposal | Cartel trader declares agreement | Outside trader rejects incorrect terms | Outside trader accepts agreement | Before promise | With mutual agreement | Before acceptance | Before order preparation, by agreement |
| `TK04` Order preparation | Cartel trader requests preparation | Manager promises preparation | Manager declines unavailable order | Manager declares order ready | Cartel trader rejects incorrect order | Cartel trader accepts prepared order | Before promise | With mutual agreement | Before acceptance | Before delivery, by agreement |
| `TK05` Delivery | Manager requests delivery | Smuggler promises delivery | Smuggler declines unavailable delivery | Smuggler declares delivery complete | Manager rejects unconfirmed delivery | Manager accepts completed delivery | Before promise | With mutual agreement | Before acceptance | Before final trade confirmation, by agreement |
| `TK06` Payment | Cartel trader requests payment | Outside trader promises payment | Outside trader declines payment terms | Outside trader declares payment complete | Cartel trader rejects incorrect payment | Cartel trader accepts correct payment | Before promise | With mutual agreement | Before acceptance | Not specified; correction is a new transaction |

Every transaction therefore has six explicit standard transaction acts, which
exceeds the assignment minimum of five. The missing revoke-accept paths in
`TK01` and `TK06` are deliberate consequences of the domain rules and must be
marked as `Not specified` in their e-TRT entries.

## Modeling Assumptions

- The patron is authorized by the cartel to evaluate aspirants and declare an
  accepted membership.
- The patron's promise to review an application occurs before the initiation
  task requested in `TK02`.
- A cartel trader can reject an order after order preparation if the delivered
  item does not match the agreement.
- The regional logistics manager is accountable for order preparation even
  though warehouse workers perform the packing.
- The smuggler is treated as a performer of a cartel role. Whether the smuggler
  is an employee, a contractor, or an outside associate can be clarified in
  the Subject-Actor Table without changing the transaction.
- Payment can occur at different points in the trade process, but it remains
  one transaction kind. Its timing is a dependency of `TK03`, not a reason to
  create a separate transaction for each possible payment schedule.
- A change to the commodity, quantity, price, delivery location, or payment
  method that materially changes the agreement requires a new request or a
  corrected declaration; it is not treated as an implicit change to an
  accepted result.
