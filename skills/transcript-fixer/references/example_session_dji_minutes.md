# Example Session: Voice Recorder → Feishu Minutes Transcript Correction (Four-Person Conversation · Brand-Name Chain · Dashboard Closeout)

A full real-world run from 2026-07 (private entities pseudonymized). The value of this material lies in three reusable judgment patterns: **in-document self-evidence chains**, **rejection criteria for the second pass**, and **enqueue granularity determines the quality of dashboard rulings**.

## Scenario and Format Recognition

Voice recorder in-person recording (3 segments, 68 minutes total) → uploaded at 1.3x speed to Feishu Minutes (妙记) → exported Minutes transcript of 52 minutes. The Minutes export format (different from the `[mm:ss.mmm - ...] SPEAKER_xx` format of the local ASR pipeline):

```
2026-07-24 23:34:03 CST|52min 11s

Keywords:
品牌、受众、携程、商业、小红书、…

Transcript:
说话人甲 00:00 
目标来来来拆解任务的话，那是不一样的。
```

Key points: the `Speaker HH:MM` label lines were **already annotated manually by the user**. They are the identity source of truth (SSOT), and are left completely untouched throughout the correction (verified by diff: `diff | grep speaker-name = 0`). **The Keywords line is also an ASR product and must be corrected too** (metadata is not sacred: if a village name in it is wrong, future greps will fail silently).

## Stage 1: applied 0 Is Normal

`applied: 0, deferred: 1`: the dictionary almost never hits on high-quality Minutes ASR in a brand-new context, and the **AI pass does all the real work** (as already calibrated at the start of SKILL.md). The single deferred item, "新一→星壹" (line 566, "这是最新一代", in a toilet context), was a dictionary false positive; the native pass ruled it kept_original and closed it. **Deferred is not a to-apply list; it is a to-adjudicate list.**

## In-Document Self-Evidence Chain (Criterion for High-Confidence Fixes)

Homophone + **the correct spelling already appears in the same file** = Confident fix, with no need to climb the search ladder:

| ASR fragment | Correct form | Self-evidence anchor |
|---|---|---|
| 云溪院/云西苑/溪苑/许溪月 (11 occurrences) | 云溪苑 | Written correctly 8 times in the same document + the founder-name chain (a high-end homestay brand, pseudonymized as "云溪苑"; the misspellings include missing characters, homophones and look-alike characters) |
| 大牛/大六 | A curator's account name | Line 626: the speaker says the account name aloud ("大牛" is a high-frequency real word, so change it only in this context) |
| 十楼 | 石龙 (village) | Line 686 correctly writes "石龙的小伙伴群" |
| 再地 | 在地 | Line 440 correctly writes "从在地的故事" (cultural-tourism industry term) |
| 许溪月 | 云溪苑 | Context refers to an organization, not a person ("许溪月那边/他们" = the brand side) |
| 可定状态 | 可订 | Booking-platform context |
| 嫁给机子 | 架个机子 | Documentary-filming context |

**Boundary for adding to the dictionary**: only when the from side is a **non-word or rare form** do you `--add --domain` (云溪院→云溪苑 ✅). When the from side is a **real word or a real person's name**, it goes into the domain context file as a trap (大牛→the account name, 许溪月→云溪苑, 十楼→石龙; "大牛" is a high-frequency real word, and putting it in the dictionary would inevitably cause false hits).

## Second-Pass Subagent: 11 Candidates → 7 Fixed, 3 Rejected

The independent cold-read agent reported 11 items. **A candidate is not a conclusion.** The rejection criteria used in the item-by-item rulings are more instructive than the acceptances:

- **Rejected "松赞的 like → Lite"**: "like" is perfectly valid in spoken language ("松赞 like 款"), and the engine had just correctly recognized "Light" earlier in the text. This is an **ASR-capability counter-check**: the engine has proven it can recognize "Light", so writing "like" here more likely means the speaker really said "like".
- **Rejected "做皮了吗 → 做疲了吗"**: the later line "皮糙肉厚的" shows that "皮 = numb" is genuine colloquial usage for this group of people. **Intelligible real words are not changed.**
- **Rejected "云豆宝宝 → 芸豆宝宝"**: a work or mascot name may deliberately use the homophone "云" (Yunnan). **When the naming intent of a proper noun cannot be disproven, keep it as is.**

Everything accepted was **homophone + in-document self-evidence** (200 分别→分辨: the same sentence pattern is written correctly at line 212; 1451 老家→老江: line 1463 says "他叫老江"; 1514 石库→石窟: a real local scenic spot).

## Enqueue Granularity Determines the Quality of Dashboard Rulings (Case #24)

20 uncertain items were enqueued → ruled on in the dashboard. **Incident**: the `original` of #24 was enqueued as the whole sentence "我们的民宿就完了". The user overrode it with the brand name "栖云", and the CLI's file_edit replaced the **entire sentence** with "栖云", swallowing the context. The fix has three layers:

1. **Enqueue granularity** (root cause, zero cost): put only the misspelled ASR word in `original`, and the whole sentence in `context`. SKILL.md step 7 already states this.
2. **Dashboard UI** (safeguard): above the override input, always display "Replacement scope (whole segment): "<original>"", and show an amber warning when the input is much shorter than the original. Already fixed (`updateOverrideScope` in app.js).
3. **Post-ruling spot check**: after batch rulings in the dashboard, grep each line to verify it landed and spot-read the key lines for semantics (this step caught the dropped characters this time).

## Closeout Compounding

- New domain: 8 dictionary rules + a context file (11 real-word traps + a ledger of adjudicated entities)
- The three ASR spellings of the brand name were unified, backfilled and added to the dictionary, so Stage 1 will fix them automatically on the next recording in the same context
- All 20 queue items closed; the 4 skipped ones are recorded in the context file as "re-raise when encountered again in the next recording"
