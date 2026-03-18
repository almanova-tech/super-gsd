# Requirements: [Your Project Name]

<!--
  Define non-negotiable quality rules for your project.
  Referenced by [GSD:VERIFY] Layer 2 and [GSD:REVIEW] Pass 2.
  
  Use category prefixes for easy referencing:
    DATA-*  → Data integrity rules
    CODE-*  → Code quality rules
    ARCH-*  → Architecture rules
    PERF-*  → Performance rules
    ACC-*   → Accessibility rules
    SEC-*   → Security rules
-->

## Data Requirements

| ID | Rule | Rationale |
|----|------|-----------|
| DATA-01 | All PKs use [UUID/ULID/auto-increment] | Consistency across tables |
| DATA-02 | All timestamps use UTC | No timezone ambiguity |
| DATA-03 | All monetary values stored as integers (cents) | No floating point errors |
| DATA-04 | All user inputs validated before persistence | Data integrity |

## Code Requirements

| ID | Rule | Rationale |
|----|------|-----------|
| CODE-01 | No `any`/`Any` types without explicit justification | Type safety |
| CODE-02 | No business logic in request handlers | Separation of concerns |
| CODE-03 | All public functions have type annotations | Documentation + IDE support |
| CODE-04 | No magic numbers — use named constants | Readability |
| CODE-05 | Conventional commits: `type(scope): message` | Clean history |
| CODE-06 | No dead code committed | Codebase hygiene |

## Architecture Requirements

| ID | Rule | Rationale |
|----|------|-----------|
| ARCH-01 | Modules communicate through service interfaces, not direct imports | Loose coupling |
| ARCH-02 | Database access only through repository/ORM layer | Testability |
| ARCH-03 | Configuration via environment variables, not hardcoded | Security + flexibility |

## Performance Requirements

| ID | Rule | Rationale |
|----|------|-----------|
| PERF-01 | API responses < 200ms (p99) | User experience |
| PERF-02 | No unbounded database queries | Scalability |
| PERF-03 | Heavy computation offloaded to background tasks | Responsiveness |

## Security Requirements

| ID | Rule | Rationale |
|----|------|-----------|
| SEC-01 | No secrets in source code | Security |
| SEC-02 | All endpoints require authentication unless explicitly public | Defense in depth |
| SEC-03 | User input sanitized before rendering | XSS prevention |

## Accessibility Requirements

| ID | Rule | Rationale |
|----|------|-----------|
| ACC-01 | All interactive elements keyboard navigable | Accessibility |
| ACC-02 | Color contrast meets WCAG AA | Accessibility |

---
*Add, modify, or remove requirements as your project evolves.*
*Referenced by [GSD:VERIFY] and [GSD:REVIEW] workflows.*
