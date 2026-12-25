# Differential Equations ChunkNerd

Interactive course from ordinary differential equations to partial differential equations, with 60 lessons and five cumulative reviews. Study online at [ChunkNerd Differential Equations](https://thigginbotham1.github.io/chunklab-differential-equations/) or open index.html offline.

## Windows setup

1. In GitHub Desktop, sign in to the account with access to this public repository.
2. Choose File → Clone repository → GitHub.com and select `thigginbotham1/chunklab-differential-equations` (or use the URL tab). Choose a stable local folder such as `C:\ChunkLab\differential-equations`.
3. In File Explorer, right-click `Launch_Differential_Equations_ChunkLab.bat` and choose Show more options → Send to → Desktop (create shortcut).
4. Rename the shortcut Differential Equations ChunkNerd. Double-click it to study.

The launcher attempts a fast-forward-only Git pull (up to 12 seconds), then opens local index.html even if the update fails. The update log is saved under `%LOCALAPPDATA%\DifferentialEquationsChunkLab\last-update.txt`. Downloading a ZIP allows offline study but does not enable Git updates.

## Development

- index.html: standalone reconstructed 60-lesson course, matching the ChunkNerd instructional standard.
- D01.html: compatibility redirect to reconstructed D01.
- CURRICULUM.md: 60-lesson roadmap.
- LESSON-STATUS.md: track approval and revisions.
- DEVELOPING.md: instructional rules.

Keep lesson paths and browser storage keys stable. Do not put personal progress or learner notes in Git; the course stores notes locally in the browser. Add lessons in draft state and mark accepted only after explicit learner approval. The GitHub repository is canonical; GitHub Pages serves the main branch.

