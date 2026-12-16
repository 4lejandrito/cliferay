cd "$(git rev-parse --show-toplevel)"

MAIN=$(git worktree list --porcelain | head -n 1 | cut -c10-)
NAME=${PWD#"$MAIN-"}

if [ "$NAME" == "$PWD" ]; then
    echo "$PWD is not a worktree of $MAIN created by its WorktreeCreate hook" >&2
    exit 1
fi

cliferay clean-worktree

# 'ant all' replaces the bundle, and the hook reads the database credentials
# from the properties it finds there, so the configuration that came with the
# copy of the main bundle is kept aside and put back.
BUNDLES=$(cliferay bundles-folder)
KEPT=$(mktemp -d)
mkdir -p "$BUNDLES/osgi/configs"
cp -a "$BUNDLES/osgi/configs" "$KEPT/configs"
find "$BUNDLES" -maxdepth 1 -name 'portal-*.properties' -exec cp -a {} "$KEPT" \;

ANT_OPTS="-Xmx2560m" ant all

mkdir -p "$BUNDLES/osgi/configs"
cp -a "$KEPT/configs/." "$BUNDLES/osgi/configs"
find "$KEPT" -maxdepth 1 -name 'portal-*.properties' -exec cp -a {} "$BUNDLES" \;
rm -rf "$KEPT"

# The new bundle has lost the ports and the database the hook gave this
# worktree, so the hook runs again now that the bundle is final. It finds the
# worktree in place, configures it and starts the server.
jq -cn --arg cwd "$PWD" --arg name "$NAME" '{cwd: $cwd, name: $name}' | env -u LIFERAY_PROVISION -u LIFERAY_PROVISION_SKIP_TOMCAT "$MAIN/.claude/hooks/worktree_create.sh"

# The hook has copied the main worktree's files again.
cliferay clean-worktree
