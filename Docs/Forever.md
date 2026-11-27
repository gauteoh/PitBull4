# World of Warcraft Forever

Install the packaged `PitBull4` folder in `_forever_/Interface/AddOns`. The client selects `PitBull4_Camelot.toc`, which targets interface `16001`. Existing PitBull profiles use the same `PitBull4DB` saved variable.

To show the five-second mana regeneration delay, open `/pitbull`, select **Modules**, and enable **Mana spark**. The spark travels across the player's primary or alternate mana bar for five seconds after a successful cast with a reported mana cost. It estimates the delay from the spell cost reported by the client.

The Forever runtime is based on [Rumorix/PitBull4-Forever v064](https://github.com/Rumorix/PitBull4-Forever). Its client-specific files live under `Forever/`. The load manifest reuses shared files and the existing packaged libraries wherever possible. Forever uses LuaTexts for unit text.
