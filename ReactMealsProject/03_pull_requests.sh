# ACCESSING THE CODE VIA FORKS

# MAX = OWNER
# Manuel can access the repository, but not as a collaborator, thus, he cannot git clone -> git push changes
# Manuel needs to:
# FORK -> PULL REQUEST

# 1] github.com/reactjs-food-order > Fork
# Fork > Where should we fork 'reactjs-food-order'?
# Once forked, you can clone this "new" project to the local repository.
# In this way, you push into the forked repository, instead of the original repository.
cd ~/git-projects
git clone https://github.com/forked-repository.git
npm install # OK. The project is ready to go.
git branch
# * main

# From here, we have 2 options:
# 1. Make changes to 'main'
# 2. Branch from 'main' and then make changes.

# Since we are working with a forked repository, we can work in 'main' and then,
# make the pull request from here ('main').

# MAKING CHANGES TO THE FORKED AND CLONED REPOSITORY
# (...) making changes in src/components/Cart/Cart.js
# React code reminder:
const cartItemRemoveHandler = (id) => {
    cartCtx.removeItem(id);
};

const cartItemAddHandler = (item) => {
    cartCtx.addItem(...item, amount: 1);
};
#========================================================================================================#
# TESTING THE CHANGES
npm start # OK

# COMMIT CHANGES TO THE FORKED REMOTE REPOSITORY:
git add -A
git commit -m "Cart: Add and remove functionality"
git push -u origin main
# We just pushed to our FORKED REPOSITORY (main branch).
#========================================================================================================#
# Create a personal access token:
# GitHub > Profile > Settings > Developer Settings > Personal Access Tokens
# Name =>
# Expiration =>
# Scopes => repo
#   'ghp...' means it is a classic personal access token.
#========================================================================================================#
# CREATE A PULL REQUEST
# 
# Go back to the original repository (maxschwarzmueller/reactjs-food-order)
#   > Pull Requests
#    + New Pull Request
# COMPARE CHANGES
# [...] If you need to, you can also **compare across forks** ---> Select this option.

# Base repository = max/original-repository (main)
# Head repository = manuel/forked-repository (main)

# "Able to merge. These branches can be automatically merged"
# CREATE PULL REQUEST
# Title = Changed item handler
# Comment = Check code in src/.../index.ts
# CREATE PULL REQUEST.
#========================================================================================================#