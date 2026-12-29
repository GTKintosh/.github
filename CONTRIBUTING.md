# Contributing

Where a change belongs, and which rules hold for the code, is in
[the architecture](https://github.com/GTKintosh/gtkintosh/blob/main/docs/architecture.md).

The desktop, its documents and the project are not public yet. Until then the links to them open only
for members of the organization.

## A change

1. It starts from an issue. The
   [project](https://github.com/orgs/GTKintosh/projects/1) says what comes next: take one that is
   *Ready*, of the nearest milestone, with the highest priority.
2. Branch from `main`, one purpose for each branch, merged within a few days.
3. Run `just lint` and the tests of the parts you touched. CI runs the same recipes.
4. Open a pull request. Merge with squash when CI is green.

What is not finished goes to `main` switched off, not onto a long branch.

GitHub writes the mail address of your account into the commits that it makes when it merges. Turn on
"Keep my email addresses private" in the settings of your account if you do not want that.

## An issue

It says why, and under "Done when" what can be checked. It has a type (Bug, Feature or Task), a
milestone, and the labels of the parts it touches; the project adds priority and size. What takes
more than about a week gets issues below it. What the README of the project says about the fields
holds for all repositories.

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
