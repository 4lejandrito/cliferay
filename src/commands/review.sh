cd "$(cliferay home)"

INFO=$(gh pr view "${args[pr]}" --json number,headRefName,url --jq '"\(.number) \(.headRefName) \(.url)"')
read -r NUMBER HEAD URL <<< "$INFO"

# The worktree hook names both the branch and the folder after the worktree,
# so the name has to be safe as a single path segment.
NAME=$(echo "pr-$NUMBER-$HEAD" | sed -E 's/[^A-Za-z0-9._-]+/-/g')
REMOTE=${URL%/pull/*}.git
WORKTREE=$(git worktree list --porcelain | awk -v branch="branch refs/heads/$NAME" '/^worktree /{path=substr($0, 10)} $0==branch{print path}')

if [ -n "$WORKTREE" ]; then
    # Git refuses to fetch into a branch that is checked out, so a pull
    # request that is already under review is fast-forwarded in its worktree.
    echo "Updating $WORKTREE"
    git -C "$WORKTREE" pull --ff-only "$REMOTE" "pull/$NUMBER/head" || echo "Could not fast-forward $NAME, reviewing it as it is" >&2
else
    echo "Fetching $URL into $NAME"
    git fetch "$REMOTE" "+pull/$NUMBER/head:$NAME"
fi

# The hook provisions the worktree with a copy of the main bundle, which only
# matches the pull request once it is rebuilt. The server stays down until
# then, since 'ant all' cannot deploy under a running one.
LIFERAY_PROVISION_SKIP_TOMCAT=true claude --worktree "$NAME" "Review $URL.

This worktree is on the pull request's branch, but its bundle is a copy of the main worktree's. Run 'ANT_OPTS=\"-Xmx2560m\" ant all' in the background to rebuild the bundle from this branch, and when it finishes start the server with 'bundle/tomcat-*/bin/catalina.sh jpda start'. Review the changes in the meantime."
