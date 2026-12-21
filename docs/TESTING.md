# Testing & QA Checklist

Manual verification checklist for core Sprout flows.

## Environment & Startup

- [ ] App launches cleanly on iOS 18.6+ simulator.
- [ ] Missing API keys produce a clear, non-crashing `AIError` message.
- [ ] Firebase package dependencies resolve without warnings.

## AI & Hinglish Parsing Cases

- [ ] Mixed English/Hindi grocery phrases (e.g., "2 kg aata, 500g paneer, dhaniya").
- [ ] Implicit quantities (e.g., "thoda jeera aur ek packet dahi").
- [ ] Ambiguous items return sensible default categories.
- [ ] Invalid JSON responses fail gracefully via `jsonOutputParser`.

## Future Vision / Parchi Test Cases

- [ ] Low-light or slightly tilted handwritten grocery slips.
- [ ] Mixed Hindi/English item names and shorthand weights.
- [ ] Duplicate items collapsed with combined quantities.
