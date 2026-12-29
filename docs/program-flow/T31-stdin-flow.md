# Program flow — programs that read standard input (T31)

Details: `docs/detailed-design/T31-detailed.md`. The rest of `VerifyFile`: `T30-repeat-flow.md`.

## `RunFed`

```mermaid
flowchart TD
    A[start the program] --> F{AFeed?}
    F -->|yes| NB[write end non-blocking; Fed := 0]
    F -->|no| L
    NB --> L{AFeed and Fed ≥ 0?}
    L -->|yes| W[Fed := FeedInput]
    W --> D{Fed < 0?}
    D -->|yes| C[close the write end]
    D -->|no| R
    C --> R
    L -->|no| R{running?}
    R -->|no| K[kill the group, read the output]
    R -->|yes| T{over the time limit?}
    T -->|yes| K
    T -->|no| S[sleep 10 ms] --> L
```

## `FeedInput`

```mermaid
flowchart TD
    A[ignore SIGPIPE] --> W[write the rest of the text]
    W --> N{written > 0?}
    N -->|yes| W
    N -->|no| E{all written, or an error other than EAGAIN?}
    E -->|yes| M[result -1]
    E -->|no| P[result: count so far]
    M --> S[restore SIGPIPE]
    P --> S
```
