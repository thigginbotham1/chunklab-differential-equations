# Differential Equations ChunkNerd

Offline, experience-first interactive course from ODEs to PDEs. The 60-lesson outline is provisional. D01 is a draft, not yet accepted.

## Windows setup

1. In GitHub Desktop, sign in to the account with access to this private repository.
2. Choose File → Clone repository → GitHub.com and select `thigginbotham1/chunklab-differential-equations` (or use the URL tab). Choose a stable local folder such as `C:\ChunkLab\differential-equations`.
3. In File Explorer, right-click `Launch_Differential_Equations_ChunkLab.bat` and choose Show more options → Send to → Desktop (create shortcut).
4. Rename the shortcut Differential Equations ChunkNerd. Double-click it to study.

The launcher attempts a fast-forward-only Git pull (up to 12 seconds), then opens local index.html even if the update fails. The update log is saved under `%LOCALAPPDATA%\DifferentialEquationsChunkLab\last-update.txt`. Downloading a ZIP allows offline study but does not enable Git updates.

## Development

- index.html: nested course map, matching Linear Algebra.
- D01.html: original draft lesson, available for learner review.
- CURRICULUM.md: provisional 60-lesson roadmap.
- LESSON-STATUS.md: track approval and revisions.
- DEVELOPING.md: instructional rules.

Keep lesson paths and browser storage keys stable. Do not put personal progress or learner notes in Git; the course stores notes locally in the browser. Add lessons in draft state and mark accepted only after explicit learner approval. The GitHub repository is canonical; public web deployment is a separate step.

