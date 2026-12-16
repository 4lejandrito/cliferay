# cliferay review

Review a PR in its own worktree with Claude  
  
The PR is fetched into a pr-\<number\>-\<branch\> branch and Claude is opened in a worktree for it. liferay-portal's WorktreeCreate hook gives that worktree its own bundle, database and ports, and Claude rebuilds the bundle with 'ant all' while it reviews, so the server ends up running the PR.  
  
Run it again on the same PR to fast-forward its worktree and get back to it.  


## Usage

```bash
cliferay review PR
```

## Examples

```bash
cliferay review https://github.com/liferay-headless/liferay-portal/pull/1433
```

## Dependencies

#### *claude*

Install from https://claude.com/claude-code

## Arguments

#### *PR*

Link to the GitHub PR

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes


