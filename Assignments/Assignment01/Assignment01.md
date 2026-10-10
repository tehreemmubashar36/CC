

\# Cloud Computing — Assignment 01



\## Student Information



\- \*\*Name:\*\* Tehreem Mubashar

\- \*\*Registration Number:\*\* FA24B1-SE-036

\- \*\*Section:\*\* B

\- \*\*Semester:\*\* 5th

\- \*\*Department:\*\* Software Engineering

\- \*\*Course Code:\*\* SE-665

\- \*\*Instructor:\*\* Sir Waqas Saleem

\- \*\*GitHub Username:\*\* tehreemmubashar36



\## Assignment Title



\*\*Git, Gitea, GitHub, Git LFS, and GitHub Pages\*\*



\## Introduction



This assignment demonstrates practical use of Git and related cloud development tools. It covers hosting a Git repository on Gitea, connecting a local repository to GitHub, managing large files with Git Large File Storage (Git LFS), and publishing a website through GitHub Pages.



\## Task 1: Gitea Repository Setup



\*\*Objective:\*\* Set up a Gitea repository and push project files to it.



\*\*Repository:\*\* `Assignment01`



\*\*Gitea URL:\*\* http://192.168.213.129:3000/



\*\*Procedure:\*\*

1\. Set up Gitea using Docker Compose with PostgreSQL.

2\. Created the `Assignment01` repository in Gitea.

3\. Connected the local project to the Gitea repository.

4\. Pushed the project files successfully.



\*\*Result:\*\* The repository was created, and the project files were pushed to Gitea.



\*\*Screenshots:\*\*

\- `task1\_gitea\_running.png`

\- `task1\_gitea\_push.png`

\- `task1\_gitea\_repository.png`



\## Task 2: GitHub Repository Setup



\*\*Objective:\*\* Connect the local repository to GitHub and push the project.



\*\*GitHub Repository:\*\* https://github.com/tehreemmubashar36/Assignment01



\*\*Procedure:\*\*

1\. Created a public GitHub repository named `Assignment01`.

2\. Configured GitHub as a remote alongside Gitea.

3\. Checked the configured remotes.

4\. Pushed the `main` branch to GitHub.



\*\*Result:\*\* The project was successfully pushed to GitHub.



\*\*Screenshots:\*\*

\- `task2\_remotes.png`

\- `task2\_github\_push.png`

\- `task2\_github\_repository.png`



\## Task 3: Git Large File Storage (Git LFS)



\*\*Objective:\*\* Use Git LFS to track and push large files.



\*\*Procedure:\*\*

1\. Installed and initialized Git LFS.

2\. Configured Git LFS to track files with the `.bin` extension.

3\. Created three large binary files: `file1.bin`, `file2.bin`, and `file3.bin`.

4\. Added and committed the files.

5\. Pushed the LFS objects and project to the remote repositories.



\*\*Files:\*\*

\- `file1.bin` — approximately 101 MB

\- `file2.bin` — approximately 102 MB

\- `file3.bin` — approximately 103 MB



\*\*Result:\*\* Git LFS tracked all three files, and the LFS objects were uploaded successfully.



\*\*Screenshots:\*\*

\- `task3\_lfs\_setup.png`

\- `task3\_lfs\_files.png`

\- `task3\_lfs\_push.png`



\## Task 4: GitHub Pages



\*\*Objective:\*\* Publish a website using GitHub Pages.



\*\*Repository:\*\* https://github.com/tehreemmubashar36/tehreemmubashar36.github.io



\*\*Live Website:\*\* https://tehreemmubashar36.github.io/



\*\*Procedure:\*\*

1\. Updated the website's `index.html` file.

2\. Added the `styles.css` stylesheet.

3\. Committed and pushed the website files to the `main` branch.

4\. Configured GitHub Pages to deploy from the `main` branch and root folder.

5\. Opened the published website to verify deployment.



\*\*Result:\*\* The website was published successfully using GitHub Pages.



\*\*Screenshots:\*\*

\- `task4\_pages\_repository.png`

\- `task4\_pages\_deployment.png`

\- `task4\_portfolio\_live.png`



\## Conclusion



This assignment provided practical experience with Git version control, repository hosting using Gitea and GitHub, large-file management with Git LFS, and website deployment using GitHub Pages. All four tasks were completed successfully.



