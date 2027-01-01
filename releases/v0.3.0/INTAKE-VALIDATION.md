# v0.3.0 intake validation

26 new worker archives only; nine existing packs, superseded historical variants and French demo excluded from this release. All 26 passed ZIP CRC, UTF-8, 569-key payload/source structure, placeholder and direct-font coverage checks where applicable. Four XNB file headers and declared lengths validated per font pack. Hindi/Gujarati map decoding matched their logical source; Persian/Urdu visual source matched installed text. No game-file bytes modified.

The editable source uses the final reviewed logical rows, not initial drafts or generated visual text. Boundary whitespace normalized only where the existing parser strips it (no game payload change). Affected rows: 25.

- Czech: message_select, message_selectx
- Dutch: message_select, message_selectx, message_selectt
- French: message_select
- Hausa: message_select, message_selectx, message_selectt
- Hungarian: message_select, message_selectx, message_selectt
- Iranian-Persian: message_select, message_selectx, message_selectt
- Swahili: message_select, message_selectx, message_selectt, mission_duelplanet1_success
- Turkish: message_select, message_selectx, message_selectt
- Urdu: message_select, message_selectx, message_selectt

No new native Windows font builds, exhaustive rendering or native-speaker certification performed.
