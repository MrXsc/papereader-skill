---
name: public-appearance-tracker
description: "Systematic investigation and tracking of a named person's public appearances at product launches, keynote speeches, and press conferences. Uses a three-layer funnel methodology (primary sources → media cross-verification → aggregation) with strict inclusion/exclusion criteria. Every confirmed appearance requires ≥2 independent sources. Outputs a structured data table with verification provenance. Triggers: 'track [person] appearances', '[person] launch participation', '[person] keynote tracker', 'did [person] attend', '[person] 发布会', '[person] 登台', 'who presented at', 'conference appearance tracker'."
---

# Public Appearance Tracker — Person-Centric Conference Audit

Use this skill to systematically track and verify a named person's participation as a keynote speaker / stage presenter at product launch events. Built for journalists, analysts, and researchers who need defensible data.

The skill is **person-parameterized**: every search, filter, and output uses the person's name as a variable.

---

## Hard Preconditions

Before starting, verify:

1. **Target person is named.** If the user says "a CEO" or "this politician" without naming them, ask for a specific name.
2. **Time window is bounded.** Default: last 12 complete months + current partial month. If no window is given, ask or use the default.
3. **You are in the main session**, with websearch tools available.
4. **The research can be done with public data.** If the person is a private figure or the events are closed-door, stop and explain the limitation.

---

## Judgment Framework

### Inclusion Criteria (ALL must be met)

| Criterion | Explanation |
|-----------|-------------|
| **Person stages** | The target person is physically (or via live video link) on stage as a presenter/speaker. Not just listed as "attending" or "in attendance". |
| **Event type** | Product launch, keynote, press conference, developer conference main stage. |
| **Public or press-covered** | Event is open to media or public. Closed internal corporate events without independent coverage are excluded. |
| **≥2 independent sources** | At least two separate, non-cross-referencing sources must confirm the person's stage presence. |

### Exclusion Criteria (at least one triggers exclusion)

| Criterion | Example |
|-----------|---------|
| Roundtable / panel without keynote | Panel discussions, fireside chats where person is one of many speakers |
| Interview on sidelines | Press interviews given after a launch but person did not present |
| Livestream walkthrough | Product demo that is a live-streamed tour, not a formal launch |
| Industry expo floor visit | Walking a trade show floor, appearing in a booth |
| Pre-recorded video only | Person appears only in a pre-recorded segment, not live on stage |
| Substitution | Another person presented in their place (note this separately) |
| Non-public internal | All-hands, internal strategy meeting without independent external coverage |

### Boundary Decision Protocol

When a case falls on a boundary (e.g., pre-recorded keynote, hybrid event):

1. Flag it explicitly in the data table under a "Notes" column
2. Apply a confidence rating: **Confirmed** (✅), **Likely** (◷), **Unconfirmed** (❓), **Excluded** (❌)
3. For any "Likely" entry, explain what additional evidence would upgrade it

---

## Data Sources Strategy (Level 1 → 2 → 3 Funnel)

### Level 1: Primary / Official Sources (run these FIRST, in parallel)

| Channel | Search Pattern | Why |
|---------|---------------|-----|
| Person's official social media | `site:weibo.com {person} 发布会` or `site:twitter.com {person} keynote` | Person announces own appearance ahead of time |
| Company/institution official site | `site:{company}.com {person}` or `site:{company}.com event` | Official press releases and event pages |
| Event registration pages | `site:eventbrite.com {person}` or `site:lu.ma {person}` | Speaker listings |

### Level 2: Media Cross-Verification (minimum 2 sources per event)

Run in parallel with these families:

**Family A — Chinese-language tech media** (for China-based figures):
- `{person} {date} 发布会 登台`
- `{person} {date} 主讲`
- `{person} {date} 主题演讲`
- `site:ithome.com {person} {date}`
- `site:cnmo.com {person}`

**Family B — English-language / international media**:
- `"{person}" keynote "{event}"`
- `"{person}" takes stage "{event}"`
- `"{person}" presents "{product}"`

**Family C — Photo evidence**:
- `site:gettyimages.com {person} {event}` (visual confirmation of stage presence)
- `site:gettyimages.cn {person} {event}`

**Family D — Encyclopedia / knowledge bases**:
- `site:baike.baidu.com {person}` → check "人物经历" section for event timeline
- `site:en.wikipedia.org {person}` → check "Career" section
- `site:crunchbase.com {person}` → event appearances

### Level 3: Aggregation & Gap-Filling

- Search by event name + person: `"{event name}" {person}`
- Search by time window: `{person} {year} {quarter} 发布会`
- Search by product: `{person} {product} 发布`
- New searches for any event mentioned in Level 2 that appears to have the person on stage but lacks a second source

### Stop Conditions

Stop searching when:
- Each candidate event from Level 1 has ≥2 independent Level 2 sources
- Three consecutive searches yield no new candidate events
- You have coverage for the entire time window
- Same event name keeps appearing across independent sources (saturation)

