# Tuning on the visits link's access lets in

*In progress for #131, on the published evidence (link run `20261102_203300-60ab009d`, link 0.78.1). Nothing published
reads it. This section was committed before any table under `data/tune/access_gate/` was made.*

## How the readings will be read

Set before the tables, and after a planning probe that had already shown two things about westslope cutthroat: how many
visits the gate lets in (1,809 visits and 577 catches under today's drop, 2,978 and 1,121 behind the gate), and how often
they were caught by slope above barriers (high on the few visits steeper than 20 %). So this rule was not written blind to
the population, only to the scores.

1. **The gate is judged on its reasoning, never on the definition it picks.** The reasons are that link applies a habitat
   definition wherever its access is open, lifts included, and that a visit is let in by other surveys' records, never by
   its own. A pick that moves toward or away from what we expect is not evidence for or against the gate.
2. **Each reading is read within its own visits.** Two populations' held-out deviances are sums over different visits and
   are never compared. What is compared is where each definition sits in its own reading: the pick, the definitions the
   data cannot tell from it, `default`'s place, and each stability check with the way it points.
3. **A steeper slope limit has to rest on more than the steepest ground above barriers.** A visit on steep ground is let in
   mostly where fish are known above it, while a gentle visit below every barrier is always in, so steep ground can read
   well for that reason alone. A slope limit that moves only because of above-barrier visits steeper than 20 % is reported
   as unsupported.
4. **More visits and more watershed groups are told apart.** The gate also runs in only the groups scored today.
5. **A key with fewer than ten groups holding both outcomes stays `underpowered`,** whatever it picks.
6. **Nothing published changes,** whatever the readings show. A change to the published method is its own issue, and a
   retune starts on the owner's word.
