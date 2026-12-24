# Business Requirements Document: Reducing Booking Cancellations

A portfolio exercise based on public data. Stakeholders are assumed, not interviewed.

## Objective
Reduce the cancellation rate from about 28% to a proposed 25%.

## Stakeholders
| Role | Need |
|---|---|
| Revenue manager | Set deposit, pricing and overbooking rules |
| Marketing | Grow direct and repeat bookings |
| Reservations / front office | Know which bookings are at risk |

## Scope
In: City and Resort hotel bookings, cancellation policy, channel mix, a cancellation dashboard.
Out: building a booking system, a predictive model (later phase).

## Dashboard requirements
| ID | Requirement | Priority |
|---|---|---|
| FR1 | Show cancellation rate by hotel, month and year | Must |
| FR2 | Filter by channel and lead-time band | Must |
| FR3 | Show revenue lost to cancellations | Must |
| FR4 | List upcoming bookings with 90+ days lead time | Should |
| NFR1 | Refresh daily | Should |

## Assumptions and risks
- Historical patterns (2015-2017) still hold; this needs checking before real use.
- Deposits may lower booking volume. Test on part of the bookings first.
- Overbooking may mean turning guests away. Set a strict cap.

## Process flow (proposed)
```mermaid
flowchart TD
  A[Booking made] --> B{Lead time over 90 days?}
  B -- Yes --> C[Deposit or non-refundable offer]
  B -- No --> D[Standard terms]
  C --> E[Confirmation and reminder]
  D --> E
  E --> F{Cancelled?}
  F -- No --> G[Check-in]
  F -- Yes --> H[Release and resell room]
```