---

## Workflow

### Phase 0: Parameter Intake

Ask or confirm:

| Parameter | Required | Default |
|-----------|----------|---------|
| **Person name** (native language + English) | Yes | — |
| **Person role / title** | Yes | — |
| **Time window start** | Yes | 12 months ago |
| **Time window end** | Yes | today |
| **Company / institution** | Yes | — |
| **Primary language** | Yes | Chinese (auto-detect from person name) |
| **Product lines / responsibilities** | No | auto-detect from title |
| **Known events** | No | empty |
| **Benchmark person for comparison** | No | empty |

Record these in a structured config at the top of your working notes:

```
TARGET: {name}
TITLE: {title e.g. CEO of X}
WINDOW: {start} → {end}
LANG: {primary search language}
COMPANY: {company}
PRODUCT_LINES: {products/responsibilities — helps predict expected frequency}
BENCHMARK: {optional benchmark person for comparative analysis}
KNOWN_EVENTS: {optional pre-supplied list}
```

### Phase 1: Discover All Candidate Events

**Mark a todo: "Phase 1: Discover candidate events for {person} in {window}"**

1. Search Level 1 sources for the person + event patterns in parallel
2. Collect all candidate events into a raw list. At this stage, include anything that mentions the person in connection with a launch-style event
3. For each candidate, record: event name, date, location, the claim that person appeared, and the source URL

**Method**: Use `websearch` with variations of the patterns above. Run at least 4 parallel searches in Phase 1.

Extract results into a raw table format:

```
| Date | Event Name | Location | Source Claim | Source URL | Verification Needed |
```

### Phase 2: Cross-Verify Each Candidate

**Mark a todo: "Phase 2: Cross-verify {N} candidate events for {person}"**

For each candidate event from Phase 1:

1. Search Level 2 sources with event name + person name
2. Minimum 2 independent sources for confirmation
3. Check photo evidence (Getty Images) if available
4. Apply judgment framework to classify: Confirmed / Likely / Unconfirmed / Excluded

**Parallel execution**: For events that are independent (different dates), run searches simultaneously.

If a candidate has conflicting reports (person "appeared" vs "did not appear"), document both and mark as Unconfirmed until resolved.

### Phase 3: Synthesize & Report

**Mark a todo: "Phase 3: Synthesize final report for {person}"**

Produce a final structured report with:

1. **Methodology summary** (1 paragraph — how you searched, what counts)
2. **Data table** with columns: # | Date | Event Name | Location | Core Content | Person Stage? | Confidence | Sources
3. **Excluded cases table** (events that were considered but excluded, with reason)
4. **Summary statistics**:
   - Total confirmed appearances
   - Monthly average
   - Gaps (periods with no appearances longer than 2 months)
   - Notable absences (events where person was expected but absent)
5. **Known limitations** of this research
6. **Next steps** for ongoing tracking

---

## Output Data Table Format

```markdown
| # | Date | Event Name | Location | Core Content | Stage? | Confidence | Sources |
|---|------|-----------|----------|-------------|--------|-----------|---------|
| 1 | YYYY-MM-DD | Event Name | City | Key products/announcements | ✅ / ❌ / ◷ | Confirmed/Likely/Unconfirmed | source1 + source2 |

### Excluded
| Event | Date | Reason for Exclusion |
|-------|------|---------------------|
```

---

## Common Edge Cases & How to Handle

| Edge Case | Handling |
|-----------|----------|
| **Substitution** (person scheduled but replaced) | Record the substitution in main table as ❌ with "Substituted by [name]" in notes. Record the substitute event separately if relevant. |
| **Pre-recorded keynote** | If person recorded it and it was played at the event, mark as ◷ Likely with note: "Pre-recorded, not live on stage". |
| **Dual-presenter event** | If person co-presented, still counts ✅. Note co-presenter in Sources. |
| **Cancelled event** | Exclude entirely. Do not count events that were announced but cancelled. |
| **Text-only mention (no photo/video)** | Accept if from ≥2 independent credible sources. If both sources use same wire service, they are not independent. |
| **Vague dating** (e.g. "early June") | Mark date as approximate with "~" prefix. Note the exact date as TBD. |
| **Same event, multiple days** | Count once, note the person's specific day of appearance. |
| **Person holds multiple roles** | Always note their current title at time of each event. Title changes matter for context. |
| **Language mismatch** | Person's name may appear in multiple scripts. Search in all relevant languages. |
| **Seasonal gaps** (e.g., Jan–Feb holidays) | Flag as expected seasonal gap, not anomalous. Compare to previous year's same period. |
| **年度演讲暨产品发布(hybrid)** | If a single event combines an annual speech with product launches, count as one event ✅. Note the dual nature in Core Content. |
| **直播拆解/直播活动** | Livestream product walkthrough/demo without formal stage setup ❌. Even if the person appears on camera, exclude unless it follows a keynote format with stage, media, and formal presentation structure. |
| **车展专场发布会** | Auto show/expo dedicated press conference where person has a dedicated time slot ✅. If the person is just walking the floor or giving booth interviews ❌. Distinguish between "专场的发布会时段" and "逛展/直播采访". |
| **全球发布会替班** | If a global launch event (e.g., MWC) is handled by a colleague, record as notable absence. Compare if the person historically attends such events. |

