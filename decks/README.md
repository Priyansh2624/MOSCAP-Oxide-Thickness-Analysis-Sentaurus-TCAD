# Simulation decks

The [process deck](sprocess.cmd) and [device deck](sdevice.cmd) are text extracts from pages 2–7 of the report. They are reference copies, untested in Sentaurus.

1. Set the Workbench parameter `time_o` in minutes for each oxidation run. The original four durations are unavailable. Workbench resolves `@node@` for each run.
2. Run the process step and inspect the oxide thickness in each output structure.
3. Set the device Grid entry to the corresponding generated TDR. The report uses a fixed `moscap_fps.tdr` name while the process output includes a node identifier. Supply the referenced parameter file or review the defaults before removing the Parameter entry.
4. Check block nesting and comment syntax in the extracted device text before running. Set any temperature sweep externally. Keep outputs separate for each case.
5. In Sentaurus Visual open the ACExtract outputs and plot c(g,g) against v(g) for each case.

The original Workbench project, generated process meshes and ACExtract files are unavailable. The report figures document the recorded results.
