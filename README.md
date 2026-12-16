# Cliferay

Read [the full documentation](docs/README.md).

```
cliferay

  Daily scripts for working with Liferay
  
  You can run these scripts from any folder:
    - If you are outside a repository, LIFERAY_HOME will be used.
    - If you are inside a repository, that repository will be used.
  
  The bundles folder is read from app.server.parent.dir in the repository's
  app.server.<user>.properties, the same file the Liferay build uses, and
  defaults to ../bundles next to the repository. CLIFERAY_BUNDLES_FOLDER
  overrides both.
  
  For example, every day I open my terminal and type:
  
    > cliferay morning
  
  and it will work, no matter which folder I am in.

Usage:
  cliferay COMMAND
  cliferay [COMMAND] --help | -h
  cliferay --version | -v

cliferay Commands:
  aliases            Print the aliases script
  completions        Print the completions script
  repo               Open the cliferay GitHub repository in the browser
  update             Update cliferay to the latest version

Build Commands:
  ant                Run ant
  build              Run 'ant all'
  bundle             Set up bundle from https://releases.liferay.com
  gw                 Run gradlew
  ij                 Run liferay-intellij
  morning            Run sync, build, ij, nuke and run
  switch             Switch to a different bundle

Server Commands:
  chat               Chat with the server
  curl               Send HTTP requests to the server
  docker             Start a Liferay Docker container
  elastic-search     Query the Elasticsearch index
  gogo               Open the Gogo Shell
  kill               Kill the server
  mysql              Manage a MySQL Docker container for the Liferay database
  nuke               Delete all persisted data
  run                Start the server
  sql                Run a SQL query against the Liferay database
  weblogic           Start a Liferay bundle on WebLogic 14.1.2

Code Commands:
  baseline           Run baseline in the current folder
  build-rest         Run buildREST globally
  changed-modules    List changed modules
  deploy             Deploy the current folder
  gemini             Run Liferay's Gemini
  home               Print the current Liferay home folder path
  format-source      Run Source Formatter globally
  owner              Output the owner of a path based on CODEOWNERS
  poshi              Run a Poshi test
  super-deploy       Deploy changed modules

Git Commands:
  brian              Forward an existing PR to Brian and close it
  review             Review a PR in its own worktree with Claude
  backport           Backport commits to other branches
  revert             Revert commits that match a text
  set-ticket         Set the Jira ticket on your local commits
  sync               Sync fork and local copy with upstream
  tickets            Extract all Jira tickets from the output of 'git log'

Jira Commands:
  jira               Open a Jira ticket in the browser

Personal Commands:
  todo               Create a todo
  todos              Browse your todos
  team               Manage your team

Options:
  --help, -h
    Show this help

  --version, -v
    Show version number

Environment Variables:
  DEBUG
    Set to true to echo all commands being run
```

## Installation

```bash
curl -sSL https://raw.githubusercontent.com/4lejandrito/cliferay/master/install.sh | sh
```

## Manual Installation

1. Clone this repo.
2. Add the `bin` folder to your path:
    ```bash
    export PATH=/path/to/cliferay/bin:$PATH
    ```
3. Run it!
    ```bash
    cliferay --help
    ```
4. To enable bash completions, add this to your `.bash_profile`, `.zshrc`, or similar:
    ```bash
    eval "$(cliferay completions)"
    ```
5. To enable aliases (like `gw`), add this to your `.bash_profile`, `.zshrc`, or similar:
    ```bash
    eval "$(cliferay aliases)"
    ```

> **Note for macOS users:**
> You need to install `coreutils` and `gnu-sed`. macOS ships the BSD variants of
> these tools, which are not drop-in replacements: `sed -i` requires a backup
> suffix argument there, and GNU regex extensions such as `\s` silently match
> nothing. You can install both via Homebrew:
>
> ```sh
> brew install coreutils gnu-sed
> ```
>
> Then, add the `gnubin` directory to your `PATH` in your `.zshrc` or `.bashrc`:
>
> ```sh
> # Use coreutils installed via Homebrew: https://www.gnu.org/software/coreutils/
> export PATH="/usr/local/opt/coreutils/libexec/gnubin:$PATH"
> ```

## Claude Code plugin

This repo also ships the `cliferay` Claude Code plugin. It exposes a `todo` skill, so you can read and manage your todos by asking Claude instead of opening the board.

To install:

```bash
claude plugin marketplace add 4lejandrito/cliferay
claude plugin install cliferay@cliferay
```

To try local changes, run this from your clone instead:

```bash
claude plugin marketplace add ./
claude plugin install cliferay@cliferay
```

## Contributing

`cliferay` was created with [bashly.dev](https://bashly.dev). To contribute, please familiarize yourself with it first.

### Modify an existing command

1. Make changes inside `src/commands`.
2. Run `make`.
3. Test with `cliferay [COMMAND] ...`
4. Submit a pull request!

### Add a new command

1. Update `src/bashly.yml` with your new command.
2. Run `make`.
3. Implement your command inside `src/commands`.
4. Run `make` again.
5. Test with `cliferay [COMMAND] ...`
6. Submit a pull request!