---

## Parallel Search Templates

Use these as a starting point for any person. **Replace {YEAR} with full range** (e.g., `2025|2026`).

### Search Language Priority

| Person's Primary Market | Priority |
|------------------------|----------|
| China-based | Chinese-first (Family A); English (Family B) optional for confirmations |
| US/West-based | English-first; alternative languages as needed |
| Japan/Korea | Native language + English |

**Important**: For China-based figures, Chinese searches typically return 5× more relevant results than English. Do not over-invest in English searches for Chinese figures.

```
// Level 1 — Official & Social (parallel)
websearch("{person} {company} {YEAR} keynote stage")
websearch("site:weibo.com {person} 发布会")
websearch("site:{company_domain} {person} event {YEAR}")

// Level 2a — Chinese media (parallel)
websearch("{person} {YEAR} 登台 发布会")
websearch("{person} {YEAR} 主讲 发布会")
websearch("{person} {YEAR} 主题演讲")
websearch("{person} {YEAR} 年度演讲")                // hybrid events (speech + product launch)
websearch("site:ithome.com {person} 发布会")
websearch("site:cnmo.com {person}")

// Level 2b — English media (parallel)
// For China-based figures, skip unless L2a yields too few results
websearch("\"{person}\" takes stage {YEAR} product launch")
websearch("\"{person}\" keynote {YEAR}")
websearch("\"{person}\" press conference {YEAR}")

// Level 2c — Photo evidence (parallel)
websearch("gettyimages {person} {YEAR}")
websearch("gettyimages {person} {YEAR} keynote")

// Level 2d — Encyclopedia / knowledge bases (parallel)
websearch("site:baike.baidu.com {person}")
websearch("site:en.wikipedia.org {person}")
```

### Hybrid Event Pattern

When searching for figures whose annual speech doubles as product launch, add:
```
websearch("{person} 年度演讲 {YEAR}")
websearch("{person} {YEAR} annual speech product launch")
```

### Boundary Exclusions Search

After Level 1, actively search for events that might be mistaken as appearances:
```
websearch("{event name} {person} absence")
websearch("{event name} substitute {person}")     // look for substitution reports
websearch("{person} {YEAR} 缺席 {event}")           // Chinese: "absence"
websearch("{person} {period} 直播 非发布会")          // exclude livestream-only events
```

---

## Frequency Prediction by Product Lines

Use the person's product line breadth to set an expected frequency baseline. This helps calibrate whether gaps are anomalous.

| Product Lines (approximate) | Expected Frequency | Example |
|-----------------------------|-------------------|---------|
| 1 core product line | 2–4 events/year | Dedicated smartwatch CEO, niche hardware |
| 2 product lines | 4–7 events/year | Lei Jun (phone + car): ~6/year |
| 3–4 product lines | 8–12 events/year | Broad consumer tech CEO |
| 5+ product lines (full ecosystem) | 12–16 events/year | Yu Chengdong (phone + car + PC + tablet + wearables + IoT + OS): ~12+/year |

**How to use**: Ask or infer `product_lines` in Phase 0. If the observed frequency deviates >40% from the expected range, flag it for investigation — a gap may indicate injury, PR crisis, role change, or product cycle shift.

---

## Comparative Analysis (Optional)

If a `BENCHMARK` person is provided in Phase 0, produce a comparison table in the final report:

| Dimension | Target Person | Benchmark Person |
|-----------|--------------|-----------------|
| Total confirmed appearances | N | M |
| Annualized frequency | X/year | Y/year |
| Primary event types | Product launches / speeches / etc. | Same |
| Notable absences | List | List |
| Gap patterns | Seasonal / crisis / role-change | Same |

This provides context for whether the target person's appearance pattern is normal for their industry/role.

---

## Anti-Patterns

- **Assuming attendance**: "Person was at the company" ≠ "person presented on stage". Always require stage evidence.
- **Counting interviews as appearances**: A sit-down interview at an event ≠ appearing as a keynote presenter.
- **Single source acceptance**: Even credible outlets can be wrong or reprint wire copy. Always require 2 independent sources.
- **Over-searching**: If 3 consecutive searches return no new candidate events, move on. Marginal gains diminish rapidly.
- **Ignoring negative evidence**: An article saying "X did not appear" is valuable evidence. Record it.
- **Confirmation bias**: When you find one source confirming an event, actively search for contradictory evidence. If none found after reasonable effort, accept.
- **Loading-fee content**: Accept print headlines but verify content before counting. Paywalled full text is not a usable source.
- **Opaque confidence**: Every entry must have an explicit confidence rating. No "I think so" entries.
