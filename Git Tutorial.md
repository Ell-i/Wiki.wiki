# Learning and practicing Git

The following sections are explained in this tutorial:

- SSH Configuration
- Adding new remote branch to the repository
- Checking the remote branches
- Removing remote branch
- Renaming the remote branch
- Pushing master-repository files to remote branch
- Going back in history
- Checking branches on repository
- Checking git repository status
- Useful links

### SSH Configuration
Note that for the git clone, you should have git account and also ***SSH*** configured for your git in your local machine. For configuring the git URL over ***ssh***, please refer to [SSH configuration][1].

### Adding new remote branch to the repository
```
git remote add <branch-name> git@github.com:asifsardar26/Runtime.git
```
### Changing to new branch
```
git branch <branch-name>
git checkout <branch-name>
```

### Checking the remote branches
```
git remote -v
```
### Removing remote branch
```
git remote remove <branch-name>
```
### Renaming the remote branch
```
git remote rename <branch-name>
```
### Pushing master-repository files to remote branch 
```
git push <branch-name> master:<branch-name>
```
### Going back in history
```
git reset HEAD^
```
### Checking branches on repository
```
git branch -a
```
### Checking git repository status
```
git status
```
### Useful links
The following links may be beneficial for git details.

- Rebasing -> [Git best practices][2]
- Pull requests -> [Using pull requests][3]
- Git configuration -> [First time git setup][4]
- Git push configuration -> [Push.default matching or simple][5]

[1]: https://help.github.com/articles/generating-ssh-keys
[2]: http://www.freelists.org/post/ell-i-developers/Git-best-practises-2-Rebasing-your-changes-on-the-elli-master
[3]: https://help.github.com/articles/using-pull-requests
[4]: http://git-scm.com/book/en/Getting-Started-First-Time-Git-Setup
[5]: http://stackoverflow.com/questions/13148066/warning-push-default-is-unset-its-implicit-value-is-changing-in-git-2-0