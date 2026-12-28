## Open decisions

- Whether to post a brief to the gitlore repo's `inbox/`: after a laptop git-sync moved a memory tier's HEAD without its files, gitlore reported uncommitted changes and said to commit them, which would have reverted published memory. The files matched the recorded pointer (`git diff <recorded-sha>` empty); restoring them to HEAD, then `/gitlore:merge`, cleared it.
