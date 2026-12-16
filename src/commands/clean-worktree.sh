cd "$(git rev-parse --show-toplevel)"

MAIN=$(git worktree list --porcelain | head -n 1 | cut -c10-)

if [ "$MAIN" == "$PWD" ]; then
    echo "This is the main worktree, there is nothing to clean" >&2
    exit 1
fi

# Only what the main worktree tracks is removed, so files created in this
# worktree, and ignored ones like the bundle and the build output, are kept.
COUNT=0
while IFS= read -r FILE; do
    rm -f -- "$FILE"
    COUNT=$((COUNT + 1))
done < <(comm -12 <(git -c core.quotepath=off ls-files --others --exclude-standard | sort) <(git -C "$MAIN" -c core.quotepath=off ls-files | sort))

echo "Removed $COUNT files copied from $MAIN"
