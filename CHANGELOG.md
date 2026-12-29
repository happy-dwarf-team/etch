# Changelog

## [2.15.1](https://github.com/happy-dwarf-team/etch/compare/v2.15.0...v2.15.1) (2026-12-29)


### Build

* **pins:** carry Tongs 0.38.0 ([#781](https://github.com/happy-dwarf-team/etch/issues/781)) ([0569f53](https://github.com/happy-dwarf-team/etch/commit/0569f538fce6f9259e217d19fca8443a975512d0))
* **pins:** carry Tongs 0.39.0 ([#786](https://github.com/happy-dwarf-team/etch/issues/786)) ([e1ce864](https://github.com/happy-dwarf-team/etch/commit/e1ce8648976de1a3b338a567d624d1b9e595b86a))
* **pins:** pin Anvil 1.28.0 ([#772](https://github.com/happy-dwarf-team/etch/issues/772)) ([5a2c4ec](https://github.com/happy-dwarf-team/etch/commit/5a2c4ec621d4d20384bec99fd855639786684f2e))
* **pins:** pin Anvil 1.29.0 and Bellows 3.0.1 ([#791](https://github.com/happy-dwarf-team/etch/issues/791)) ([c111b18](https://github.com/happy-dwarf-team/etch/commit/c111b18fee54508b641a42d52119866cd6f4f310))

## [2.15.0](https://github.com/happy-dwarf-team/etch/compare/v2.14.0...v2.15.0) (2026-11-29)


### Features

* **core:** read the DLCs' zip files, so hovers and the preview find their sprites, such as many event pictures ([#591](https://github.com/happy-dwarf-team/etch/issues/591)) ([e2d1872](https://github.com/happy-dwarf-team/etch/commit/e2d1872ef32fc69a65f7baf8283b492d8f5cc2a2))
* **core:** show localisation texts after alert_tooltip, crusade_name and cooldown_desc ([#762](https://github.com/happy-dwarf-team/etch/issues/762)) ([1952975](https://github.com/happy-dwarf-team/etch/commit/19529758918de6f534330b3ce6d40107fdae34de))
* **core:** show localisation texts after eight more keys of common, such as war_name ([#707](https://github.com/happy-dwarf-team/etch/issues/707)) ([ffd257d](https://github.com/happy-dwarf-team/etch/commit/ffd257d1cf70268f6b84cf3527142cc47e58c657))
* **core:** show the parser's syntax problems in .gui and .gfx files ([#761](https://github.com/happy-dwarf-team/etch/issues/761)) ([174ddec](https://github.com/happy-dwarf-team/etch/commit/174ddec0732bc2043b6c26a26b821493ec41f2ac))
* **entity:** in the entity preview, a `spin` force swings particles round its axis and lets them spiral outwards, as in the game ([#715](https://github.com/happy-dwarf-team/etch/issues/715)) ([7ff6680](https://github.com/happy-dwarf-team/etch/commit/7ff66808c82ecb99949e91a5f805e596e9ad360f))
* **entity:** in the entity preview, particles follow their `force` blocks, `trail = yes` draws a band, and events start at their `time`, as in the game ([#661](https://github.com/happy-dwarf-team/etch/issues/661)) ([b15bc87](https://github.com/happy-dwarf-team/etch/commit/b15bc878360b93b3529fac03a41d286327433d52))
* **entity:** the entity preview starts every copy of an event's effect, as the game does, up to 100,000 particles alive ([#722](https://github.com/happy-dwarf-team/etch/issues/722)) ([e02327f](https://github.com/happy-dwarf-team/etch/commit/e02327f8c3ac1b13d1d7dfc378f629934e7fa540))
* **entity:** the entity preview's particles draw their chance values in the game's order, so only the game's clock seed differs ([#718](https://github.com/happy-dwarf-team/etch/issues/718)) ([a676697](https://github.com/happy-dwarf-team/etch/commit/a676697627d490bced69337a5ae20fb61fc4faa7))
* **extension:** a **Country** box in the mesh preview sets a country's colours as the game picks them ([#641](https://github.com/happy-dwarf-team/etch/issues/641)) ([a2c3f49](https://github.com/happy-dwarf-team/etch/commit/a2c3f49b45a4f8f400ebda7bb95c66afb8b545ca))
* **extension:** a **Get Started with Etch** page on the Welcome page, a **Get started** button in the empty Widget Outline, and Etch's settings in four groups: Game, Editor, Preview, Live Game ([#653](https://github.com/happy-dwarf-team/etch/issues/653)) ([568580e](https://github.com/happy-dwarf-team/etch/commit/568580e15eb82d2ec58fc1d592324aa2787cd13a))
* **extension:** a step of the Get Started page installs CWTools or ParadoxCode ([#665](https://github.com/happy-dwarf-team/etch/issues/665)) ([924f2fe](https://github.com/happy-dwarf-team/etch/commit/924f2fe0d7942fdede2420cae07b1a6d2bfe4081))
* **extension:** a warning in `.asset` and `.gfx` files marks a particle the game cannot start: no `pdxparticle` of that name, or a `type` that names no particle effect ([#646](https://github.com/happy-dwarf-team/etch/issues/646)) ([d328c34](https://github.com/happy-dwarf-team/etch/commit/d328c348a3a0f379d014cbc1d28539894f70ca42))
* **extension:** font hovers and Go to Definition in .gui and .gfx files ([#720](https://github.com/happy-dwarf-team/etch/issues/720)) ([daf53c8](https://github.com/happy-dwarf-team/etch/commit/daf53c85e700e05f5b267ca4fc50ceb89b67f141))
* **extension:** hover over a key in a `particle = { … }` block of an `.asset` file to see what it does, and get warnings for its mistakes ([#647](https://github.com/happy-dwarf-team/etch/issues/647)) ([42ef02b](https://github.com/happy-dwarf-team/etch/commit/42ef02bb808a101fd52e8d6c897ee1910958e8c3))
* **extension:** in the .gui preview, **View ▾** opens a menu, **Selectors…** and **Data ▾** open dialogs, and **Clear** and **Reset Hand Toggles** leave a notice with **Undo** ([#664](https://github.com/happy-dwarf-team/etch/issues/664)) ([d6dbe16](https://github.com/happy-dwarf-team/etch/commit/d6dbe163fed4856882dfbda658d3924c00638a22))
* **extension:** in the mesh preview, the animation bar sits under the model, and one button opens its colour boxes, **Country** and **Region** ([#659](https://github.com/happy-dwarf-team/etch/issues/659)) ([dbe00a9](https://github.com/happy-dwarf-team/etch/commit/dbe00a9df3bd635fd9b3192ba5120077e60fb313))
* **extension:** key completion and structure warnings in .gui files from the keys EU4 1.37.5 reads ([#723](https://github.com/happy-dwarf-team/etch/issues/723)) ([6bdfb6c](https://github.com/happy-dwarf-team/etch/commit/6bdfb6c2d5d8a4a46de72cd92866428db54eb690))
* **extension:** notifications offer a button for the next step, such as **Start the Live Game**, and write numbers with thousands separators ([#666](https://github.com/happy-dwarf-team/etch/issues/666)) ([f72ca7b](https://github.com/happy-dwarf-team/etch/commit/f72ca7b276c19ed8ad0333956000fa8b896392e6))
* **extension:** say when CWTools checks EU4 files with no rules ([#763](https://github.com/happy-dwarf-team/etch/issues/763)) ([d371f12](https://github.com/happy-dwarf-team/etch/commit/d371f1204ba6c8edc7a086e55c6372bf39e631d0))
* **extension:** show a province's name after its id in script files ([#658](https://github.com/happy-dwarf-team/etch/issues/658)) ([621fb8a](https://github.com/happy-dwarf-team/etch/commit/621fb8a18e68c398b3e42d19a42701c9edb03195))
* **extension:** show every frame in sprite hovers and the game's colours in localisation hovers ([#654](https://github.com/happy-dwarf-team/etch/issues/654)) ([4ff855d](https://github.com/happy-dwarf-team/etch/commit/4ff855dce295868ce8d1ee577bf624c4ebab75e9))
* **extension:** the .gui preview opens at **Fit window**, the window's name in the toolbar lists the file's windows, a bar shows while it reads, and a notice says when it cannot draw ([#663](https://github.com/happy-dwarf-team/etch/issues/663)) ([920c45e](https://github.com/happy-dwarf-team/etch/commit/920c45e9a8c8a93b71bcdb1c52bba33e956d6c3b))
* **extension:** the .gui, texture and mesh previews zoom with the same **−** and **+** buttons and the same keys: Ctrl+=, Ctrl+- and Ctrl+Shift+0 to fit ([#656](https://github.com/happy-dwarf-team/etch/issues/656)) ([92ce9d6](https://github.com/happy-dwarf-team/etch/commit/92ce9d6388b162ed4944c198d43ff5df0962ec45))
* **extension:** the **Preview Resolution** and **Preview Entity** lists show your current resolution, or the entity at the cursor, first, so Enter keeps it ([#652](https://github.com/happy-dwarf-team/etch/issues/652)) ([5efc030](https://github.com/happy-dwarf-team/etch/commit/5efc030dd55abe597bd4d9f52c822218372e0ad6))
* **extension:** the controls of the .gui, texture and mesh previews look the same ([#649](https://github.com/happy-dwarf-team/etch/issues/649)) ([4d565c9](https://github.com/happy-dwarf-team/etch/commit/4d565c9df95c9b65eb2ddd3a6674e0b3a7eaacac))
* **extension:** the entity preview draws a `trail = yes` band as the game does without a Trail shader effect: one flat grey colour, front faces only ([#727](https://github.com/happy-dwarf-team/etch/issues/727)) ([d36ccfd](https://github.com/happy-dwarf-team/etch/commit/d36ccfdd4f9f33b3b2c21fa3c7514d837b0ef0eb))
* **extension:** the entity preview draws a unit's particle effects, such as a cannon's smoke, close to how the game draws them ([#655](https://github.com/happy-dwarf-team/etch/issues/655)) ([887421e](https://github.com/happy-dwarf-team/etch/commit/887421e332843d6d1961f066019f0fe7dddba4c2))
* **extension:** the entity preview plays the effect that the `pdxparticle`'s `type` names, at its `scale`, as the game does ([#644](https://github.com/happy-dwarf-team/etch/issues/644)) ([c9e9064](https://github.com/happy-dwarf-team/etch/commit/c9e906454a68891554bc378701dcb178fe7352df))
* **extension:** the entity preview starts an entity state at its `time_offset`, as the game does ([#728](https://github.com/happy-dwarf-team/etch/issues/728)) ([7849c75](https://github.com/happy-dwarf-team/etch/commit/7849c756382b8850a260279022f141b79ddb2f90))
* **extension:** warn that CWTools shows no problems on Windows in an editor without telemetry ([#719](https://github.com/happy-dwarf-team/etch/issues/719)) ([23366db](https://github.com/happy-dwarf-team/etch/commit/23366dbafcd679af0a79af7ffe77ede0a6b12661))
* **extension:** when a script file opens as Plain Text, a notification offers to install CWTools or ParadoxCode ([#657](https://github.com/happy-dwarf-team/etch/issues/657)) ([77749cf](https://github.com/happy-dwarf-team/etch/commit/77749cfa9756c839f79addf3e0b994de3adb7fc9))
* **extension:** when CWTools has no EU4 folder set yet, a notification offers the folder Etch found; when CWTools checks a mod's script files without its EU4 rules, a notification offers to use them ([#709](https://github.com/happy-dwarf-team/etch/issues/709)) ([b42cfd1](https://github.com/happy-dwarf-team/etch/commit/b42cfd13275226f609e1f7301e56ea2ccb4cbe85))
* **extension:** when CWTools leaves your mod's script files Plain Text because the mod is not inside a folder named Europa Universalis IV, a notification offers a setting so that CWTools colours them ([#706](https://github.com/happy-dwarf-team/etch/issues/706)) ([7b89658](https://github.com/happy-dwarf-team/etch/commit/7b896581d6e9ae78134e00596affeca1823f4516))
* **extension:** while the game Etch started runs, click **Live game** in the status bar for its menu; its commands show in the Command Palette only when they can run ([#651](https://github.com/happy-dwarf-team/etch/issues/651)) ([e999e95](https://github.com/happy-dwarf-team/etch/commit/e999e957b4c6daa3787741820ca4f477ba6659ad))
* **extension:** with CWTools on, Etch leaves out what CWTools already gives, so Go to Definition on a sprite jumps instead of opening a peek, and the Outline, key completion and hovers show nothing twice; `etch.cwtools: ignore` keeps Etch's own ([#721](https://github.com/happy-dwarf-team/etch/issues/721)) ([17cebcb](https://github.com/happy-dwarf-team/etch/commit/17cebcb12eef90825f0156d72a37528af991d260))
* **extension:** with Windows' **Animation effects** off, animations in the mesh and entity previews wait on their first frame; Space plays and pauses ([#662](https://github.com/happy-dwarf-team/etch/issues/662)) ([ab550c0](https://github.com/happy-dwarf-team/etch/commit/ab550c0c9144884302ce88eb420c2761d2992658))
* **mesh:** a **Bones** toggle that draws the skeleton over the model ([#640](https://github.com/happy-dwarf-team/etch/issues/640)) ([f0c5a3e](https://github.com/happy-dwarf-team/etch/commit/f0c5a3e48ed894d19aafd23a92bcc90e9b8a5b12))
* **mesh:** a frame slider for the playing animation ([#634](https://github.com/happy-dwarf-team/etch/issues/634)) ([3771f24](https://github.com/happy-dwarf-team/etch/commit/3771f24ea944b98a0a4f6cd7814a3d3150d01639))
* **mesh:** separate **Diffuse**, **Normal** and **Spec** buttons turn each texture off and on ([#638](https://github.com/happy-dwarf-team/etch/issues/638)) ([a668f6b](https://github.com/happy-dwarf-team/etch/commit/a668f6bdc5b3396d287903a133771704e272cf22))
* **particles:** the entity preview runs a subsystem's `childsystem` blocks, nested ones too ([#729](https://github.com/happy-dwarf-team/etch/issues/729)) ([2c016e1](https://github.com/happy-dwarf-team/etch/commit/2c016e10a2b7c463b828db84880cadce90ca895f))
* **profiles:** draw the minimap at the size of `minimap_size`, as the game does; a window profile rule can now set a widget's `size` ([#693](https://github.com/happy-dwarf-team/etch/issues/693)) ([e8f98d3](https://github.com/happy-dwarf-team/etch/commit/e8f98d35e105b5e8fd78176e3d1a9b5e98373c83))
* **profiles:** the .gui preview writes six more texts that the game builds in its code, such as the peace offer's description, from the localisation of the game and your mods; a window profile rule's `text` can now combine several pieces and fill in a key's `$VARIABLES$` ([#705](https://github.com/happy-dwarf-team/etch/issues/705)) ([3161622](https://github.com/happy-dwarf-team/etch/commit/3161622063d6b539ade1f240b5e455448113d051))
* **profiles:** the ages view shows the description of its age, as the game does; a window profile rule can now set a text box's `text` ([#674](https://github.com/happy-dwarf-team/etch/issues/674)) ([95aa067](https://github.com/happy-dwarf-team/etch/commit/95aa0678606dee06e112ae57028e5ff74e1d72fa))
* **profiles:** the leader dialog for the ruler as general, the estates' agenda effects without an agenda and the main menu's version text are as tall as the game writes them; a window profile rule's `text` can now add a suffix or give a text of its own ([#700](https://github.com/happy-dwarf-team/etch/issues/700)) ([763674f](https://github.com/happy-dwarf-team/etch/commit/763674f78a2a1e7e7a48e5fe00c541ab3ccf8e64))
* **profiles:** the religion view writes the patriarch authority as the game does, such as 100%, with a `slider` rule's new `"valueText": "percent"` ([#676](https://github.com/happy-dwarf-team/etch/issues/676)) ([52f72d6](https://github.com/happy-dwarf-team/etch/commit/52f72d64807141475b8960899c696cd338e533fb))
* **profiles:** the stability view writes the size of the rebels' army, as the game does ([#708](https://github.com/happy-dwarf-team/etch/issues/708)) ([ce39b01](https://github.com/happy-dwarf-team/etch/commit/ce39b010ed5c21fa123f9c59f83868a24a48c5f2))
* **profiles:** with a save as sample data, the province view shows the building slots the game shows for that province, with the locked slot and the development it needs to unlock ([#714](https://github.com/happy-dwarf-team/etch/issues/714)) ([b12e867](https://github.com/happy-dwarf-team/etch/commit/b12e867fa084dc9f2d4e4a001b065087347c4355))
* **profiles:** with a save as sample data, the technology view shows the next institution the country has not embraced, and the colonisation panel writes the line that names the colonial region, as the game does ([#711](https://github.com/happy-dwarf-team/etch/issues/711)) ([6e641e1](https://github.com/happy-dwarf-team/etch/commit/6e641e13ddfe915da6f3ec717f8adcf456d7da6d))
* **profiles:** with a save as sample data, the top bar and the diplomacy view show the save's numbers, written the way the game writes them, such as 1000k ([#712](https://github.com/happy-dwarf-team/etch/issues/712)) ([c7c3a37](https://github.com/happy-dwarf-team/etch/commit/c7c3a37324ec954153580293b595b685fd133a4a))
* **profiles:** with a save as sample data, the unit panel shows an army's background for its professionalism, the province view the picture of its terrain, and the stability marker its stability, as the game does ([#716](https://github.com/happy-dwarf-team/etch/issues/716)) ([6ee1578](https://github.com/happy-dwarf-team/etch/commit/6ee15780c4511284775899af55d4e53122e1a617))


### Bug Fixes

* **core:** a mod folder whose name ends in .zip is read as a folder, and a DLC's zip file is read again after it changes ([#678](https://github.com/happy-dwarf-team/etch/issues/678)) ([97cce07](https://github.com/happy-dwarf-team/etch/commit/97cce0700ae67565cbdf68e9b9a96a9b9301bf4e))
* **core:** a province whose map pixels give no terrain now has the first terrain category, as in the game, so the province view shows its terrain and counts its building slots ([587f4e8](https://github.com/happy-dwarf-team/etch/commit/587f4e81e4c770f869b460c1aff0e51870c7a54f))
* **core:** a warning marks `local_space = yes` when the playset's `gfx/FX/particle.shader` does not place such particles, so the game does not show them at the effect ([#741](https://github.com/happy-dwarf-team/etch/issues/741)) ([da79a24](https://github.com/happy-dwarf-team/etch/commit/da79a24004984ce64734e504e004df97c12d78f8))
* **core:** an animation moves the bones the game moves, such as the musket in the infantry's left hand ([#639](https://github.com/happy-dwarf-team/etch/issues/639)) ([ea02081](https://github.com/happy-dwarf-team/etch/commit/ea02081f1c5f75852ae06fdc284af28d462503ad))
* **core:** count only top-level world-space subsystems for local_space ([#750](https://github.com/happy-dwarf-team/etch/issues/750)) ([ed7bfca](https://github.com/happy-dwarf-team/etch/commit/ed7bfcabfef9a05bb6533ca99f0eb372529decc4))
* **core:** open meshes with an empty part left by the exporter and animations that stretch a bone more in one direction, such as Anbennar's trolls ([#633](https://github.com/happy-dwarf-team/etch/issues/633)) ([f098368](https://github.com/happy-dwarf-team/etch/commit/f0983685edaab9be19ca10dd60fdbabcfbac1017))
* **core:** report a script file's missing quote where its quotes start to pair up wrongly ([#768](https://github.com/happy-dwarf-team/etch/issues/768)) ([31b4e23](https://github.com/happy-dwarf-team/etch/commit/31b4e2336c800969b04341f5ba72fb699e7eac12))
* **core:** say that local_space particles show only while a world-space subsystem has particles ([#751](https://github.com/happy-dwarf-team/etch/issues/751)) ([c55b603](https://github.com/happy-dwarf-team/etch/commit/c55b603cd90d2546add040d5b2f495eaf6b041b1))
* **core:** say where the game draws local_space particles ([#748](https://github.com/happy-dwarf-team/etch/issues/748)) ([ad7a175](https://github.com/happy-dwarf-team/etch/commit/ad7a1751f9664d5ac12f288ac2f47f04b8eee684))
* **core:** swap a particle position's x and z as the game does; drop the local_space draw rule ([#769](https://github.com/happy-dwarf-team/etch/issues/769)) ([978e7cc](https://github.com/happy-dwarf-team/etch/commit/978e7cc315431c4215fd445435ad702b3ad4e369))
* **core:** the .gui preview leaves out a widget the game does not create in its window, such as a `guiButtonType` in a `containerWindowType` ([#740](https://github.com/happy-dwarf-team/etch/issues/740)) ([4768e5d](https://github.com/happy-dwarf-team/etch/commit/4768e5de99864dff589416977e72dbc5d83900a8))
* **core:** the .gui preview reads a widget's `size` and `position` only in the form the game reads for that widget; a `size` in another form counts as none ([#746](https://github.com/happy-dwarf-team/etch/issues/746)) ([4906147](https://github.com/happy-dwarf-team/etch/commit/49061479c6b9322eb50cff54e679b1430b0f0360))
* **core:** the entity preview draws a trail next to sprites when the playset's `gfx/FX/particle.shader` has its own Trail effect for it, as the game does ([#747](https://github.com/happy-dwarf-team/etch/issues/747)) ([c754813](https://github.com/happy-dwarf-team/etch/commit/c754813165b57700bcab2802fc19928476788581))
* **core:** the history file warnings take a `replace_path` written with backslashes, a leading / or a doubled /, such as `history//countries` ([#645](https://github.com/happy-dwarf-team/etch/issues/645)) ([61ca6b8](https://github.com/happy-dwarf-team/etch/commit/61ca6b848919266b1aeefeaa4e3b15f5edf4e65f))
* **core:** warnings for unknown particle keys, curves and forces quote the line the game writes in its error log ([#650](https://github.com/happy-dwarf-team/etch/issues/650)) ([c9c323c](https://github.com/happy-dwarf-team/etch/commit/c9c323cfaebca563272a6df1af126410205ac294))
* **extension:** **Fit window** brings a selected widget outside the panel into view ([#688](https://github.com/happy-dwarf-team/etch/issues/688)) ([b23870a](https://github.com/happy-dwarf-team/etch/commit/b23870ae0078bc7c28460638e85947aaf372a10f))
* **extension:** an animation no longer jumps after VS Code was hidden or the computer slept, and particles no longer speed up when you pick another animation ([#681](https://github.com/happy-dwarf-team/etch/issues/681)) ([ef49031](https://github.com/happy-dwarf-team/etch/commit/ef49031d283296d0fd06e0a409e99bcf8c30d7cd))
* **extension:** draw a trail after a trail with its own effect ([#749](https://github.com/happy-dwarf-team/etch/issues/749)) ([87266f4](https://github.com/happy-dwarf-team/etch/commit/87266f4b93b9b35ac13f19cf8231765c9cb45629))
* **extension:** say in etch.cwtools which warnings CWTools gives instead ([#766](https://github.com/happy-dwarf-team/etch/issues/766)) ([fc97e52](https://github.com/happy-dwarf-team/etch/commit/fc97e5275836dc198c12f1dbb876cb7365c94c2f))
* **extension:** say why the EU4 association offer changes nothing, and give etch.cwtools its default ([#752](https://github.com/happy-dwarf-team/etch/issues/752)) ([c1160da](https://github.com/happy-dwarf-team/etch/commit/c1160da55ec792784557bfabfd3b916ccbfaa98f))
* **extension:** the **Undo** after **Clear** keeps the texts you typed after it ([#683](https://github.com/happy-dwarf-team/etch/issues/683)) ([89b9091](https://github.com/happy-dwarf-team/etch/commit/89b90913ea4b8601816813079b8a0663f82dc069))
* **extension:** the Get Started page ticks its first step in a VS Code window without mod files too ([#691](https://github.com/happy-dwarf-team/etch/issues/691)) ([695c20e](https://github.com/happy-dwarf-team/etch/commit/695c20ee57390c2e23e2269111f7aa140f7eccc6))
* **extension:** turning pick mode off from VS Code keeps VS Code in front of the game ([#680](https://github.com/happy-dwarf-team/etch/issues/680)) ([8e6f277](https://github.com/happy-dwarf-team/etch/commit/8e6f277858231c75f6b0a2490a0543111dd5ea85))
* **extension:** wait for CWTools' rules folder to stop changing before saying it is empty ([#767](https://github.com/happy-dwarf-team/etch/issues/767)) ([b19b881](https://github.com/happy-dwarf-team/etch/commit/b19b881fe5ce04c8aef073387006b24ae20c9711))
* **extension:** when you delete the pinned window from its file, the window list stays, and the **Undo** after **Clear** or **Reset Hand Toggles** lasts until you change what the preview shows ([#687](https://github.com/happy-dwarf-team/etch/issues/687)) ([b9a934c](https://github.com/happy-dwarf-team/etch/commit/b9a934cdc945bbbe6eeec3db1e0de9c70c03cc99))
* **extension:** with CWTools on, a missing sprite in a `.gui` file is reported once, by CWTools, where its rules check the key ([#742](https://github.com/happy-dwarf-team/etch/issues/742)) ([186f37c](https://github.com/happy-dwarf-team/etch/commit/186f37ccbdd898c6b6cadad60d55477012c0db3f))
* **layout:** the ledger's sort buttons and column headings sit where the game puts them in Proper 2K UI Enhanced, as a table now takes its width from its list's entries ([#685](https://github.com/happy-dwarf-team/etch/issues/685)) ([867a63e](https://github.com/happy-dwarf-team/etch/commit/867a63e794a8ef5d645e73cd84c997bc83cf5630))
* **mesh:** the mesh preview draws only the front of each face, as the game does, so inner layers no longer show through ([#637](https://github.com/happy-dwarf-team/etch/issues/637)) ([5fcf41a](https://github.com/happy-dwarf-team/etch/commit/5fcf41af310b57b015741fa841f67006dfb8b685))
* **particles:** a `spin` force no longer throws particles after you seek in the entity preview, and the preview starts no new effect while 1,000 run, a limit the game does not have ([#730](https://github.com/happy-dwarf-team/etch/issues/730)) ([ba866b6](https://github.com/happy-dwarf-team/etch/commit/ba866b6ccedaafcb57c9d5339c499d01ae4eb8c3))
* **particles:** a box emitter key in a sphere emitter, or the reverse, now changes the particles as it does in the game: each sphere key and its box partner set one value, and the last one wins ([#737](https://github.com/happy-dwarf-team/etch/issues/737)) ([5e0fdc1](https://github.com/happy-dwarf-team/etch/commit/5e0fdc185220634d765c1a171f82abff3a1a50be))
* **particles:** a subsystem's `sort` orders its child systems too, as the game does ([#745](https://github.com/happy-dwarf-team/etch/issues/745)) ([539f22a](https://github.com/happy-dwarf-team/etch/commit/539f22aae9d4330bb3ba9fc04cd858512dc12e92))
* **particles:** the entity preview draws an effect's parts in the game's order, and hides a trail where the game does not draw it ([#731](https://github.com/happy-dwarf-team/etch/issues/731)) ([4ddb076](https://github.com/happy-dwarf-team/etch/commit/4ddb076853f45ed9c1d7c23e7dab4a8c76e19f68))
* **particles:** the entity preview reads `sort`, `emitter_type` and a curve's `op` as the game does, a curve without `op` adds, and a warning marks a word the game skips ([#734](https://github.com/happy-dwarf-team/etch/issues/734)) ([483b49e](https://github.com/happy-dwarf-team/etch/commit/483b49ec0580f94722036415318dc25bf774c687))
* **particles:** the entity preview reads a force's `type` as the game does, and a warning marks a type the game skips ([#733](https://github.com/happy-dwarf-team/etch/issues/733)) ([4923f87](https://github.com/happy-dwarf-team/etch/commit/4923f87752d277a7122049594426b73d679d3699))
* **particles:** the entity preview reads a subsystem's `position` and `color` as the game does, and a warning marks a key the game does not take there ([#735](https://github.com/happy-dwarf-team/etch/issues/735)) ([b9db570](https://github.com/happy-dwarf-team/etch/commit/b9db570936b0899a7fe67cbc8089cf06ec764b40))
* **particles:** the hover on a pdxparticle's `scale` says what the game does with it: it sizes the particles and scales their speed and each move ([#738](https://github.com/happy-dwarf-team/etch/issues/738)) ([9c03712](https://github.com/happy-dwarf-team/etch/commit/9c037122eef36c01b0c23d9d69951c8b2fe6c963))
* **profiles:** draw Anbennar's achievements window on a screen 864 pixels high or less ([#671](https://github.com/happy-dwarf-team/etch/issues/671)) ([24c4b59](https://github.com/happy-dwarf-team/etch/commit/24c4b594f88c727609fa239180186e3e4ee8a43c))
* **profiles:** draw the crown land icons and the map mode buttons with the sprites the game gives them ([#672](https://github.com/happy-dwarf-team/etch/issues/672)) ([5147d5d](https://github.com/happy-dwarf-team/etch/commit/5147d5d0f15a788a5a7b354076f343a04910598a))
* **profiles:** draw the national idea icons with the sprite the game gives them ([#686](https://github.com/happy-dwarf-team/etch/issues/686)) ([6d2cad0](https://github.com/happy-dwarf-team/etch/commit/6d2cad026524b470128754e35334d773e3e1b1f8))
* **profiles:** keep Proper 2K UI Enhanced's own religion background, and draw the floating buttons of P2KE Patch - Anbennar in place ([#675](https://github.com/happy-dwarf-team/etch/issues/675)) ([016919c](https://github.com/happy-dwarf-team/etch/commit/016919c5bb1b57be484496b31055404e58f9928f))
* **profiles:** move Proper 2K UI Enhanced's naval doctrine choice by its taller professionalism bar ([#694](https://github.com/happy-dwarf-team/etch/issues/694)) ([aae2942](https://github.com/happy-dwarf-team/etch/commit/aae2942aa9a322d41e7b5bf9a86e4fe5f78b350b))
* **profiles:** place Proper 2K UI Enhanced's development pie chart by its larger sprite ([#684](https://github.com/happy-dwarf-team/etch/issues/684)) ([8977805](https://github.com/happy-dwarf-team/etch/commit/89778050aba8842f1f78bcb35e7913f9d78a04ce))
* **profiles:** place Proper 2K UI Enhanced's great projects above the building slots ([#696](https://github.com/happy-dwarf-team/etch/issues/696)) ([513a465](https://github.com/happy-dwarf-team/etch/commit/513a465f54b105f8bb6a8b3b8d9a8220f9d65702))
* **profiles:** show the default bookmark's description in the single-player lobby ([#673](https://github.com/happy-dwarf-team/etch/issues/673)) ([e8658be](https://github.com/happy-dwarf-team/etch/commit/e8658be4aff7ab879529033562444619ee151958))
* **profiles:** show the first page's achievement texts in Anbennar's achievements window ([#677](https://github.com/happy-dwarf-team/etch/issues/677)) ([55a682f](https://github.com/happy-dwarf-team/etch/commit/55a682fcb5fa0a4ee54ca313e9586ee9ac133462))


### Build

* **pins:** pin Anvil 1.27.0 ([#703](https://github.com/happy-dwarf-team/etch/issues/703)) ([8594e3e](https://github.com/happy-dwarf-team/etch/commit/8594e3e43ce479c6117edc1e648c2b2274302ff1))
* **plugin:** verify symbols by digest instead of the game's bytes ([#710](https://github.com/happy-dwarf-team/etch/issues/710)) ([69547b3](https://github.com/happy-dwarf-team/etch/commit/69547b3c6f4bbdbf58484cc68e0fb1011bd08fb7))

## [2.14.0](https://github.com/happy-dwarf-team/etch/compare/v2.13.0...v2.14.0) (2026-11-22)


### Features

* **extension:** check a script file in the live game and put the game's errors on its lines ([#579](https://github.com/happy-dwarf-team/etch/issues/579)) ([ffdcdd2](https://github.com/happy-dwarf-team/etch/commit/ffdcdd2a922de009f4fd1175271d912a2aa7d8b6))
* **extension:** colour swatches and the colour picker for font colours in .gfx files ([#583](https://github.com/happy-dwarf-team/etch/issues/583)) ([da8c74b](https://github.com/happy-dwarf-team/etch/commit/da8c74bfd1af6e7481e1a54ed3ff305184423944))
* **extension:** complete .gui files from the playset's widget types, keys, sprites and fonts ([#572](https://github.com/happy-dwarf-team/etch/issues/572)) ([b1fe2fb](https://github.com/happy-dwarf-team/etch/commit/b1fe2fb7a2ca1fb8e2e7c8351a26deb7cce009a4))
* **extension:** etch.editor.rename turns sprite references and rename off ([#584](https://github.com/happy-dwarf-team/etch/issues/584)) ([c625ae7](https://github.com/happy-dwarf-team/etch/commit/c625ae776797881725a7ba7b81e8c24792d2da71))
* **extension:** find every use of a sprite name and rename it in the mod's files ([#581](https://github.com/happy-dwarf-team/etch/issues/581)) ([ab86ac2](https://github.com/happy-dwarf-team/etch/commit/ab86ac2d4844e064fd35fd8f3dd186eb51361073))
* **extension:** list .gui widgets and .gfx sprites and fonts as document symbols ([#573](https://github.com/happy-dwarf-team/etch/issues/573)) ([20b0061](https://github.com/happy-dwarf-team/etch/commit/20b006129371ef140296a2709bdc44efee5bc503))
* **extension:** put the live game's start errors on the edited mod's files ([#570](https://github.com/happy-dwarf-team/etch/issues/570)) ([0932451](https://github.com/happy-dwarf-team/etch/commit/093245150c6d36fd70e23e4a431384c1cc5b8c38))
* **extension:** show localisation texts as inlay hints and go to their .yml line ([#568](https://github.com/happy-dwarf-team/etch/issues/568)) ([b320698](https://github.com/happy-dwarf-team/etch/commit/b32069870f5f67363a36ac661c013a8ad389c626))
* **extension:** sprite hovers and references in ten more common folders ([#585](https://github.com/happy-dwarf-team/etch/issues/585)) ([ae72a73](https://github.com/happy-dwarf-team/etch/commit/ae72a7343b8f00a20ec3d8170a48c4957a22f561))
* **extension:** sprite thumbnails beside the line numbers ([#587](https://github.com/happy-dwarf-team/etch/issues/587)) ([119ebb0](https://github.com/happy-dwarf-team/etch/commit/119ebb00fdc3cf52262e759f37c0552491c042af))
* **media:** pnpm media evidence, screenshots for a pull request's Evidence ([#598](https://github.com/happy-dwarf-team/etch/issues/598)) ([f4d1334](https://github.com/happy-dwarf-team/etch/commit/f4d13341a105e3f47394eec65b0b60466a0d8412))
* **media:** six art loops and the outline loop shot again ([#590](https://github.com/happy-dwarf-team/etch/issues/590)) ([0b7e393](https://github.com/happy-dwarf-team/etch/commit/0b7e393a76f97f29a54158568d84aec0df1c17d0))
* **media:** the hero's demo loop in five chapters, from an open take ([#599](https://github.com/happy-dwarf-team/etch/issues/599)) ([a2477f1](https://github.com/happy-dwarf-team/etch/commit/a2477f1ae8d77a1aa7e7145a494fa67dc5f99e47))
* **media:** the run live clip, script run and checked in the game from the editor ([#600](https://github.com/happy-dwarf-team/etch/issues/600)) ([b67cb9f](https://github.com/happy-dwarf-team/etch/commit/b67cb9f458954b8c4b978ac35e40e0f145fdf2fe))
* **profiles:** a rule's chartSize, and the estates view's pie chart at 32 × 32 ([#614](https://github.com/happy-dwarf-team/etch/issues/614)) ([d1ee281](https://github.com/happy-dwarf-team/etch/commit/d1ee28196d4d75860fea7d2917d47f5aa25ba72d))
* **profiles:** a rule's slider, and the patriarch authority's marker where eu4.exe puts it ([#615](https://github.com/happy-dwarf-team/etch/issues/615)) ([a26978a](https://github.com/happy-dwarf-team/etch/commit/a26978a28e0232c1dcc653fa73403f49279e4dd0))
* warn about a second province history and a tag without a history file, summed up per mod ([#567](https://github.com/happy-dwarf-team/etch/issues/567)) ([9e96ea3](https://github.com/happy-dwarf-team/etch/commit/9e96ea38d0700970250f11d8c74bc8903cce80cc))


### Bug Fixes

* **compare:** measure a window the game holds twice once with the profiles too ([#613](https://github.com/happy-dwarf-team/etch/issues/613)) ([7020a25](https://github.com/happy-dwarf-team/etch/commit/7020a257dd55ba1caaf10c6ac1ee095c87209093))
* **core:** a live snapshot's table headings head their columns, not adopted copies ([#607](https://github.com/happy-dwarf-team/etch/issues/607)) ([d63a35c](https://github.com/happy-dwarf-team/etch/commit/d63a35cf250ed4896ef0d4315ec21703b932fcdd))
* **core:** an adopted scrollbar in a live snapshot draws the buttons the game showed ([#608](https://github.com/happy-dwarf-team/etch/issues/608)) ([d0913a9](https://github.com/happy-dwarf-team/etch/commit/d0913a9bb0c249771a73deece541d145efb081e3))
* **core:** keep the operators the parser skipped in Check File's run files ([#588](https://github.com/happy-dwarf-team/etch/issues/588)) ([cf3d6d1](https://github.com/happy-dwarf-team/etch/commit/cf3d6d18f450889730201ddf7b5588f4402bc82f))
* **core:** read localisation files and .tga textures as the game does ([#595](https://github.com/happy-dwarf-team/etch/issues/595)) ([9ed1129](https://github.com/happy-dwarf-team/etch/commit/9ed11291d5fa563ed9a2f861e849db6ad5557c8f))
* **core:** show the first localisation value of a key, as the game does ([#594](https://github.com/happy-dwarf-team/etch/issues/594)) ([f27bc8d](https://github.com/happy-dwarf-team/etch/commit/f27bc8de78711adefd39f886c2a121d5ef3aef12))
* **corpus:** leave a player's Anvil in the Steam folder out of the capture host ([#619](https://github.com/happy-dwarf-team/etch/issues/619)) ([ee2bc37](https://github.com/happy-dwarf-team/etch/commit/ee2bc378c9e633b988346fa88c619cc7211680aa))
* **extension:** answer the achievements notice in any playset and report ready after the save loads ([#597](https://github.com/happy-dwarf-team/etch/issues/597)) ([f5a2e22](https://github.com/happy-dwarf-team/etch/commit/f5a2e2239d4efa59827422e3ddaf610da5bb3d58))
* **extension:** say one error.log line, one character, in the run and check notifications ([#601](https://github.com/happy-dwarf-team/etch/issues/601)) ([1662678](https://github.com/happy-dwarf-team/etch/commit/166267815f52a2c8245959c94fa7dbdb7c068327))
* **layout:** anchor a window's background at the window's corner ([#611](https://github.com/happy-dwarf-team/etch/issues/611)) ([14715b5](https://github.com/happy-dwarf-team/etch/commit/14715b5a12e7d84767391663611b5e63f6b81632))
* **live-game:** split an error.log line where the game went on with the next message ([#582](https://github.com/happy-dwarf-team/etch/issues/582)) ([bb42be6](https://github.com/happy-dwarf-team/etch/commit/bb42be632857bc58d56e993c564db8c55dc4c243))
* **profiles:** the lobby's religion icon without a secondary religion ([#612](https://github.com/happy-dwarf-team/etch/issues/612)) ([f6eabcb](https://github.com/happy-dwarf-team/etch/commit/f6eabcbcbc95a292ffa3c70079d27e7ad7250eec))


### Build

* **pins:** pin Anvil 1.26.0 and Bellows 2.2.0 ([#621](https://github.com/happy-dwarf-team/etch/issues/621)) ([2145648](https://github.com/happy-dwarf-team/etch/commit/21456480c16287f43284b0d102219680829fd6f4))

## [2.13.0](https://github.com/happy-dwarf-team/etch/compare/v2.12.0...v2.13.0) (2026-11-20)


### Features

* a live snapshot draws the sprites, frames and flags the game's code set ([#562](https://github.com/happy-dwarf-team/etch/issues/562)) ([65d4350](https://github.com/happy-dwarf-team/etch/commit/65d4350f0fce2775dfb2536c5ab388024b8372b5))
* a live snapshot draws the textures, rebels and pie charts the game's code set ([#563](https://github.com/happy-dwarf-team/etch/issues/563)) ([4a8ee3b](https://github.com/happy-dwarf-team/etch/commit/4a8ee3bef339d9cd609a730a2bed4ed9c03c8a55))
* check the encoding of script files as the game reads them ([#444](https://github.com/happy-dwarf-team/etch/issues/444)) ([2d4e4fe](https://github.com/happy-dwarf-team/etch/commit/2d4e4fed5c3421b9c33e82c88986f5a222651d87))
* **core:** a mod's country history that does not replace the game's, which the game reads too ([#549](https://github.com/happy-dwarf-team/etch/issues/549)) ([83d123f](https://github.com/happy-dwarf-team/etch/commit/83d123f881f32278ef9057688aeaf396399644ad))
* **core:** a playset without PIR, NAT or REB, which the game stops without ([#551](https://github.com/happy-dwarf-team/etch/issues/551)) ([125d503](https://github.com/happy-dwarf-team/etch/commit/125d503fe73310c913cca701f76c99781ff3b6bf))
* **core:** canals of default.map without their bitmap or outside the river map ([#524](https://github.com/happy-dwarf-team/etch/issues/524)) ([d515518](https://github.com/happy-dwarf-team/etch/commit/d5155186bd5c58117b87805ab4b405ee08763be5))
* **core:** check a great project's start as a province id ([#476](https://github.com/happy-dwarf-team/etch/issues/476)) ([76114c3](https://github.com/happy-dwarf-team/etch/commit/76114c3b7b37b3c69e0274107d1ebe1c2b0d4db4))
* **core:** check a war goal's province as a province id ([#470](https://github.com/happy-dwarf-team/etch/issues/470)) ([848b14d](https://github.com/happy-dwarf-team/etch/commit/848b14d568a9f45cdb6c0bfe23ca290657d44603))
* **core:** check advisor's advisor type and change_graphical_culture's culture ([#462](https://github.com/happy-dwarf-team/etch/issues/462)) ([de9304c](https://github.com/happy-dwarf-team/etch/commit/de9304c156ffa562eaa2c5288c69e17450452368))
* **core:** check province ids and names in customizable_localization ([#466](https://github.com/happy-dwarf-team/etch/issues/466)) ([51db138](https://github.com/happy-dwarf-team/etch/commit/51db1380bc3b7a389d2b8959a7c5f5b42b8b138e))
* **core:** check province ids of six keys only mods give integers ([#464](https://github.com/happy-dwarf-team/etch/issues/464)) ([3b553d5](https://github.com/happy-dwarf-team/etch/commit/3b553d5acd1743c705b75f9da6f5ba204808eda4))
* **core:** check province ids passed to scripted effects and triggers ([#463](https://github.com/happy-dwarf-team/etch/issues/463)) ([40fc095](https://github.com/happy-dwarf-team/etch/commit/40fc095f804a72af866a85274c8350dd59cfccc9))
* **core:** check the encoding of customizable_localization script files ([#465](https://github.com/happy-dwarf-team/etch/issues/465)) ([c350cf7](https://github.com/happy-dwarf-team/etch/commit/c350cf7dbf5f883453ac103e554bca027eca5861))
* **core:** check the negative province ids of the map's continent file ([#480](https://github.com/happy-dwarf-team/etch/issues/480)) ([b64bd88](https://github.com/happy-dwarf-team/etch/commit/b64bd8866fa8fc07d8372976a84a95d7f03855cd))
* **core:** check the province ids of the map's climate file ([#477](https://github.com/happy-dwarf-team/etch/issues/477)) ([395a32b](https://github.com/happy-dwarf-team/etch/commit/395a32b2b0c4287d103b9a91876ef309a43f0d73))
* **core:** check the province lists of colonial regions, trade company regions and trade nodes ([#471](https://github.com/happy-dwarf-team/etch/issues/471)) ([dbeeb36](https://github.com/happy-dwarf-team/etch/commit/dbeeb36ac08925c952ec5622c64830f4627b5106))
* **core:** country files common/country_tags names that the playset lacks ([#531](https://github.com/happy-dwarf-team/etch/issues/531)) ([b39d04f](https://github.com/happy-dwarf-team/etch/commit/b39d04f23430ba6bdad03f81c07a0bbfc302803b))
* **core:** country tags the game leaves out, a duplicate or not three characters long ([#542](https://github.com/happy-dwarf-team/etch/issues/542)) ([30040e0](https://github.com/happy-dwarf-team/etch/commit/30040e033390cd3bd73638e5822c811fd3151845))
* **core:** flag negative province ids and province ids in block members ([#432](https://github.com/happy-dwarf-team/etch/issues/432)) ([f56a445](https://github.com/happy-dwarf-team/etch/commit/f56a44527d0fcc9241c25890735670649267a66b))
* **core:** map files default.map names that the playset lacks ([#530](https://github.com/happy-dwarf-team/etch/issues/530)) ([e161c29](https://github.com/happy-dwarf-team/etch/commit/e161c295756939bdeb785036aa086040f2591454))
* **core:** report what the game logs about a country file's color and name lists ([#554](https://github.com/happy-dwarf-team/etch/issues/554)) ([a73796d](https://github.com/happy-dwarf-team/etch/commit/a73796dbd9eb53f7c41017d259b0e8249ae5cf39))
* **core:** technology tables common/technology.txt names that the playset lacks ([#538](https://github.com/happy-dwarf-team/etch/issues/538)) ([fc5c46b](https://github.com/happy-dwarf-team/etch/commit/fc5c46b81ff3528c3e24a99a9cd759e6923c0691))
* **core:** the ids and colours of the map's definition file that the game stores unchecked ([#514](https://github.com/happy-dwarf-team/etch/issues/514)) ([63b12a9](https://github.com/happy-dwarf-team/etch/commit/63b12a9fc7d51f6e34688b41d7e4033c299266f2))
* **core:** the negative province ids of the map's positions file ([#501](https://github.com/happy-dwarf-team/etch/issues/501)) ([0e521fd](https://github.com/happy-dwarf-team/etch/commit/0e521fdbccaf275fcb897c2ad77e5d67a7734bb0))
* **core:** the negative province ids of the map's province group file ([#505](https://github.com/happy-dwarf-team/etch/issues/505)) ([0a3cfc2](https://github.com/happy-dwarf-team/etch/commit/0a3cfc2e7caab401ca9f9f96e46e88b1ae461a6f))
* **core:** the province ids of a religion's holy sites ([#506](https://github.com/happy-dwarf-team/etch/issues/506)) ([af805a8](https://github.com/happy-dwarf-team/etch/commit/af805a85b12094c3d9652548e8d6e6feff9e7a96))
* **core:** the province ids of the map's adjacencies file ([#503](https://github.com/happy-dwarf-team/etch/issues/503)) ([6972da8](https://github.com/happy-dwarf-team/etch/commit/6972da81337c877a2515a38ec8a77db54de5e89e))
* **core:** the province ids of the map's trade winds file ([#494](https://github.com/happy-dwarf-team/etch/issues/494)) ([0169d20](https://github.com/happy-dwarf-team/etch/commit/0169d203edaa970399fdba34711d4c45ba83eb46))
* **core:** warn about a history/provinces file the game never reads ([#473](https://github.com/happy-dwarf-team/etch/issues/473)) ([a6b1212](https://github.com/happy-dwarf-team/etch/commit/a6b121246533db779ba8079f0388a8a0bb32b834))
* **core:** warn about has_idea's unknown idea, which crashes the tooltip after its log line ([#438](https://github.com/happy-dwarf-team/etch/issues/438)) ([3abe331](https://github.com/happy-dwarf-team/etch/commit/3abe3317439fab2b0733601d6654abc33f5f7f34))
* **entity:** name a state event's particle that no .asset file defines ([#527](https://github.com/happy-dwarf-team/etch/issues/527)) ([f430f25](https://github.com/happy-dwarf-team/etch/commit/f430f25a9bebd44e403d94824017d0e9a642699d))
* **entity:** name the particle effects a state's events start ([#522](https://github.com/happy-dwarf-team/etch/issues/522)) ([167ea99](https://github.com/happy-dwarf-team/etch/commit/167ea994288108b72140378af128a2fb0a3ba53b))
* **extension:** link and preview asset paths in .gfx and .asset files ([#445](https://github.com/happy-dwarf-team/etch/issues/445)) ([3a86d55](https://github.com/happy-dwarf-team/etch/commit/3a86d5501a6582133858fee45c6b68840ac8117e))
* **extension:** preview .mesh files with their textures and animations ([#455](https://github.com/happy-dwarf-team/etch/issues/455)) ([2098cb6](https://github.com/happy-dwarf-team/etch/commit/2098cb6c7ae06ffa8c61b7c5c6f0457e17efab90))
* **extension:** preview DDS and TGA textures ([#443](https://github.com/happy-dwarf-team/etch/issues/443)) ([4b147aa](https://github.com/happy-dwarf-team/etch/commit/4b147aa317501bea0a1bf33a5f9ffdddb70e9488))
* **extension:** read .mesh and .anim files and show their facts on hover ([#449](https://github.com/happy-dwarf-team/etch/issues/449)) ([f7ef418](https://github.com/happy-dwarf-team/etch/commit/f7ef4183a618c40e6864467f1123ded1c2e08c9e))
* **extension:** show a render of the mesh in the hover of a mesh path ([#456](https://github.com/happy-dwarf-team/etch/issues/456)) ([af5c7fc](https://github.com/happy-dwarf-team/etch/commit/af5c7fc99d0d00548c903221a6053d32aaf73b6b))
* **extension:** show a sprite's texture on hover and go to its definition in .gui files ([#448](https://github.com/happy-dwarf-team/etch/issues/448)) ([a2863ef](https://github.com/happy-dwarf-team/etch/commit/a2863effee4a32faf8428e016ea38bab53f0cea3))
* **extension:** show the sprite of an event picture, mission icon or privilege icon on hover ([85568f8](https://github.com/happy-dwarf-team/etch/commit/85568f8bedb93787ce1ba25b25244e7f4fd9d625))
* **extension:** sprite hovers for event pictures, mission and privilege icons ([#453](https://github.com/happy-dwarf-team/etch/issues/453)) ([85568f8](https://github.com/happy-dwarf-team/etch/commit/85568f8bedb93787ce1ba25b25244e7f4fd9d625))
* **media:** website loops rebuilt after the maintainer's review ([#491](https://github.com/happy-dwarf-team/etch/issues/491)) ([1f552d6](https://github.com/happy-dwarf-team/etch/commit/1f552d67134a587739124221ed6f718169293abb))
* **mesh:** a Date slider picks a map tree's season column as the game does ([#532](https://github.com/happy-dwarf-team/etch/issues/532)) ([012a874](https://github.com/happy-dwarf-team/etch/commit/012a874274a09fa7945b8962e42bbadfb576244e))
* **mesh:** a Ground colour under a map tree ([#521](https://github.com/happy-dwarf-team/etch/issues/521)) ([89e01f8](https://github.com/happy-dwarf-team/etch/commit/89e01f8763d00db786ab30261ead5d04b0482c30))
* **mesh:** a map tree's season colour from Tree_season.bmp ([#523](https://github.com/happy-dwarf-team/etch/issues/523)) ([d537321](https://github.com/happy-dwarf-team/etch/commit/d53732147d9956be3043b5ced6f5f67956e5fb0e))
* **mesh:** a map tree's tint map, with a Turn slider ([#519](https://github.com/happy-dwarf-team/etch/issues/519)) ([c0855f0](https://github.com/happy-dwarf-team/etch/commit/c0855f0986f6c2286608ee004905d6e18029e2ea))
* **mesh:** a Place box takes a map tree's ground colour from the map's colour maps ([#536](https://github.com/happy-dwarf-team/etch/issues/536)) ([8204ae6](https://github.com/happy-dwarf-team/etch/commit/8204ae61677009a7ad17db8959745ed679ef46cf))
* **mesh:** a Region box draws a colonial nation's region colour as the game does ([#537](https://github.com/happy-dwarf-team/etch/issues/537)) ([efb3b78](https://github.com/happy-dwarf-team/etch/commit/efb3b78a398b0d4e9fc997f4d78d58546f790d24))
* **mesh:** a Snow slider for PdxMeshSnow parts and map trees ([#512](https://github.com/happy-dwarf-team/etch/issues/512)) ([04c0ebf](https://github.com/happy-dwarf-team/etch/commit/04c0ebf13c1023a4ef078bb11452709cd95afc7f))
* **mesh:** an LOD auto choice picks the level by camera distance, as the game does ([#558](https://github.com/happy-dwarf-team/etch/issues/558)) ([4f8521a](https://github.com/happy-dwarf-team/etch/commit/4f8521a50e0aa04dcf50a126df4faa6dd87f20c5))
* **mesh:** draw a country's flag on PdxMeshTextureAtlas parts ([#499](https://github.com/happy-dwarf-team/etch/issues/499)) ([bc34119](https://github.com/happy-dwarf-team/etch/commit/bc341197cc5e67c85e9cea9d23bb6605198edd51))
* **mesh:** find a mesh's texture by its file name in another folder, as the game does ([#541](https://github.com/happy-dwarf-team/etch/issues/541)) ([0fb231e](https://github.com/happy-dwarf-team/etch/commit/0fb231eba70bbd99a1c2b83d54804a3ec8d92806))
* **mesh:** normal and specular maps and the game's light in the mesh preview ([#492](https://github.com/happy-dwarf-team/etch/issues/492)) ([48a637f](https://github.com/happy-dwarf-team/etch/commit/48a637f702fa1209e952b9c286eb135297eebfa2))
* **mesh:** preview an .asset entity with its attachments, states and scale ([#496](https://github.com/happy-dwarf-team/etch/issues/496)) ([bb3840e](https://github.com/happy-dwarf-team/etch/commit/bb3840eeaa2a02ceed55da4c02cdc79046142d7f))
* **profile:** area and region names from the map in sample data ([#489](https://github.com/happy-dwarf-team/etch/issues/489)) ([6dce3a1](https://github.com/happy-dwarf-team/etch/commit/6dce3a1f71f1ba49d85845bf75953a6bc910ddad))
* warn about idea group and idea names that crash the game ([#433](https://github.com/happy-dwarf-team/etch/issues/433)) ([6e4bb3a](https://github.com/happy-dwarf-team/etch/commit/6e4bb3a3dbbbbba723c0552e1e54d34e2ac181af))
* warn about policy, religion, rebel, disaster and icon names whose tooltip crashes ([#434](https://github.com/happy-dwarf-team/etch/issues/434)) ([0a009c4](https://github.com/happy-dwarf-team/etch/commit/0a009c4b075e1baa98e7dc6d1e44899f675829b7))
* warn about province ids the map does not have ([#431](https://github.com/happy-dwarf-team/etch/issues/431)) ([9231ded](https://github.com/happy-dwarf-team/etch/commit/9231ded70bea817b10e02f1b62a27780b40886a5))
* warn about unknown institution, estate agenda and spawned rebel names ([#435](https://github.com/happy-dwarf-team/etch/issues/435)) ([e415f81](https://github.com/happy-dwarf-team/etch/commit/e415f81abdb07bbf43ba142ca7c7a795fc64484e))


### Bug Fixes

* **asset:** a mesh hover's render draws only the most detailed level of detail ([#546](https://github.com/happy-dwarf-team/etch/issues/546)) ([84f2248](https://github.com/happy-dwarf-team/etch/commit/84f224803c22d3d42b36629a5d6c7037780956ef))
* **core:** check had_active_policy's policy as a trigger that crashes on evaluation ([#437](https://github.com/happy-dwarf-team/etch/issues/437)) ([4cb9398](https://github.com/happy-dwarf-team/etch/commit/4cb93982dc25018357ce7daa6da04c5807445980))
* **core:** check the capture driver's --lock-minutes in crawl too, and test its arguments ([#478](https://github.com/happy-dwarf-team/etch/issues/478)) ([3dbe3a6](https://github.com/happy-dwarf-team/etch/commit/3dbe3a6a021bece748d08d54494e64d54413da28))
* **core:** do not attach an entity under itself ([#516](https://github.com/happy-dwarf-team/etch/issues/516)) ([a018e34](https://github.com/happy-dwarf-team/etch/commit/a018e34f896cefbc4751ecc73c780f2fe15057ab))
* **core:** mark remove_idea and has_not_spawned_rebels as tried in the game ([#439](https://github.com/happy-dwarf-team/etch/issues/439)) ([86a66ae](https://github.com/happy-dwarf-team/etch/commit/86a66aeea8b33505c64385224de53f9dadaa99cb))
* **core:** name a window profile's keys as written in its format errors ([#454](https://github.com/happy-dwarf-team/etch/issues/454)) ([6e5e833](https://github.com/happy-dwarf-team/etch/commit/6e5e8334590b1fb6da851880e13689bae19969c6))
* **core:** re-anchor a live snapshot's rects to the preview's resolution ([#560](https://github.com/happy-dwarf-team/etch/issues/560)) ([4365822](https://github.com/happy-dwarf-team/etch/commit/436582214369e9fd81fe8d067a0a42d3884165f3))
* **core:** read only index entries of libraryfolders.vdf as Steam libraries ([#475](https://github.com/happy-dwarf-team/etch/issues/475)) ([3439489](https://github.com/happy-dwarf-team/etch/commit/3439489f7a0db6b143098ec2746d586cc4058b5c))
* **core:** read script strings across lines and check the script they hold ([#442](https://github.com/happy-dwarf-team/etch/issues/442)) ([37c1901](https://github.com/happy-dwarf-team/etch/commit/37c19010dbd769e1a25089d39d1e766323899ebd))
* **core:** refuse a mesh bone index outside its skeleton ([#513](https://github.com/happy-dwarf-team/etch/issues/513)) ([ccf0b03](https://github.com/happy-dwarf-team/etch/commit/ccf0b0374bc568df2cefa638678da4eab8a19f41))
* **core:** say which name crashes were tried in the game ([#436](https://github.com/happy-dwarf-team/etch/issues/436)) ([eb92a09](https://github.com/happy-dwarf-team/etch/commit/eb92a09c76b6df18d6372fb167d1dc53cf05305b))
* **core:** take bytes that form UTF-8 by chance in a misread file for what they are ([#457](https://github.com/happy-dwarf-team/etch/issues/457)) ([d19e84f](https://github.com/happy-dwarf-team/etch/commit/d19e84fe5b26b16f73d2a055cba5fd8175fe6618))
* **extension:** open the script profile page's links from the Markdown preview ([#447](https://github.com/happy-dwarf-team/etch/issues/447)) ([d09dc2f](https://github.com/happy-dwarf-team/etch/commit/d09dc2f55be56f4f28dfbaceda1647973f4ac160))
* **live-game:** a pick selects the widget's keyword, as a click in the preview does ([#488](https://github.com/happy-dwarf-team/etch/issues/488)) ([8eb6c92](https://github.com/happy-dwarf-team/etch/commit/8eb6c92b6c5ba2433cbac50577976fcfb4d16c49))
* **mesh:** blend PdxMeshAlphaBlend parts by their diffuse alpha ([#510](https://github.com/happy-dwarf-team/etch/issues/510)) ([622bad9](https://github.com/happy-dwarf-team/etch/commit/622bad91548e9f67b247fc920c82b449c64b754f))
* **mesh:** cap the facts and the error box, so a short preview keeps its canvas ([#553](https://github.com/happy-dwarf-team/etch/issues/553)) ([a5cd6a4](https://github.com/happy-dwarf-team/etch/commit/a5cd6a413eff896e0e163795d24c02bf34ca2523))
* **mesh:** draw map trees as the game's tree shader does ([#507](https://github.com/happy-dwarf-team/etch/issues/507)) ([967b210](https://github.com/happy-dwarf-team/etch/commit/967b2105a78bad8144452b42d20f23149d11fecb))
* **mesh:** draw one level of detail of a mesh that has several ([#504](https://github.com/happy-dwarf-team/etch/issues/504)) ([8817b98](https://github.com/happy-dwarf-team/etch/commit/8817b9898a244588a12cd1cb7a30a7d18cf720cb))
* **mesh:** frame a mesh by its box's corners, not its sphere ([#500](https://github.com/happy-dwarf-team/etch/issues/500)) ([7060550](https://github.com/happy-dwarf-team/etch/commit/7060550d0685a89fcde9d21715df6fbb8aa0b9f7))
* **mesh:** take a shape's level of detail from its lod property, as the game does ([#543](https://github.com/happy-dwarf-team/etch/issues/543)) ([8d7fb61](https://github.com/happy-dwarf-team/etch/commit/8d7fb619a7d0e7955bc42ff77a0362a8ec5f84ab))
* **plugin:** hide the game's tooltips in pick mode ([#561](https://github.com/happy-dwarf-team/etch/issues/561)) ([a8b9917](https://github.com/happy-dwarf-team/etch/commit/a8b9917733c67cde66a331e25c3babba1df5613c))
* **profile:** the profile page reads as UTF-8 under a windows1252 files.encoding ([#490](https://github.com/happy-dwarf-team/etch/issues/490)) ([79f382f](https://github.com/happy-dwarf-team/etch/commit/79f382f380b9a9d684059844a00132a42d2bcd57))


### Reverts

* **mesh:** look a mesh's texture up in its own folder only, as the game does ([#548](https://github.com/happy-dwarf-team/etch/issues/548)) ([ac59a8b](https://github.com/happy-dwarf-team/etch/commit/ac59a8b6936934b78d9b4b79bfc3a255b3c89153))


### Build

* **pins:** pin Anvil 1.25.0, Bellows 2.1.0 and Tongs 0.37.0 ([#564](https://github.com/happy-dwarf-team/etch/issues/564)) ([5020966](https://github.com/happy-dwarf-team/etch/commit/50209668b3eefd3f10a90120cfd453ad0950875f))
* **pins:** pin Bellows 2.0.1 ([#427](https://github.com/happy-dwarf-team/etch/issues/427)) ([bf9cc70](https://github.com/happy-dwarf-team/etch/commit/bf9cc7025b3f192b6c46895b98f2187d473338ce))

## [2.12.0](https://github.com/happy-dwarf-team/etch/compare/v2.11.0...v2.12.0) (2026-11-15)


### Features

* **extension:** add scripted selectors to a window profile from common/custom_gui ([#410](https://github.com/happy-dwarf-team/etch/issues/410)) ([a717c3b](https://github.com/happy-dwarf-team/etch/commit/a717c3b67d4e7b60d593c0e7238c205f2bb634f7))
* **extension:** constant potentials and exclusive tests in the scripted selectors ([#415](https://github.com/happy-dwarf-team/etch/issues/415)) ([fec8a1e](https://github.com/happy-dwarf-team/etch/commit/fec8a1e36a7e45384b541462c1d64abecb823ed8))
* **extension:** label scripted selectors with the playset's localisation ([#417](https://github.com/happy-dwarf-team/etch/issues/417)) ([96cf1d5](https://github.com/happy-dwarf-team/etch/commit/96cf1d5fb2c8c130cd108d448e46eecfb5c424c1))
* **extension:** link a script profile's names to where they are written ([#409](https://github.com/happy-dwarf-team/etch/issues/409)) ([844ea09](https://github.com/happy-dwarf-team/etch/commit/844ea0960d2f70772d7d60f218524d4e3aab4db7))
* **extension:** one scripted selector for widgets with the same potential ([#419](https://github.com/happy-dwarf-team/etch/issues/419)) ([7484777](https://github.com/happy-dwarf-team/etch/commit/7484777500805a2e96ebecb602bdd2c27d6a58b5))
* **extension:** show the script profile's numbers above the measured blocks ([#413](https://github.com/happy-dwarf-team/etch/issues/413)) ([efe7021](https://github.com/happy-dwarf-team/etch/commit/efe7021a9722d24998c015c82ddaa11802f4dbe6))


### Bug Fixes

* **corpus:** leave game_calls out of the host's Tongs settings, a retired setting from Tongs 0.35 ([#412](https://github.com/happy-dwarf-team/etch/issues/412)) ([f2a5d70](https://github.com/happy-dwarf-team/etch/commit/f2a5d708e626901abe64c31e6485640f54cfb138))
* **corpus:** Prepare leaves out game_calls, a retired setting from Tongs 0.35 ([f2a5d70](https://github.com/happy-dwarf-team/etch/commit/f2a5d708e626901abe64c31e6485640f54cfb138))
* **extension:** add no scripted rule for a selector the profile already had ([#414](https://github.com/happy-dwarf-team/etch/issues/414)) ([b9563b9](https://github.com/happy-dwarf-team/etch/commit/b9563b9802327afe6dc95b01f27e8eab213f7aa5))
* **extension:** keep a widget a lower layer has a selector of out of a shared one ([#423](https://github.com/happy-dwarf-team/etch/issues/423)) ([4a853a7](https://github.com/happy-dwarf-team/etch/commit/4a853a7afe23a1bc46b320372934fc15cb5bdbf7))
* **extension:** script profile lenses only on the copy the playset loads ([#416](https://github.com/happy-dwarf-team/etch/issues/416)) ([6c8de66](https://github.com/happy-dwarf-team/etch/commit/6c8de668c765904f84b234f8a22759ac6ea98d2c))
* **live-game:** Pick mode finds widgets in a .gui file with a byte order mark ([7998397](https://github.com/happy-dwarf-team/etch/commit/799839735fa2d5ba6410d23f018965717627c1a3))
* **live-game:** pick mode finds widgets in a .gui file with a byte order mark ([#422](https://github.com/happy-dwarf-team/etch/issues/422)) ([7998397](https://github.com/happy-dwarf-team/etch/commit/799839735fa2d5ba6410d23f018965717627c1a3))
* **profile:** a widget named after a group keeps a selector of its own ([#421](https://github.com/happy-dwarf-team/etch/issues/421)) ([709218a](https://github.com/happy-dwarf-team/etch/commit/709218ae4316eeb2f9925e5298e7f0e24b4363f5))


### Build

* **pins:** pin Anvil 1.24.0 ([#425](https://github.com/happy-dwarf-team/etch/issues/425)) ([b383abe](https://github.com/happy-dwarf-team/etch/commit/b383abe40fdccf55f2c12dd965d5754f1c6f19ee))
* **pins:** pin Tongs 0.36.0 ([#426](https://github.com/happy-dwarf-team/etch/issues/426)) ([f80f550](https://github.com/happy-dwarf-team/etch/commit/f80f5507855c0cea7eacc672d712e7a973720740))

## [2.11.0](https://github.com/happy-dwarf-team/etch/compare/v2.10.0...v2.11.0) (2026-11-15)


### Features

* **Etch: Show Latest Script Profile** also shows the scripted triggers, whose time is part of the triggers too, and names church aspects and scripted triggers instead of their raw keys. It reads the script profiler of Anvil 1.22 or newer. ([#407](https://github.com/happy-dwarf-team/etch/issues/407)) ([1e228dc](https://github.com/happy-dwarf-team/etch/commit/1e228dcdf5aa9c6d187b322f7bcd87ed7a840e07))


### Build

* Etch's live game uses Anvil 1.23.0, Bellows 2.0.0 and Tongs 0.35.0. ([#405](https://github.com/happy-dwarf-team/etch/issues/405)) ([57288f5](https://github.com/happy-dwarf-team/etch/commit/57288f5a9d3aa2c4537ab9113c002673a189a1b0)) ([#408](https://github.com/happy-dwarf-team/etch/issues/408)) ([e1bda91](https://github.com/happy-dwarf-team/etch/commit/e1bda91d169d37649c22729ccec69e82b6812606))

## [2.10.0](https://github.com/happy-dwarf-team/etch/compare/v2.9.0...v2.10.0) (2026-11-13)


### Features

* On Linux, Etch's live game runs through Steam's Proton: it finds Steam, Proton and the game's prefix and starts the game as Steam does, so start, compare, snapshot and pick work there too. Windows works as before. ([#403](https://github.com/happy-dwarf-team/etch/issues/403)) ([d70ccf1](https://github.com/happy-dwarf-team/etch/commit/d70ccf13be963970ec1038b1088b201e50d34d6a))
* Window profiles can show or hide parts of a list's entries, so the preview hides a foreign great project's upgrade and boost buttons as the game does. ([#395](https://github.com/happy-dwarf-team/etch/issues/395)) ([43bad2e](https://github.com/happy-dwarf-team/etch/commit/43bad2e5557357401476be085483050f39e2800e))
* The preview draws the ledger's sort buttons, laid out as the game's columns (`place.table` in window profiles). ([#399](https://github.com/happy-dwarf-team/etch/issues/399)) ([e1ec344](https://github.com/happy-dwarf-team/etch/commit/e1ec344f55dc4e75dc0b9e90d656e96a4beaaf67))
* **Etch: Show Latest Script Profile** opens the newest file of Anvil's script profiler as a page with the slowest triggers and effects and what they belong to. The profiler comes with Anvil 1.22. ([#397](https://github.com/happy-dwarf-team/etch/issues/397)) ([a2af7fd](https://github.com/happy-dwarf-team/etch/commit/a2af7fdde5d3dba77c7dec9ba6993929ebc23040))


### Bug Fixes

* The coverage measure no longer counts the main menu's hidden second settings window as drawn. ([#400](https://github.com/happy-dwarf-team/etch/issues/400)) ([c91cf52](https://github.com/happy-dwarf-team/etch/commit/c91cf52fe793141f5f0464a326d2d93769c86439))
* The preview is closer to the game in building slots, great projects, river and strait marks, the stability marker, the relations count and the lobby options. ([#393](https://github.com/happy-dwarf-team/etch/issues/393)) ([f92c80e](https://github.com/happy-dwarf-team/etch/commit/f92c80e078f1be7488ae3a2bc400db4a2647e7aa))


### Build

* Etch's live game also loads Anvil's `anvil-map` and `anvil-script`, so a mod that uses plugin map modes, plugin effects or `has_dlc = "anvil:<id>"` behaves as in a player's game. ([#402](https://github.com/happy-dwarf-team/etch/issues/402)) ([7e1a721](https://github.com/happy-dwarf-team/etch/commit/7e1a7214916c86b74862f91a69b384cf998f3299))
* Etch's live game uses Anvil 1.22.0. ([#394](https://github.com/happy-dwarf-team/etch/issues/394)) ([3910a40](https://github.com/happy-dwarf-team/etch/commit/3910a4038fb571d3b39d7ac80f12651506baa694)) ([#404](https://github.com/happy-dwarf-team/etch/issues/404)) ([8fc330c](https://github.com/happy-dwarf-team/etch/commit/8fc330cdf80e16f9bc7eec898b8a40f2332d0291))
* Etch's live game uses Bellows 1.8.0. ([#396](https://github.com/happy-dwarf-team/etch/issues/396)) ([a075344](https://github.com/happy-dwarf-team/etch/commit/a075344e9289910521ae59c40a05280486d47a99))
* Etch's live game uses Tongs 0.33.0. ([#391](https://github.com/happy-dwarf-team/etch/issues/391)) ([3541e0f](https://github.com/happy-dwarf-team/etch/commit/3541e0f3a66536da3a3136784d8476806e242114))

## [2.9.0](https://github.com/happy-dwarf-team/etch/compare/v2.8.1...v2.9.0) (2026-11-12)

### Features

* **Etch: Run Selection in the Live Game** (or **in the Province on Screen**) runs the selected effects in Etch's own copy of the game, and **Check Selection as Trigger** says whether a trigger is true, with the game's errors in Problems. Not in ironman or multiplayer. ([#388](https://github.com/happy-dwarf-team/etch/issues/388)) ([8d61a43](https://github.com/happy-dwarf-team/etch/commit/8d61a43a705d7714e6529c365984163f28a28055))

## [2.8.1](https://github.com/happy-dwarf-team/etch/compare/v2.8.0...v2.8.1) (2026-11-12)


### Build

* **pins:** pin Anvil 1.20.0, Bellows 1.7.0 and Tongs 0.31.0 ([#385](https://github.com/happy-dwarf-team/etch/issues/385)) ([8988c3b](https://github.com/happy-dwarf-team/etch/commit/8988c3ba5ddabda0db1cc7758231b1d6399e2c5c))
* **pins:** pin Tongs 0.32.0 ([#387](https://github.com/happy-dwarf-team/etch/issues/387)) ([acce266](https://github.com/happy-dwarf-team/etch/commit/acce266f548e99ca0f93f5dc283a4553c63fda8e))

## [2.8.0](https://github.com/happy-dwarf-team/etch/compare/v2.7.0...v2.8.0) (2026-11-11)

Most of this release comes from taking the coverage survey's Anbennar views again from the game and closing the gaps they showed. Over the survey's captures of Verne in 1444 at 1920×1080, the preview without a game now shows or hides the same widgets as the game for 99.4% of them, and places 99.1% where the game does; before this release it was 97.0% and 96.6%. Part of that rise is the survey's own: it no longer measures one state the game does not draw (see the corpus fixes below). On Kobildzan, an Anbennar country kept aside as an unseen check, it is 99.2% and 98.9%, though some fixes below were drawn from it and from Bluescale; in the base game's views it is 99.0% and 98.5%. The figures compare the preview's layout with the survey's captures of the game, widget by widget. The live preview itself changes only with the religion view's background and the ages view's picture below.

### Features

* **profiles:** A box the game fills with a whole number now gets one in the preview: window profiles have a generated `integer` (`1`, `3`, `12`, …) beside `number` (`12.3`). The province view's fort level (`fort_number`) and a foreign province's military technology (`miltech_value`) use it; with `12.3` the fort level wrapped onto two lines and the technology was a pixel too wide. Six province views of the survey now get the game's sizes, in the base game and Anbennar, and none got worse ([#362](https://github.com/happy-dwarf-team/etch/issues/362)) ([83f5481](https://github.com/happy-dwarf-team/etch/commit/83f548128c41cb0797e8e392554ceaf624a71453))
* **profiles:** A window profile's rule can name the sprite the game's code sets for a widget (`"sprite": { "<path>": "GFX_…" }`, described in `docs/window-profiles.md`), and the preview draws that sprite as named, without the `_large` and `_huge` variants the window's size steps pick for the `.gui`'s sprite; the live and the offline preview both use it. The religion view's background is the first use: the game draws its standard sprite at every screen height, where the preview drew the `_huge` one at 1920×1080. Every religion view of the survey now has the game's background rectangle, in the base game and Anbennar; at 1280×720 nothing changes, as the standard sprite was drawn there already ([#374](https://github.com/happy-dwarf-team/etch/issues/374)) ([f8d169c](https://github.com/happy-dwarf-team/etch/commit/f8d169ca59563ef6b5b32bea0f8925fde7b97c97))
* **profiles:** The military tab's five army professionalism markers now show in the preview, each at its level's place along the bar and with its level's sprite (`GFX_pa_rank_1` to `_5`), as the game places them. A window profile can now place a repeater's entries along a bar of the window (`place.along`, described in `docs/window-profiles.md`). Every marker landed on the game's pixel in the survey's military tabs, in the base game and Anbennar, at both resolutions ([#357](https://github.com/happy-dwarf-team/etch/issues/357)) ([1181976](https://github.com/happy-dwarf-team/etch/commit/11819764c90a767cbe4895a3fcd07e816f781832))

### Bug Fixes

* **core:** A `positionType` inside a window is no longer laid out as a 0×0 widget. The game's code only reads such a point (Anbennar's unit panel has `naval_mission_window_position`), so the survey listed it in every Anbennar unit panel as a widget the preview has and the game never created. Top-level `positionType`s, which moves and `place` read, work as before ([#366](https://github.com/happy-dwarf-team/etch/issues/366)) ([abbb36d](https://github.com/happy-dwarf-team/etch/commit/abbb36de13bd9844ef7ca306d5d837f6e94ed6ec))
* **core:** In the single-player lobby, the glows behind the chosen bookmark's shields (`shield_thin_glow`) stand on their shields, in the row the shields make, instead of at the top left corner of the screen. Every lobby view of the survey with glows got both glows' places right, in the base game and Anbennar, and none got worse ([#376](https://github.com/happy-dwarf-team/etch/issues/376)) ([6d6c07f](https://github.com/happy-dwarf-team/etch/commit/6d6c07f4a5de7ffc40ec4e114c21f188644bf384))
* **corpus:** The coverage survey's live visibility no longer pairs the second, hidden copy of the main menu's settings window with the shown one's layout, which counted it as drawn where the game hides it. Anbennar's live visibility is now 100% at both resolutions. Survey tooling only; the extension does not change ([#378](https://github.com/happy-dwarf-team/etch/issues/378)) ([91430f5](https://github.com/happy-dwarf-team/etch/commit/91430f594c29b986ecb5daa4ce26d0d6e14e1c32))
* **corpus:** The coverage survey's live text measure counts the texts of the copies the game's code makes from other definitions (the ledger's sort buttons and two widgets of the stability tab), which the live preview already drew with the game's text but the measure counted as missing. Texts in profiled windows now match in every widget of the survey's sets, from 99.6–99.7% before. Survey tooling only; the extension does not change ([#377](https://github.com/happy-dwarf-team/etch/issues/377)) ([8ad0c1e](https://github.com/happy-dwarf-team/etch/commit/8ad0c1ecd90ab93f65ee97689ef6499751ccb0f2))
* **corpus:** The coverage survey leaves out a state made only of the rows of a list whose window a click closed: after the estates view's close button, Tongs still lists its rows as shown windows, while the game's screenshot shows none of them, so the survey measured a preview of windows the game does not draw. Without that state Verne's views place 99.1% of widgets as the game does instead of 97.2%, and Kobildzan's 98.9% instead of 95.8%. Survey tooling only; the extension does not change ([#379](https://github.com/happy-dwarf-team/etch/issues/379)) ([02c0e59](https://github.com/happy-dwarf-team/etch/commit/02c0e59e0a481763b0880e0082eb3dc2925dbd97))
* **profiles:** The trade tab has a profile. `sendMerchant` (closed by default) hides the choice of a node for a merchant until a click opens it, and `ourEmbargoes`, `embargoesOnUs` and `transferringTrade` (`none` by default; `some` hides the list's "none" label) follow what the country has: Russia in 1719 and Kobildzan transfer trade power, and Bluescale is embargoed. Every trade tab view of the survey now matches the game, in the base game and Anbennar. The embargo and transfer selectors were partly drawn from the two unseen countries, so their trade tab figures no longer count as unseen ([#373](https://github.com/happy-dwarf-team/etch/issues/373)) ([0068d91](https://github.com/happy-dwarf-team/etch/commit/0068d914bc9493fd8f241643ba4b4056f0c6b6e5))
* **profiles:** New selectors from the Anbennar refresh under **View ▾**: in the diplomacy view, `heir` (without an heir the game keeps the heir's name and hides the rest) and `hreMember`, and in Anbennar `rulerMage` for the mage icon; in the military tab, `unitSelect`, since the game hides the leaders' recruit and general buttons while the unit choice is open. Anbennar's scripted war wizard and planetouched commander buttons have selectors of their own, hidden by default. The top bar's `topbar_1` to `topbar_3`, which the game never shows, are hidden. 24 views of the survey improved and none got worse ([#356](https://github.com/happy-dwarf-team/etch/issues/356)) ([2a653e4](https://github.com/happy-dwarf-team/etch/commit/2a653e4e20921d0ce96ad2203d4b60c7f46d9c3c))
* **profiles:** Anbennar's lobby, its game options, find box and options, and the nation designer hide the date picker and the random New World button, which Anbennar moves off the screen and the game hides. The base game does not change ([#360](https://github.com/happy-dwarf-team/etch/issues/360)) ([2644113](https://github.com/happy-dwarf-team/etch/commit/26441131b7723fa2ae1020c596c8d7d44318a80c))
* **profiles:** Anbennar's estates view shows the crown land's modifiers and the agenda by the base game's `crownLand` and `agenda` selectors. An Anbennar rule drafted from Verne in 1444, which has neither, hid them for good. On Kobildzan (1594) and Bluescale (1472) the view went from 16 differing widgets to 6. The crown land icons still differ in size, as they do in the base game: the game draws them 32×32 where the `.gui` says 48×48. These two countries were the refresh's unseen check; this fix was made from them, so their estates figures no longer count as unseen ([#369](https://github.com/happy-dwarf-team/etch/issues/369)) ([cf74279](https://github.com/happy-dwarf-team/etch/commit/cf742790dafd6cce628eb35a758457177b0a0489))
* **profiles:** The ages view's picture is the current age's (`GFX_age_of_<age>`), as the game's code sets it, by a `sprite` rule for each value of the view's `age` selector; Anbennar keeps the base game's ages and takes the rules as they are. The survey's ages views went from 2 differing widgets to 1, in the base game and Anbennar at both resolutions; the one left is the description, whose height the game's code sets ([#375](https://github.com/happy-dwarf-team/etch/issues/375)) ([78c212c](https://github.com/happy-dwarf-team/etch/commit/78c212c476f7748a13cacf16fb804bd52f1a4c6b))
* **profiles:** The country view's tabs hide while the ideas tab's idea group choice or the new policy window is open, under a new `choice` selector, as every capture of the survey with one of them open shows. The reorganization window has a `unit` selector: with armies the game hides the fleet half. That fleets hide the army half is assumed, as no capture has a fleet's reorganization. Seven views lost their last differing widget, and at 1920×1080 33 of 58 Anbennar views now match the game in full, from 30 ([#381](https://github.com/happy-dwarf-team/etch/issues/381)) ([950282d](https://github.com/happy-dwarf-team/etch/commit/950282d7f9736478d3945f652d9579bdc2640f47))
* **profiles:** The decisions, ideas and government tabs each have a selector for the screen a click opens over part of the tab: `newPolicy`, `groupChoice` and `reformChoice` (the reform choice as the top bar's reform button opens it), closed by default. With one open, the preview hides what the game hides under it. 27 views of the survey improved and none got worse ([#361](https://github.com/happy-dwarf-team/etch/issues/361)) ([25e4c30](https://github.com/happy-dwarf-team/etch/commit/25e4c304bc0687fd38e335f53b7f7298dab61730))
* **profiles:** The diplomacy view's `heir` selector has two more values: `elective` (the election in place of the heir's line) and `hidden` (neither). A new `rivals` selector shows the player's own rivals and enemies or the note that it cannot choose rivals (the default, as for Russia in 1719), and in Anbennar `shieldGlow` lights the chosen country's shield; what makes the game light it was not found in its code, so it is set by hand. Kobildzan's diplomacy views went from 10, 10 and 2 differing widgets to 2, 2 and 1, and Bluescale's from 2–4 to 0–2. These rules were drawn from the two unseen countries, so their diplomacy figures no longer count as unseen ([#370](https://github.com/happy-dwarf-team/etch/issues/370)) ([b2cef4f](https://github.com/happy-dwarf-team/etch/commit/b2cef4f824ccd1f07881bb2be4086895e11313ba))
* **profiles:** The economy tab has a profile. Its totals, balance, inflation, war exhaustion, development base and loan sum get generated numbers instead of the `.gui`'s placeholders (`TOTAL +1234`, `War Exhaustion: 12%`), which wrapped or overflowed; a live snapshot fills in the game's values. The survey's economy views went from 4 and 5 differing widgets to 1 and 2: `incomes_total` keeps a width the game's code sets. The survey takes the economy tab at 1920×1080 only ([#363](https://github.com/happy-dwarf-team/etch/issues/363)) ([dc31c32](https://github.com/happy-dwarf-team/etch/commit/dc31c32f2ca2fa6046f98518aa54f0adf1a0a25a))
* **profiles:** More selectors for windows a click opens, all closed as the tab opens: the minimap's map mode list (`mapModeList`), the technology tab's institutions (`institutions`), the economy tab's loan list (`loanList`) and the stability tab's rebel handling (`handleRebels`). The HUD's two map mode backgrounds, which the game never shows, are hidden. 18 views of the survey improved and none got worse ([#367](https://github.com/happy-dwarf-team/etch/issues/367)) ([6a03470](https://github.com/happy-dwarf-team/etch/commit/6a03470b8d7f762ae42819d566c1571dd9216c8d))
* **profiles:** The main menu's settings show one page at a time, the game page first, under a new `page` selector; the preview drew all five pages at once. The game also builds a second, hidden copy of this window in the lobby's options, which a profile cannot tell apart, so one widget per view still differs there. Compared on Anbennar's main menu only: the stored base-game captures have no settings view ([#364](https://github.com/happy-dwarf-team/etch/issues/364)) ([718b9ab](https://github.com/happy-dwarf-team/etch/commit/718b9ab4b6c5cd232ef248046b71f7df0dd1f08d))
* **profiles:** A profile layer for Proper 2K UI Enhanced (Workshop 3290499798): this mod, and P2KE Patch - Anbennar after it, make the military tab's professionalism bar 19 px high instead of 16, so with Cradle of Civilization the tab moves down by 19 px. In the survey's first captures of the Anbennar playset with these mods at 2560×1440, the preview now places 98.0% of widgets as the game does, from 87.7% ([#384](https://github.com/happy-dwarf-team/etch/issues/384)) ([3dbf92b](https://github.com/happy-dwarf-team/etch/commit/3dbf92b95e1dc015faab30080562e353e267bd72))
* **profiles:** The Anbennar defaults after this release's fixes fit the precision corpus again, whose Verne in 1444 differs from the survey's: in the Anbennar playsets the diplomacy view starts as an Empire member that can choose rivals (`hreMember: yes`, `rivals: possible`) and the estates view without a crown land effect (`crownLand: none`); the selectors under **View ▾** still switch them. With P2KE Patch - Anbennar, which puts the random New World button back on the screen, the lobby hides only the date picker. The corpus test that predicts every capture's visibility from the shipped profiles passes again (it needs the game and runs only locally) ([#383](https://github.com/happy-dwarf-team/etch/issues/383)) ([b97f1fe](https://github.com/happy-dwarf-team/etch/commit/b97f1fee9fa1f72d64d6b31d500921a2c28b5a27))
* **profiles:** The province view's state tab keeps the province window shown under it, as the game does; the preview hid it, so no setting of the view's selectors matched the game. The survey's Anbennar state tab now differs from the game in 14 widgets instead of 195. No base-game view of the survey opens the state tab, so the base game was not compared there, although it is the same window ([#355](https://github.com/happy-dwarf-team/etch/issues/355)) ([685a589](https://github.com/happy-dwarf-team/etch/commit/685a5893ae1adaa4f9b8015fc8f5e5013afe047f))
* **profiles:** In the religion view, a selection screen opened by a click (the Orthodox icons, or Anbennar's deity choice) covers the province list and the missionaries' controls, as in the game, under a new `selection` selector; with no selection open, the icon screen is hidden. The survey's Orthodox icon view went from 14 differing widgets to 2, and Anbennar's deity choice from 8 to 1 ([#359](https://github.com/happy-dwarf-team/etch/issues/359)) ([ba721e1](https://github.com/happy-dwarf-team/etch/commit/ba721e177d38e0837a635c3ee182cb3ae3ff15ee))
* **profiles:** A rule that hid the achievements button of Anbennar's speed controls, as the survey's Anbennar captures showed, was taken out again before this release (#383): the precision corpus's Anbennar captures show the button. Nothing changes for this button ([#382](https://github.com/happy-dwarf-team/etch/issues/382)) ([eeeaed5](https://github.com/happy-dwarf-team/etch/commit/eeeaed55db6ec84f6893bc6be4d2542774414497))
* **profiles:** The province view's state tab also hides the button that opens the side panels, and the state window draws a state as a state: `make_state`, `is_territory` and `supply_depots` are hidden by default (the `a-state` rule, a state without a depot), and the state's province rows hide the core status and the trade company icon. Verne's state tab now matches the game in every widget at both resolutions (12 differed); on the unseen Bluescale and Kobildzan it went from 12 to 0 and from 16 to 5 ([#372](https://github.com/happy-dwarf-team/etch/issues/372)) ([c4be378](https://github.com/happy-dwarf-team/etch/commit/c4be37821ac8df91d8a863004eb0594d72b6aa3f))
* **profiles:** The top bar's `legitimacy` selector hides the legitimacy icon and value for a republic, devotion and unity too, not only for meritocracy, so an Anbennar republic no longer draws two of them. In Anbennar a `playerShieldGlow` selector lights the player's shield, set by hand, as its cause was not found in the game's code. Kobildzan's top bar went from 20 differing widgets to 12, and seven top bar views improved with none worse. These rules were drawn from the two unseen countries, so their top bar figures no longer count as unseen ([#371](https://github.com/happy-dwarf-team/etch/issues/371)) ([d81f2e9](https://github.com/happy-dwarf-team/etch/commit/d81f2e9d4665942a4400785a26e8041041e1f5fe))
* **profiles:** The unit panel shows the rebel suppression glow and mission icon only while the army suppresses rebels, under a new `rebelSuppression` selector (off by default). Anbennar's own rule left them out of what it hides, so the preview drew both in every Anbennar unit panel ([#365](https://github.com/happy-dwarf-team/etch/issues/365)) ([2d0810f](https://github.com/happy-dwarf-team/etch/commit/2d0810f9c9968c61ace0386e85abdb2043be211e))

## [2.7.0](https://github.com/happy-dwarf-team/etch/compare/v2.6.0...v2.7.0) (2026-11-10)


### Features

* **extension:** **Compare with Live Game**. With the live game showing a window of your mod, run **Etch: Compare with Live Game** (or the button in the live layer of `Data ▾`). Etch lays the window out as the preview draws it without a game, with the game's texts and the window profile's selectors set to what the game shows, and lists in Problems, at Information, every widget the preview places or shows otherwise than the game: in another place, only in the game or only in the preview, shown by one and hidden by the other. It compares only a snapshot of the file as it is saved now (a fresh one when the game shows the window, else the stored one), and otherwise says what to do. **Report to Etch** on an entry shows what it would send (the widget's path, the kind of difference, both rectangles, the visibility, the resolution and the versions; nothing of your mod's files or texts) and then opens a filled-in issue in your browser for you to send; Etch sends nothing by itself. For a window Etch has no profile of, what the game hides is one entry, with **Save as view** (a view of your mod's own profile that hides it) and **Open profile**. A window's entries go when you compare it again or change its file ([#348](https://github.com/happy-dwarf-team/etch/issues/348)) ([573f140](https://github.com/happy-dwarf-team/etch/commit/573f14052febe4259d0fd7870e8dfca8c8af1614))


### Bug Fixes

* **corpus:** the coverage survey's crawler reaches what it missed: Anbennar's single-player lobby and what lies behind it (the lobby was read while the main menu still faded out), and the confirmation an idea group's abandon or a unit's disband opens, which it opens and closes, never confirms. Survey tooling only; the extension does not change ([#352](https://github.com/happy-dwarf-team/etch/issues/352)) ([4922d56](https://github.com/happy-dwarf-team/etch/commit/4922d56a1da330f5fe3849eb6c7b5f69d93b3dcd))
* **profiles:** Anbennar's religion and court views have selectors under **View ▾** for what differs between Anbennar's countries: the religion's panel, the personal deity, the province list, full unity, the deity selection, and an elective court with no heir. A live snapshot sets them to what the game shows. On Bluescale, a country no rule was drafted from, the two views now differ from the game in 1 widget instead of 12 ([#349](https://github.com/happy-dwarf-team/etch/issues/349)) ([7c79b62](https://github.com/happy-dwarf-team/etch/commit/7c79b6221c7f1d347d0333fc2340bc5f2ab4db6e))

## [2.6.0](https://github.com/happy-dwarf-team/etch/compare/v2.5.4...v2.6.0) (2026-11-09)


### Features

* **core:** the province view's history panel shows four sample entries of `province_history_entry` (from `provincehistory.gui`), placed where the game places them, so a changed entry template shows in the preview. Open it with the new **History** selector under **View ▾**; as in the game, it opens over the side panel, which stays open under it ([#342](https://github.com/happy-dwarf-team/etch/issues/342), [#346](https://github.com/happy-dwarf-team/etch/issues/346)) ([f72747a](https://github.com/happy-dwarf-team/etch/commit/f72747a6e3b549ae01e80bdc3b17033a15e498cc))
* **core:** a new warning, `replace-path-hides-files`, on a mod's descriptor: a `replace_path` that names a subfolder of `interface`, `localisation`, `events`, `gfx`, `sound` or `music` hides that subfolder's files from the game (a bug in how the game lists those folders), while the preview still shows them. The warning names the files and the ways out: move them, or drop the `replace_path` ([#344](https://github.com/happy-dwarf-team/etch/issues/344)) ([c7eb76d](https://github.com/happy-dwarf-team/etch/commit/c7eb76d765b335e1ecb6414eb8604374424c5b96))


### Bug Fixes

* **core:** list box entries sit right below one another, as in the game: the list's `spacing` is no longer added between them ([#346](https://github.com/happy-dwarf-team/etch/issues/346)) ([5f0c5cd](https://github.com/happy-dwarf-team/etch/commit/5f0c5cd9fafe4ca6e42d10211d322a7d46d5c1c8))
* **core:** entries of an `OverlappingElementsBoxType` (province modifiers, core shields, the diplomacy view's flags, the decisions view's policies and others) are placed as the game places them: by the box's `format` (`left`, `right` or `center`) and `spacing`, overlapping by the game's step when they do not fit. The province view and the colonisation panel show sample modifiers ([#337](https://github.com/happy-dwarf-team/etch/issues/337)) ([31f266a](https://github.com/happy-dwarf-team/etch/commit/31f266a4df0e98a039b6898220cfecb450a1145a))
* **core:** localisation files in subfolders of `localisation` (such as `localisation/english/`) are read, as the game reads them ([#343](https://github.com/happy-dwarf-team/etch/issues/343)) ([7e98e44](https://github.com/happy-dwarf-team/etch/commit/7e98e443689471f39ae5f60084fb228f0e48fcd8))
* **core:** a fixed-size text box can be sized by the text the game's code puts in it first (`sizedBy` in a window profile). The rebels' description in the stability view now takes one line, cut with " ...", as in the game ([#338](https://github.com/happy-dwarf-team/etch/issues/338)) ([771a0ab](https://github.com/happy-dwarf-team/etch/commit/771a0abbee106766abcf5245a61978ce635e7277))
* **core:** without Cradle of Civilization the military tab hides army professionalism, its background and the slacken button and shows the plain background, as the game does; with the DLC, the naval doctrine choice moves down with the tab ([#340](https://github.com/happy-dwarf-team/etch/issues/340)) ([fb5315c](https://github.com/happy-dwarf-team/etch/commit/fb5315c70f818e59c1ac0b26cb863ce65447733a))

## [2.5.4](https://github.com/happy-dwarf-team/etch/compare/v2.5.3...v2.5.4) (2026-11-07)


### Bug Fixes

* draw a government mechanic's windows where the game puts them ([#328](https://github.com/happy-dwarf-team/etch/issues/328)) ([a103595](https://github.com/happy-dwarf-team/etch/commit/a103595f3403b0bd300bf24a7cd0b55a0819ad1e))

## [2.5.3](https://github.com/happy-dwarf-team/etch/compare/v2.5.2...v2.5.3) (2026-11-06)


### Bug Fixes

* **core:** keep a snapshot's children and three windows' rules on other countries ([#324](https://github.com/happy-dwarf-team/etch/issues/324)) ([8cde4ef](https://github.com/happy-dwarf-team/etch/commit/8cde4efb959a72f8fd65ca32cdccabae1aec9624))
* **corpus:** close every game before the lab's game lock ends ([#325](https://github.com/happy-dwarf-team/etch/issues/325)) ([297ae4e](https://github.com/happy-dwarf-team/etch/commit/297ae4ea4cdc493b8792100246d8518eb5bc8466))

## [2.5.2](https://github.com/happy-dwarf-team/etch/compare/v2.5.1...v2.5.2) (2026-11-05)


### Bug Fixes

* **core:** keep the size steps in the view a snapshot gives a window without a profile ([#316](https://github.com/happy-dwarf-team/etch/issues/316)) ([b71f57f](https://github.com/happy-dwarf-team/etch/commit/b71f57f70b3ddac2cab3df15d986eeea25593256))
* **core:** take an adopted widget's size from the snapshot ([#320](https://github.com/happy-dwarf-team/etch/issues/320)) ([4001935](https://github.com/happy-dwarf-team/etch/commit/4001935d3579f94175a03fa5cf00d149aa43e490)), closes [#254](https://github.com/happy-dwarf-team/etch/issues/254) [#257](https://github.com/happy-dwarf-team/etch/issues/257)

## [2.5.1](https://github.com/happy-dwarf-team/etch/compare/v2.5.0...v2.5.1) (2026-11-05)


### Bug Fixes

* **core:** read a GOG install's own profile folder ([#314](https://github.com/happy-dwarf-team/etch/issues/314)) ([25c9c2a](https://github.com/happy-dwarf-team/etch/commit/25c9c2a9d3f9f0f336aff3f1c10cfe8cf981d44d))

## [2.5.0](https://github.com/happy-dwarf-team/etch/compare/v2.4.0...v2.5.0) (2026-11-04)


### Features

* **core:** let a profile place top-level definitions in a widget ([#309](https://github.com/happy-dwarf-team/etch/issues/309)) ([480950c](https://github.com/happy-dwarf-team/etch/commit/480950c596f16f4970b9008523bbe7d0937a9ada)), closes [#256](https://github.com/happy-dwarf-team/etch/issues/256)


### Bug Fixes

* **core:** take a sprite's last definition, as the game does ([#308](https://github.com/happy-dwarf-team/etch/issues/308)) ([92228f5](https://github.com/happy-dwarf-team/etch/commit/92228f53a3beb13b4926a1f7ff1fb822c1c23ccb)), closes [#256](https://github.com/happy-dwarf-team/etch/issues/256)
* **profiles:** let the rules hold on other countries' views ([#310](https://github.com/happy-dwarf-team/etch/issues/310)) ([ccc627b](https://github.com/happy-dwarf-team/etch/commit/ccc627b21f76f1900731a07b370e90e3a9af2824)), closes [#258](https://github.com/happy-dwarf-team/etch/issues/258)

## [2.4.0](https://github.com/happy-dwarf-team/etch/compare/v2.3.1...v2.4.0) (2026-11-04)


### Features

* **compare:** measure the offline preview as a whole in the coverage report ([#299](https://github.com/happy-dwarf-team/etch/issues/299)) ([371f094](https://github.com/happy-dwarf-team/etch/commit/371f094fc7486dfea4488583c3684b164ba594c0))
* **core:** apply the size steps of the diplomacy, government, stability and trade views ([#292](https://github.com/happy-dwarf-team/etch/issues/292)) ([a57422f](https://github.com/happy-dwarf-team/etch/commit/a57422f4c4ba274ca1be4a97da78caf3d00af0ff)), closes [#253](https://github.com/happy-dwarf-team/etch/issues/253)
* **core:** hide the military tab's unused background and consort button ([#294](https://github.com/happy-dwarf-team/etch/issues/294)) ([12fcea7](https://github.com/happy-dwarf-team/etch/commit/12fcea756c6944792a77f391414340de35f0957b))
* **core:** let a repeater hide parts of its entries ([#300](https://github.com/happy-dwarf-team/etch/issues/300)) ([8e2e702](https://github.com/happy-dwarf-team/etch/commit/8e2e70284ddf523ad322b7a5238746f7014ff567))
* **core:** move the message window container where the game shows it ([#305](https://github.com/happy-dwarf-team/etch/issues/305)) ([6914662](https://github.com/happy-dwarf-team/etch/commit/6914662a0dce034399aeb26580923fbce7fd615b))
* **core:** ship window profiles drafted from the coverage survey ([#298](https://github.com/happy-dwarf-team/etch/issues/298)) ([301b864](https://github.com/happy-dwarf-team/etch/commit/301b864bdc55475a5050a918adf7071e3e2a58e1))
* **core:** show Anbennar's magic menu and achievements window in its top bar profile ([#293](https://github.com/happy-dwarf-team/etch/issues/293)) ([81999dd](https://github.com/happy-dwarf-team/etch/commit/81999ddbb1f549bff9130642b12b03f0b19e7153))
* **core:** tell the diplomacy view of another country from the player's ([#291](https://github.com/happy-dwarf-team/etch/issues/291)) ([d5767de](https://github.com/happy-dwarf-team/etch/commit/d5767decbcbfed56049731c36582a57722e0511b))
* **core:** tell the ledger's table pages from its index ([#295](https://github.com/happy-dwarf-team/etch/issues/295)) ([27dec29](https://github.com/happy-dwarf-team/etch/commit/27dec293e4d2eb237e74fafc916da423b49b1ae1))
* **core:** tell the lobby with a chosen country from the one without ([#296](https://github.com/happy-dwarf-team/etch/issues/296)) ([0f00b5d](https://github.com/happy-dwarf-team/etch/commit/0f00b5d67b902f282098aec045fa039d150dcc2d))
* **core:** tell the main menu's other pages and its continue button ([#306](https://github.com/happy-dwarf-team/etch/issues/306)) ([fcdb10f](https://github.com/happy-dwarf-team/etch/commit/fcdb10f7de6c1cecc46c81d2ac19df633d43d489))


### Bug Fixes

* **core:** keep a province's selectors from failing on an empty text box ([#297](https://github.com/happy-dwarf-team/etch/issues/297)) ([1ed009d](https://github.com/happy-dwarf-team/etch/commit/1ed009d0b2225343a48368c04601a7a697ffedc4))
* **core:** keep the preview from a snapshot as it was before the offline classes ([#302](https://github.com/happy-dwarf-team/etch/issues/302)) ([f32fcfd](https://github.com/happy-dwarf-team/etch/commit/f32fcfd967c001ab1a6a51c15e7601056ea79862))
* **core:** size text boxes as the game's font measures them ([#304](https://github.com/happy-dwarf-team/etch/issues/304)) ([d192215](https://github.com/happy-dwarf-team/etch/commit/d1922151d1c5ad028bbf4766c4078c1ced55c7d4))

## [2.3.1](https://github.com/happy-dwarf-team/etch/compare/v2.3.0...v2.3.1) (2026-11-03)


### Bug Fixes

* move the military tab down with Cradle of Civilization ([#288](https://github.com/happy-dwarf-team/etch/issues/288)) ([60fe045](https://github.com/happy-dwarf-team/etch/commit/60fe04538faab1a4536dd02a104ff9fdb9bfbb09))
* **profiles:** move the military tab down with Cradle of Civilization ([60fe045](https://github.com/happy-dwarf-team/etch/commit/60fe04538faab1a4536dd02a104ff9fdb9bfbb09))

## [2.3.0](https://github.com/happy-dwarf-team/etch/compare/v2.2.0...v2.3.0) (2026-11-03)


### Features

* **compare:** measure the outline offline with the profiles' rules ([#281](https://github.com/happy-dwarf-team/etch/issues/281)) ([5b89903](https://github.com/happy-dwarf-team/etch/commit/5b8990308fb171a20351b6479f2cd023cb6c15a3))
* **core:** keep a profile's widgets at their hide_position, and the war overview button by the message log ([#283](https://github.com/happy-dwarf-team/etch/issues/283)) ([e3077ed](https://github.com/happy-dwarf-team/etch/commit/e3077ed4c7ff37cbb8d474e5457fbeb56f17441e))
* **core:** move a profile's widgets by pixels, and the diplomacy view's labels with it ([#282](https://github.com/happy-dwarf-team/etch/issues/282)) ([14fcf01](https://github.com/happy-dwarf-team/etch/commit/14fcf014281fef2224d31d39fd35613fa4458496))
* **corpus:** capture the survey's views in the P2K playsets at 2560×1440 ([#284](https://github.com/happy-dwarf-team/etch/issues/284)) ([7bae637](https://github.com/happy-dwarf-team/etch/commit/7bae637461764c6057d166c693354f48ea51995f))
* **corpus:** explore the views Escape does not close, one opening click per game ([#269](https://github.com/happy-dwarf-team/etch/issues/269)) ([8c71519](https://github.com/happy-dwarf-team/etch/commit/8c7151960d812bc80945ecfc00e50d56ce4d56a7))
* **corpus:** measure the coverage of every view with a crawler and a survey report ([#252](https://github.com/happy-dwarf-team/etch/issues/252)) ([82fa078](https://github.com/happy-dwarf-team/etch/commit/82fa0788531836a85bee66caf86fb4748404f09b))


### Bug Fixes

* **core:** break a word wider than a text box between its characters ([#266](https://github.com/happy-dwarf-team/etch/issues/266)) ([33a64c0](https://github.com/happy-dwarf-team/etch/commit/33a64c077be236d7e60d77b3644b1ed7a1f13428))
* **core:** draw the definitions a live snapshot showed inside a window ([#262](https://github.com/happy-dwarf-team/etch/issues/262)) ([917ca71](https://github.com/happy-dwarf-team/etch/commit/917ca7127302d1f6c981a273397615aad7a3addd))
* **core:** keep the screen's rules in the view a snapshot gives a window without a profile ([#277](https://github.com/happy-dwarf-team/etch/issues/277)) ([f1f4838](https://github.com/happy-dwarf-team/etch/commit/f1f4838aa4859de71078681cde6f8d06da7d3957))
* **core:** lay out a window without a profile with the game's screen rules ([#273](https://github.com/happy-dwarf-team/etch/issues/273)) ([661735c](https://github.com/happy-dwarf-team/etch/commit/661735c633e491edd0d2e1493bf82aa8490d22d4)), closes [#272](https://github.com/happy-dwarf-team/etch/issues/272)
* **core:** move and lengthen what a country view's size step changes ([#276](https://github.com/happy-dwarf-team/etch/issues/276)) ([ed47535](https://github.com/happy-dwarf-team/etch/commit/ed47535b7c99dab3c8b402ade3ec593a45a1c39a))
* **core:** pair a window's code-placed entries by their number ([#261](https://github.com/happy-dwarf-team/etch/issues/261)) ([cdec3c2](https://github.com/happy-dwarf-team/etch/commit/cdec3c2c1793cb430002438037aafe95e5890ac6))
* **core:** place the menu's bookmark shields in the game's row ([#279](https://github.com/happy-dwarf-team/etch/issues/279)) ([476ac65](https://github.com/happy-dwarf-team/etch/commit/476ac65087a93bd767c910e35635797cdb402462)), closes [#278](https://github.com/happy-dwarf-team/etch/issues/278)
* **core:** place widgets from a snapshot at the screen's edges ([#265](https://github.com/happy-dwarf-team/etch/issues/265)) ([1bf4bb8](https://github.com/happy-dwarf-team/etch/commit/1bf4bb8ee168b68977006dd55228c0b328f76410))
* **core:** place widgets where the live snapshot showed them ([#259](https://github.com/happy-dwarf-team/etch/issues/259)) ([7ade172](https://github.com/happy-dwarf-team/etch/commit/7ade172d0b24177a5eff9c13d840a4c03575a42f))
* **core:** size a pie chart that gives one number for its size ([#271](https://github.com/happy-dwarf-team/etch/issues/271)) ([328070e](https://github.com/happy-dwarf-team/etch/commit/328070e51b7187ed6ae1e08c83dadf6b11e77c75)), closes [#270](https://github.com/happy-dwarf-team/etch/issues/270)
* **core:** try the selectors no snapshot value fits together ([#263](https://github.com/happy-dwarf-team/etch/issues/263)) ([a407132](https://github.com/happy-dwarf-team/etch/commit/a407132b8e123b5426a3b694ce18ac313a7cc89d))
* **corpus:** keep the crawl off the outliner's options ([#280](https://github.com/happy-dwarf-team/etch/issues/280)) ([bf9ae9a](https://github.com/happy-dwarf-team/etch/commit/bf9ae9ae5cab35774afce9ba17d6862dd6c02428))
* **corpus:** retake the corpus with Tongs 0.23.0 and compare it as Tongs fits its rects ([#236](https://github.com/happy-dwarf-team/etch/issues/236)) ([90d98b9](https://github.com/happy-dwarf-team/etch/commit/90d98b94a61a79a357118a0ef85714faef0cdabc))
* **extension:** draw a live snapshot of a window without a profile ([#260](https://github.com/happy-dwarf-team/etch/issues/260)) ([bdacd3e](https://github.com/happy-dwarf-team/etch/commit/bdacd3ee64648862a632392530b9587205ae9b35))
* **extension:** offer Data for a window without a profile that has a snapshot ([#268](https://github.com/happy-dwarf-team/etch/issues/268)) ([fc8d1c5](https://github.com/happy-dwarf-team/etch/commit/fc8d1c57479b3c734ac2ba33e7002799d5ef6634))

## [2.2.0](https://github.com/happy-dwarf-team/etch/compare/v2.1.0...v2.2.0) (2026-11-02)


### Features

* carry the game date in a live snapshot ([#250](https://github.com/happy-dwarf-team/etch/issues/250)) ([fb95bd3](https://github.com/happy-dwarf-team/etch/commit/fb95bd3f1a9b1c30ce89f56717bfe3ba992cdddc))


### Bug Fixes

* **extension:** suggest 2560x1440 and 3840x2160 for the preview resolution ([#246](https://github.com/happy-dwarf-team/etch/issues/246)) ([7004a17](https://github.com/happy-dwarf-team/etch/commit/7004a17f2c0bacf1e4ca9a9184e4516cfc9a0c0d)), closes [#163](https://github.com/happy-dwarf-team/etch/issues/163)

## [2.1.0](https://github.com/happy-dwarf-team/etch/compare/v2.0.0...v2.1.0) (2026-11-01)


### Features

* **core:** cut long text in a fixedsize text box as the game does ([#238](https://github.com/happy-dwarf-team/etch/issues/238)) ([b6a1654](https://github.com/happy-dwarf-team/etch/commit/b6a16548014da326347608f4072225ef5e4b28b2))
* reopen the province view after a restart and a reload (H8) ([#239](https://github.com/happy-dwarf-team/etch/issues/239)) ([e16cb09](https://github.com/happy-dwarf-team/etch/commit/e16cb096d22adc203f91ddee0660cf1e5823d840))

## [2.0.0](https://github.com/happy-dwarf-team/etch/compare/v1.0.1...v2.0.0) (2026-11-01)


### ⚠ BREAKING CHANGES

* the plugin and the extension speak protocol 2 only; a protocol 1 peer gets protocol_mismatch. Both ship in one VSIX.
* **plugin:** the plugin no longer answers job requests; only Etch 1.x's game host sent them.
* the game host, the backend switch and the diff view are removed; their commands become etch.startLiveGame, etch.stopLiveGame and etch.removePrivateInstall. A 1.x game host install is deleted on first activation. Stay on 1.0.x for the game host.

### Features

* **core:** fill code-filled widgets from sample data layers ([#193](https://github.com/happy-dwarf-team/etch/issues/193)) ([6d64c9b](https://github.com/happy-dwarf-team/etch/commit/6d64c9b37b4fa144ca793c117cdf11fc352832f3))
* **core:** lay out the view a window profile chooses ([#185](https://github.com/happy-dwarf-team/etch/issues/185)) ([ef67d46](https://github.com/happy-dwarf-team/etch/commit/ef67d4697b3c116d98ae9edc3f3c540fc5272c89))
* **core:** read and layer window profiles ([#183](https://github.com/happy-dwarf-team/etch/issues/183)) ([94ae4a3](https://github.com/happy-dwarf-team/etch/commit/94ae4a3a5058241aa76a2e6693ae741454469a55))
* **core:** read text saves for sample data ([#191](https://github.com/happy-dwarf-team/etch/issues/191)) ([5eefc28](https://github.com/happy-dwarf-team/etch/commit/5eefc2863910ad354a9ec5662a8ef148f7eefd52))
* **corpus:** add the province views, recipes per playset and the visibility gate ([#201](https://github.com/happy-dwarf-team/etch/issues/201)) ([2a1fa97](https://github.com/happy-dwarf-team/etch/commit/2a1fa978a851b9b1f78d7641dab8e9611d225188))
* **corpus:** capture Proper 2K UI Enhanced from 2560x1440, and Anbennar alone below ([#216](https://github.com/happy-dwarf-team/etch/issues/216)) ([370251b](https://github.com/happy-dwarf-team/etch/commit/370251b138e44b59181e9d7580fa28b33487b5a3))
* **corpus:** capture the province views and gate the Anbennar playset ([#211](https://github.com/happy-dwarf-team/etch/issues/211)) ([73a8401](https://github.com/happy-dwarf-team/etch/commit/73a840165b83cb06c158e261b7e9687355b5a58d))
* **corpus:** mask the windows a playset's save shows over every view ([#203](https://github.com/happy-dwarf-team/etch/issues/203)) ([de23d03](https://github.com/happy-dwarf-team/etch/commit/de23d038a6e643160173ddabd248b750bcd78311))
* **corpus:** open province views with province open in recipes ([#231](https://github.com/happy-dwarf-team/etch/issues/231)) ([170171a](https://github.com/happy-dwarf-team/etch/commit/170171a6ab11028181f2d779f40cb27328e1e473)), closes [#221](https://github.com/happy-dwarf-team/etch/issues/221)
* **corpus:** wait for a ready session with Tongs' ready recipe ([#225](https://github.com/happy-dwarf-team/etch/issues/225)) ([cffbf88](https://github.com/happy-dwarf-team/etch/commit/cffbf88ba6698bf264b42d81566edd679f5395aa)), closes [#220](https://github.com/happy-dwarf-team/etch/issues/220)
* draw the game's text colours from the live snapshot ([#229](https://github.com/happy-dwarf-team/etch/issues/229)) ([fb16590](https://github.com/happy-dwarf-team/etch/commit/fb1659087ce6e45f35a40b19cd988e072fe15418))
* **extension:** choose sample data in Data and follow links ([#194](https://github.com/happy-dwarf-team/etch/issues/194)) ([846c059](https://github.com/happy-dwarf-team/etch/commit/846c05999c475ade62962c1648d311956e4f94fe))
* **extension:** choose views in the preview and the widget outline ([#188](https://github.com/happy-dwarf-team/etch/issues/188)) ([69dbce9](https://github.com/happy-dwarf-team/etch/commit/69dbce9f224dd04bba7c4a97b05d5ee514fc0857))
* **extension:** name the running build and warn when the installed one differs ([#226](https://github.com/happy-dwarf-team/etch/issues/226)) ([df5bf4a](https://github.com/happy-dwarf-team/etch/commit/df5bf4abc6485c0ddaed9badba865136184e4061))
* **extension:** offer the live game's saves for sample data ([#198](https://github.com/happy-dwarf-team/etch/issues/198)) ([9d9bdc6](https://github.com/happy-dwarf-team/etch/commit/9d9bdc6d9669ce881d7ae3e9304fcde9c84c3a30))
* **extension:** open a pick's definition and override it in the mod ([#200](https://github.com/happy-dwarf-team/etch/issues/200)) ([7ee0f27](https://github.com/happy-dwarf-team/etch/commit/7ee0f27577b158d925aa334ac84952bfa337075a))
* **extension:** reload each saved file into the live game by its policy ([#189](https://github.com/happy-dwarf-team/etch/issues/189)) ([a685ae2](https://github.com/happy-dwarf-team/etch/commit/a685ae236e5d8bb7108c712c62bc27a39362b026))
* **extension:** start and stop the live game with the player's settings and saves ([#187](https://github.com/happy-dwarf-team/etch/issues/187)) ([ef2c2f5](https://github.com/happy-dwarf-team/etch/commit/ef2c2f5a6a34d7cba9f6e468ca5db048d5545fe3))
* **extension:** zoom the preview in and out ([#217](https://github.com/happy-dwarf-team/etch/issues/217)) ([b3decc6](https://github.com/happy-dwarf-team/etch/commit/b3decc63600f6eefb2c58a5d21463da91b5f2212)), closes [#162](https://github.com/happy-dwarf-team/etch/issues/162)
* fill provinceview with sample data in Etch's profiles ([#195](https://github.com/happy-dwarf-team/etch/issues/195)) ([7d54c00](https://github.com/happy-dwarf-team/etch/commit/7d54c00e850778d0ab36f25284429b949ff542fd))
* finish the live game from its live runs, with docs/live-game.md ([#196](https://github.com/happy-dwarf-team/etch/issues/196)) ([b9366e1](https://github.com/happy-dwarf-team/etch/commit/b9366e17dc15ec404fbc6b426b8e0ebf80b401fa))
* go to protocol 2 with the live game's reload and save ([#186](https://github.com/happy-dwarf-team/etch/issues/186)) ([e9366ad](https://github.com/happy-dwarf-team/etch/commit/e9366add540eaf3f3364274d329a15bd85d6d882))
* **plugin:** pick mode, its pushes and live snapshots ([#199](https://github.com/happy-dwarf-team/etch/issues/199)) ([e1ea7e4](https://github.com/happy-dwarf-team/etch/commit/e1ea7e4e0b319e3d12555943e228725e35d41f97))
* **plugin:** remove the job request and the frame capture ([#178](https://github.com/happy-dwarf-team/etch/issues/178)) ([9f11f60](https://github.com/happy-dwarf-team/etch/commit/9f11f6008aca4f53a7dd170d715f1f906e3cb04a))
* retire the game host ([#177](https://github.com/happy-dwarf-team/etch/issues/177)) ([df38249](https://github.com/happy-dwarf-team/etch/commit/df382493d23b07e6d34839bbe30ae89dd58cbb93))
* ship window profiles for provinceview and the corpus windows ([#190](https://github.com/happy-dwarf-team/etch/issues/190)) ([d1f8882](https://github.com/happy-dwarf-team/etch/commit/d1f8882263e13d7def1aa3110f04cb5fa2ce02c4))
* take live snapshots into the preview ([#206](https://github.com/happy-dwarf-team/etch/issues/206)) ([4334b9a](https://github.com/happy-dwarf-team/etch/commit/4334b9aa4e3b2199a2e150cc909edf42a6a0f34c))
* type sample texts by hand, set list entries and draw the window a link opens ([#219](https://github.com/happy-dwarf-team/etch/issues/219)) ([d9241b4](https://github.com/happy-dwarf-team/etch/commit/d9241b47efcb15e33e51d59cdfe2c2641871e84c))


### Bug Fixes

* bake button text into a textSpriteType as the game does ([#215](https://github.com/happy-dwarf-team/etch/issues/215)) ([a73ce9f](https://github.com/happy-dwarf-team/etch/commit/a73ce9f60e489955c6efd0d42480f11921a5e424))
* **core:** draw the font icon ¤ and leave room for the flag @TAG in text ([#233](https://github.com/happy-dwarf-team/etch/issues/233)) ([a7deab0](https://github.com/happy-dwarf-team/etch/commit/a7deab08b9e2c759028cbd7bb50c471a5b91f412))
* **core:** pick a country view's background by its file's size steps ([#204](https://github.com/happy-dwarf-team/etch/issues/204)) ([6184385](https://github.com/happy-dwarf-team/etch/commit/6184385c612c6e8c657d62a9cc9247f21713165f))
* draw the province view's base values where the game does ([#223](https://github.com/happy-dwarf-team/etch/issues/223)) ([13602d6](https://github.com/happy-dwarf-team/etch/commit/13602d663d12b0e7046090798aa45b05ad378008))
* draw the province view's data-decided widgets only where the game shows them ([#218](https://github.com/happy-dwarf-team/etch/issues/218)) ([8b031c9](https://github.com/happy-dwarf-team/etch/commit/8b031c99cfa99eb135911a0a3df74c8c8a68ff2d))
* draw what the live snapshot shows, every text, list and state ([#228](https://github.com/happy-dwarf-team/etch/issues/228)) ([a2cef5c](https://github.com/happy-dwarf-team/etch/commit/a2cef5c293b601cbc0be903e27dc88e5378712df))
* **extension:** never close a live game that is only busy ([#222](https://github.com/happy-dwarf-team/etch/issues/222)) ([646834b](https://github.com/happy-dwarf-team/etch/commit/646834b50ff49c7354c711c303fee504e17be50f))
* place the province view's widgets by the game's code ([#224](https://github.com/happy-dwarf-team/etch/issues/224)) ([f5f9e51](https://github.com/happy-dwarf-team/etch/commit/f5f9e514f2d6beefdf7f2341e0cfce84a4746539))
* **plugin:** close the province view a rebuild opened, through the game's SDL queue ([#208](https://github.com/happy-dwarf-team/etch/issues/208)) ([88e3bd5](https://github.com/happy-dwarf-team/etch/commit/88e3bd515e9e3772c8dfdc9beec9a4e090091dd8))
* **plugin:** pick on the click that brings the game forward ([#227](https://github.com/happy-dwarf-team/etch/issues/227)) ([cc15ae3](https://github.com/happy-dwarf-team/etch/commit/cc15ae3718a56fb0ad858b3a4e3f4d5cd3b5f8ce))


### Performance

* **core:** inflate a save into one buffer and gate the save budgets ([#197](https://github.com/happy-dwarf-team/etch/issues/197)) ([f1b1c55](https://github.com/happy-dwarf-team/etch/commit/f1b1c55a79c95f0a74cf5a18a7358c9a4b555764))


### Build

* **pins:** pin tongs 0.17.0, anvil 1.5.2 and bellows 0.10.0 ([#182](https://github.com/happy-dwarf-team/etch/issues/182)) ([f046ac7](https://github.com/happy-dwarf-team/etch/commit/f046ac74ab1b37fbcfa0aeb7ecbc0fdbf33b17f4))
* **pins:** pin Tongs 0.18.0 for the lines of pick mode ([#214](https://github.com/happy-dwarf-team/etch/issues/214)) ([dec7a45](https://github.com/happy-dwarf-team/etch/commit/dec7a45d639c54d3554094630168e2c36d8620b4))
* **pins:** pin Tongs 0.22.0 for the text colours of live snapshots ([#230](https://github.com/happy-dwarf-team/etch/issues/230)) ([c2cf182](https://github.com/happy-dwarf-team/etch/commit/c2cf182661cbf4eafd0fa3112e6ad3b8750ba306))

## [1.0.1](https://github.com/happy-dwarf-team/etch/compare/v1.0.0...v1.0.1) (2026-10-26)


### Bug Fixes

* **corpus:** hold the lab's game lock for a whole capture run ([#148](https://github.com/happy-dwarf-team/etch/issues/148)) ([7f013d4](https://github.com/happy-dwarf-team/etch/commit/7f013d45db7ddf896104e9d4f5beaa7a263e7df3))

## [1.0.0](https://github.com/happy-dwarf-team/etch/compare/v0.4.0...v1.0.0) (2026-10-26)


### Features

* **extension:** leave preview with 1.0.0 ([#147](https://github.com/happy-dwarf-team/etch/issues/147)) ([093deec](https://github.com/happy-dwarf-team/etch/commit/093deec4073bb9c507657d1a8726918634456667))

## [0.4.0](https://github.com/happy-dwarf-team/etch/compare/v0.3.0...v0.4.0) (2026-10-26)


### Features

* add the diff view ([#131](https://github.com/happy-dwarf-team/etch/issues/131)) ([b05a14f](https://github.com/happy-dwarf-team/etch/commit/b05a14fbb7b0e86ba857822438de96a70d457b04))


### Bug Fixes

* **core:** size a scaled frame of an uneven strip by a whole cell ([#138](https://github.com/happy-dwarf-team/etch/issues/138)) ([e708c59](https://github.com/happy-dwarf-team/etch/commit/e708c59334b5f373151ac463f51cbc2760ed2b73))
* **corpus:** click a playset's save confirmation while the save loads ([#137](https://github.com/happy-dwarf-team/etch/issues/137)) ([f559764](https://github.com/happy-dwarf-team/etch/commit/f559764a7ea3887e502eef596abc6cf68c5c6ce5))

## [0.3.0](https://github.com/happy-dwarf-team/etch/compare/v0.2.0...v0.3.0) (2026-10-25)


### Features

* **core:** write the preview copy with the backdrop ([#107](https://github.com/happy-dwarf-team/etch/issues/107)) ([97965e5](https://github.com/happy-dwarf-team/etch/commit/97965e530a90d6051347cc69507730233f0b74c7))
* **extension:** create and remove the game host install ([#110](https://github.com/happy-dwarf-team/etch/issues/110)) ([600f67f](https://github.com/happy-dwarf-team/etch/commit/600f67fc66e39b8ec9bfb2a8af3321fbbffb5e25)), closes [#48](https://github.com/happy-dwarf-team/etch/issues/48)
* **extension:** restart and watch the game host ([#121](https://github.com/happy-dwarf-team/etch/issues/121)) ([17a906d](https://github.com/happy-dwarf-team/etch/commit/17a906d50d622e293e2e9478c69635a71169e95c))
* **extension:** start, stop and own the game host process ([#112](https://github.com/happy-dwarf-team/etch/issues/112)) ([6567ddd](https://github.com/happy-dwarf-team/etch/commit/6567ddde967b8ebc8f9f076def16f0c31b9284e7)), closes [#49](https://github.com/happy-dwarf-team/etch/issues/49)
* **plugin:** add Etch's Anvil plugin with the session pipe ([#109](https://github.com/happy-dwarf-team/etch/issues/109)) ([7a3ef25](https://github.com/happy-dwarf-team/etch/commit/7a3ef25a5772bd9e58b8469807d03d2fc9ddd8dd)), closes [#45](https://github.com/happy-dwarf-team/etch/issues/45)
* preview eu3dialogtype windows in the game host ([#129](https://github.com/happy-dwarf-team/etch/issues/129)) ([1dc3ce1](https://github.com/happy-dwarf-team/etch/commit/1dc3ce1cd57a0860aa4e68c8e4a86d4977756ec1)), closes [#118](https://github.com/happy-dwarf-team/etch/issues/118)
* report diagnostics from the game ([#120](https://github.com/happy-dwarf-team/etch/issues/120)) ([9d2e1b5](https://github.com/happy-dwarf-team/etch/commit/9d2e1b572c6bc02d1ddd84d4bee0db9db39aa13c))
* run preview jobs with dual capture ([#115](https://github.com/happy-dwarf-team/etch/issues/115)) ([95ed054](https://github.com/happy-dwarf-team/etch/commit/95ed054c9b2ff236c45308892fb8a9e794d05f0d))


### Bug Fixes

* close the CodeQL polynomial ReDoS and escaping alerts ([#124](https://github.com/happy-dwarf-team/etch/issues/124)) ([97769e9](https://github.com/happy-dwarf-team/etch/commit/97769e9e8a1363046c9e5d316c7272557d7dc96a))
* **extension:** start the Windows helper without module discovery ([#114](https://github.com/happy-dwarf-team/etch/issues/114)) ([2587c38](https://github.com/happy-dwarf-team/etch/commit/2587c388b2da4d31c2d1140ad7ac4bddd5568274))
* **plugin:** reload textures once the wrapper holds them ([#127](https://github.com/happy-dwarf-team/etch/issues/127)) ([fc1f821](https://github.com/happy-dwarf-team/etch/commit/fc1f821510daa390af0aec0287d40b4d6c585b1c))


### Build

* **pins:** pin anvil and bellows and package them with their notices ([#106](https://github.com/happy-dwarf-team/etch/issues/106)) ([efb6209](https://github.com/happy-dwarf-team/etch/commit/efb6209c3450efa3140446dc43df6e920656c719))

## [0.2.0](https://github.com/happy-dwarf-team/etch/compare/v0.1.0...v0.2.0) (2026-10-24)


### Features

* **corpus:** compare a window's position, not its size ([#102](https://github.com/happy-dwarf-team/etch/issues/102)) ([e2ffc00](https://github.com/happy-dwarf-team/etch/commit/e2ffc008427e97defdc00b33b3e4be6df5e09842))
* **corpus:** compare captures widget by widget ([#82](https://github.com/happy-dwarf-team/etch/issues/82)) ([2263581](https://github.com/happy-dwarf-team/etch/commit/2263581231fe37b7695dabaf2f32159bfb431444))
* **corpus:** compare what the game's code moves where the game shows it ([#98](https://github.com/happy-dwarf-team/etch/issues/98)) ([34e56d2](https://github.com/happy-dwarf-team/etch/commit/34e56d2dbf4597d55abf22c584ab42072f634a38))
* **corpus:** confirm the five corpus resolutions below the monitor ([#81](https://github.com/happy-dwarf-team/etch/issues/81)) ([d604b46](https://github.com/happy-dwarf-team/etch/commit/d604b467dc2b71688b486c86ad0052bc18ee2f4e)), closes [#18](https://github.com/happy-dwarf-team/etch/issues/18)
* **corpus:** define the corpus manifest and capture records ([#79](https://github.com/happy-dwarf-team/etch/issues/79)) ([d067494](https://github.com/happy-dwarf-team/etch/commit/d067494c854f3e13c20fc0d4c9a068eb71f695ee))
* **corpus:** leave out a few unstable pixels instead of failing on one ([#95](https://github.com/happy-dwarf-team/etch/issues/95)) ([ef9a3a9](https://github.com/happy-dwarf-team/etch/commit/ef9a3a9a3b59a30443bff6f11de78ae21b6a6b07))
* **corpus:** leave out code-filled widgets the game never made ([#101](https://github.com/happy-dwarf-team/etch/issues/101)) ([fb3263b](https://github.com/happy-dwarf-team/etch/commit/fb3263b310c07e0c49d3da0445e29652aa901a46))
* **corpus:** mask the states the game's code sets ([#90](https://github.com/happy-dwarf-team/etch/issues/90)) ([8f882bb](https://github.com/happy-dwarf-team/etch/commit/8f882bb591c07c3b4f9591f2c45264d12edaf5b5))
* **corpus:** pass the corpus for vanilla and Proper 2K UI Enhanced ([#104](https://github.com/happy-dwarf-team/etch/issues/104)) ([a11f08f](https://github.com/happy-dwarf-team/etch/commit/a11f08f0e219bbdbd4384a71938f9874b612005c))
* **corpus:** pin the real mouse cursor during a capture run ([#87](https://github.com/happy-dwarf-team/etch/issues/87)) ([0f9dbeb](https://github.com/happy-dwarf-team/etch/commit/0f9dbeb613a54fb15ba4f9aa521793bed74c4700))
* **corpus:** script the capture driver with Tongs ([#84](https://github.com/happy-dwarf-team/etch/issues/84)) ([922a610](https://github.com/happy-dwarf-team/etch/commit/922a610288edac6ce2c1f3c3fa21fec44aaa04d6))
* **corpus:** take code-created roots the view names code-filled ([#103](https://github.com/happy-dwarf-team/etch/issues/103)) ([77af07e](https://github.com/happy-dwarf-team/etch/commit/77af07e79d851ea2983441b87cab40645c5723e7))


### Bug Fixes

* **core:** draw DXT images at the size of their whole blocks ([#92](https://github.com/happy-dwarf-team/etch/issues/92)) ([7275b21](https://github.com/happy-dwarf-team/etch/commit/7275b211118a6e2726728d09bf4f4d1d94c66907))
* **core:** draw scaled and screen-sized sprites as the game does ([#91](https://github.com/happy-dwarf-team/etch/issues/91)) ([4320525](https://github.com/happy-dwarf-team/etch/commit/4320525696b540a09aea6b5decb5e3216dbcb3df))
* **core:** keep resolution-picked sprites and measure variants from the window ([#100](https://github.com/happy-dwarf-team/etch/issues/100)) ([abe6fdd](https://github.com/happy-dwarf-team/etch/commit/abe6fdd097c62fc25a0b3cd2580047638ce24a3e))
* **core:** load the font of an empty text box to size it ([#99](https://github.com/happy-dwarf-team/etch/issues/99)) ([675dd01](https://github.com/happy-dwarf-team/etch/commit/675dd01d26548ac822cd87108376a1872dbca600))
* **core:** pick the sprite variant that fits on the screen ([#94](https://github.com/happy-dwarf-team/etch/issues/94)) ([30a2dbd](https://github.com/happy-dwarf-team/etch/commit/30a2dbd6071098f0c2b58baa50d7bc4969e3dee1))
* **core:** size and place text as the game does ([#86](https://github.com/happy-dwarf-team/etch/issues/86)) ([7ebf902](https://github.com/happy-dwarf-team/etch/commit/7ebf902caaea32631dc4b0223168337606d5183f))
* **corpus:** treat a game widget of negative size as absent ([#85](https://github.com/happy-dwarf-team/etch/issues/85)) ([c5ba370](https://github.com/happy-dwarf-team/etch/commit/c5ba370dbefa7d39a651dc8084503bf7c42d39a8))

## 0.1.0 (2026-10-21)


### Features

* **core:** add the draw-list contract ([#68](https://github.com/happy-dwarf-team/etch/issues/68)) ([db9b550](https://github.com/happy-dwarf-team/etch/commit/db9b55097a1deb09778433ff57df6bdb765e89eb))
* **core:** build the widget model and the sprite index ([#70](https://github.com/happy-dwarf-team/etch/issues/70)) ([7d707e4](https://github.com/happy-dwarf-team/etch/commit/7d707e4180e548bfcc289fc814a249d97680a34d))
* **core:** find the game, the mods and the playset ([#66](https://github.com/happy-dwarf-team/etch/issues/66)) ([3144a14](https://github.com/happy-dwarf-team/etch/commit/3144a143dd5fd900ad2df4e56ef02d252f15114a))
* **core:** lay out windows and produce the draw list ([#71](https://github.com/happy-dwarf-team/etch/issues/71)) ([c10a4e7](https://github.com/happy-dwarf-team/etch/commit/c10a4e73268fa827d34238c90c82e1d912692002)), closes [#34](https://github.com/happy-dwarf-team/etch/issues/34)
* **core:** load localisation in the chosen language ([#61](https://github.com/happy-dwarf-team/etch/issues/61)) ([9951ddb](https://github.com/happy-dwarf-team/etch/commit/9951ddb4806b600de13063bf2363b3fa74f36c51))
* **core:** parse Paradox script with source ranges ([#62](https://github.com/happy-dwarf-team/etch/issues/62)) ([b9069c3](https://github.com/happy-dwarf-team/etch/commit/b9069c3bf4cdca9e923676e923894d7e4c946ffd))
* **core:** read BMFont fonts and lay out text ([#64](https://github.com/happy-dwarf-team/etch/issues/64)) ([3a64edd](https://github.com/happy-dwarf-team/etch/commit/3a64edd52109fce5833a5b19223be56a59f1656f))
* **extension:** add the widget outline and navigation ([#72](https://github.com/happy-dwarf-team/etch/issues/72)) ([3ca1a95](https://github.com/happy-dwarf-team/etch/commit/3ca1a95819923acead5d8b5df1bbcafcf7e08e47))
* **extension:** choose the preview resolution ([#75](https://github.com/happy-dwarf-team/etch/issues/75)) ([b374075](https://github.com/happy-dwarf-team/etch/commit/b374075de4224b2e919a7a974bc38b18a08f8e5f))
* **extension:** redraw textures and fonts changed on disk and restore the preview after a reload ([#74](https://github.com/happy-dwarf-team/etch/issues/74)) ([e3eacb2](https://github.com/happy-dwarf-team/etch/commit/e3eacb2e7653229330a2e4f9251f3a6ad9d15d23))
* **extension:** show the previewed window in the preview ([#73](https://github.com/happy-dwarf-team/etch/issues/73)) ([e1d6c66](https://github.com/happy-dwarf-team/etch/commit/e1d6c66c2f59b2419efc5eabc8f87f4cc78b148d)), closes [#36](https://github.com/happy-dwarf-team/etch/issues/36)
* read game text from the editor buffer and from disk ([#63](https://github.com/happy-dwarf-team/etch/issues/63)) ([91057c7](https://github.com/happy-dwarf-team/etch/commit/91057c7bfc661384b5aea03cb3c4581bd95654fb))
* **renderer:** draw the draw list with WebGL2 ([#69](https://github.com/happy-dwarf-team/etch/issues/69)) ([10768e3](https://github.com/happy-dwarf-team/etch/commit/10768e385deb88112a622af82f1ad26e63e6615b))
* **renderer:** read DDS and TGA textures and upload them to WebGL2 ([#67](https://github.com/happy-dwarf-team/etch/issues/67)) ([7afbea8](https://github.com/happy-dwarf-team/etch/commit/7afbea896263d303d6f1f573635f28e3e3b747d0))
