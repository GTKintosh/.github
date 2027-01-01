# Contributing

Which repository holds what is on [the page of the organization](https://github.com/GTKintosh).
Which rules hold for the code is in
[the architecture](https://github.com/GTKintosh/gtkintosh/blob/main/docs/architecture.md), and for
the apps also in [their own rules](https://github.com/GTKintosh/apps/blob/main/docs/README.md).

Only the repository `.github` is public yet. Until the others and the project are, the links to them
open only for members of the organization.

## A change

1. It starts from an issue. The
   [project](https://github.com/orgs/GTKintosh/projects/1) says what comes next: take one that is
   *Ready*, of the nearest milestone, with the highest priority.
2. Branch from `main`, one purpose for each branch, merged within a few days.
3. Run `just lint` and `just test`. Where a repository has several parts,
   `just test --changed origin/main` tries only those that your change touches. CI runs the same
   recipes. Tests that need a screen are not among them: run those of the parts you touched, as the
   README of each part says.
4. Open a pull request. Merge with squash when CI is green.

What is not finished goes to `main` switched off, not onto a long branch.

GitHub writes the mail address of your account into the commits that it makes when it merges. Turn
on "Keep my email addresses private" in the settings of your account if you do not want that.

## A change to the library or the tools

`libgtkintosh` and `gtkintosh-tools` have releases, and the other repositories name in
`dependencies.lock` the ones they are built with. So the change is merged and released there first.
Then each repository that wants it raises its line, in a pull request of its own
([how](https://github.com/GTKintosh/gtkintosh-tools/blob/main/README.md#with-which-version)).

To try both together before that, name the checkouts in front of a build or a test:

```bash
TOOLS=../gtkintosh-tools LIBRARY=../libgtkintosh ./build.sh
```

## The actions of the workflows

A workflow names an action by its commit, with the version behind it, for whoever owns the action
can let a tag such as `v7` mean something else tomorrow:

```yaml
- uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7.0.1
```

Once a month Dependabot looks for newer ones, and opens one pull request in each repository that has
any. Read what is new in them before you merge it, and shorten the title. Our own
`conventions.yml` is called from `main`, so that a rule holds everywhere at once.

## An issue

It is in the repository whose code will change; one that turns out to belong elsewhere is
transferred. It says why, and under "Done when" what can be checked. It has a type (Bug, Feature or
Task), a milestone, and the labels of the parts it touches; the project adds priority and size. What
takes more than about a week gets issues below it. What the README of the project says about the
fields holds for all repositories.

## Title and message

The title of the pull request becomes the subject of the commit, its description the body.

- Imperative and capitalized, without a period and without a prefix such as `feat:`. Up to 50
  characters; CI refuses more than 65.
- The body says what changes and why, not how. Close the issue with `Closes #12`.

```text
Keep Files from stopping when a window is closed

Two actions of a window owned its split view, so the tabs outlived the
window and read freed memory. They let go of it with the window now.

Closes #12
```

## Before you try something

A fault in the Shell ends the login session. Try changes in the private Shell or in the virtual
machine of the tests, never in the session you work in.
