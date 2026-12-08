# Iris Morphology Analysis
# Git and GitHub Presentation

# Load dataset
data(iris)

# Inspect dataset
head(iris)
summary(iris)

# Examine species representation
table(iris$Species)

# Visualise morphological variation
# boxplot(
# Sepal.Length ~ Species,
# data = iris,
# col = c("lightblue", "lightgreen", "salmon"),
# xlab = "Species",
# ylab = "Sepal length (cm)",
# main = "Sepal length by species"
# )

# Test for differences in sepal length between species
# model <- aov(Sepal.Length ~ Species, data = iris)

# summary(model)

# Post-hoc comparisons between species
# TukeyHSD(model)


### Publishing to GitHub ----------------------------------------------------

# Now that we have a script we upload it to GitHub

## Create readme
usethis::use_readme_md()
# To edit an existing readme, just run:
usethis::edit_file("README.md")


## Initialise Git
usethis::use_git()


## Inspect the repo
usethis::git_sitrep()

# Little table of changes
Githistory <- gert::git_log()


## Publishing to GitHub
# First head over to the Git tab and check > commit any changes that need committing, then run:

usethis::use_github(private=FALSE) # Set the privacy to whatever you need

usethis::git_remotes() # This checks if the connection is good
usethis::browse_github() # This opens the repo in GitHub online if it hasn't opened already


### Cloning a separate project from GitHub -----------------------------------

# Running this will open a separate instance of R
usethis::create_from_github(
  "YOURUSERNAME/NAMEOFREPOSITORY",
  destdir = "THE DIRECTORY WHERE YOU WANT TO SAVE IT",
  fork = FALSE
)

### Everyday Use -------------------------------------------------------------

# Start with pulling the latest version - use the git panel

# Then modify the file with any of your new changes that you want to add

# Save the file with CTRL + S

# Select the file in the Git panel and click Diff to see changes

# Tick the checkboxes to select the files to commit

# Click commit and add a descriptive message of your changes

# Finally, click push!


### Managing Branches and Pull Requests ---------------------------------------

## Creating a branch
# Make sure you're on the correct branch and have no outstanding changes to commit, then run:
usethis::pr_init("feature/statistical-analysis")

# Once you've added your changes, you can now push the branch to merge with the main
usethis::pr_push()

# Run this once you've merged pull request to finalise the switch
usethis::pr_finish()
